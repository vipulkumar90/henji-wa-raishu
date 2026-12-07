// Test helper, not shipped: exhaustively walks a compiled chapter. Only *.test.ts may import it.
import { Story } from 'inkjs';
import { tagValues } from './story';

export type Observed = { path: string; stitch: string; text: string; tags: string[] };
export type Submission = {
  choice: string;
  clue: string;
  /** Variable values (as strings) when the choice was offered, and after it settled. */
  before: Record<string, string>;
  after: Record<string, string>;
  state: string;
};
type Node = { state: string; owned: string[] };

export type WalkOptions = {
  json: string;
  /** Ink source, used to detect `VAR name =` declarations and external declarations. */
  source: string;
  /** Overrides the variables auto-detected from the source. */
  variableNames?: string[];
  presentSubmissionVariable?: string;
};

export function stitchOf(path: string) {
  const part = path.split('.')[1] ?? '';
  return /^\d+$/.test(part) || part === '' ? '(start)' : part;
}

export function declaredNames(source: string) {
  const stitches = [...source.matchAll(/^=\s+([^\s=(]+)/gm)].map((m) => m[1]);
  const knots = [...source.matchAll(/^={2,}\s*(?!function\b)([^\s=(]+)/gm)].map((m) => m[1]);
  return { stitches, knots };
}

export function walkChapter({
  json,
  source,
  variableNames = [...source.matchAll(/^VAR\s+(\w+)\s*=/gm)].map((m) => m[1]),
  presentSubmissionVariable = 'submitted_clue',
}: WalkOptions) {
  const story = new Story(json);
  story.allowExternalFunctionFallbacks = true;
  story.onError = (message) => {
    throw new Error(message);
  };
  let owned = new Set<string>();
  if (/^EXTERNAL\s+present\b/m.test(source)) {
    story.BindExternalFunction('present', (id: unknown) => typeof id === 'string' && owned.has(id));
  }
  const grants = new Set<string>();
  if (/^EXTERNAL\s+grant_clue\b/m.test(source)) {
    story.BindExternalFunction('grant_clue', (id: unknown) => {
      if (typeof id === 'string') {
        owned.add(id);
        grants.add(id);
      }
    });
  }

  const readVars = () =>
    Object.fromEntries(variableNames.map((name) => [name, String(story.variablesState.$(name))]));

  const lines = new Map<string, Observed>();
  const choiceTags: { stitch: string; text: string; tags: string[] }[] = [];
  const nodes = new Map<string, Node>();
  const edges = new Map<string, string[]>();
  const ends = new Map<string, { vars: Record<string, string>; stitch: string }>();
  const submissions: Submission[] = [];
  const reachedStitches = new Set<string>();
  const reachedKnots = new Set<string>();
  const tagsSeen = new Set<string>();
  let lastPath = '';

  // Run to the next choice point or the end. Ink state also carries visit counters, so nodes are
  // keyed on what can influence the story: the pending choices, its variables and the inventory.
  function settle() {
    while (story.canContinue) {
      const text = (story.Continue() ?? '').trim();
      const tags = story.currentTags ?? [];
      const path = story.state.previousPointer.path?.toString() ?? lastPath;
      const stitch = stitchOf(path);
      lastPath = path;
      reachedStitches.add(stitch);
      reachedKnots.add(path.split('.')[0]);
      if (text || tags.length) lines.set(`${path}|${text}`, { path, stitch, text, tags });
      for (const tag of tags) tagsSeen.add(tag);
      for (const id of tagValues(tags, 'clue')) {
        owned.add(id);
        grants.add(id);
      }
    }
    if (!story.currentChoices.length) {
      const vars = readVars();
      const stitch = stitchOf(lastPath);
      const key = `END|${JSON.stringify(vars)}|${stitch}`;
      ends.set(key, { vars, stitch });
      return key;
    }
    const targets = story.currentChoices.map((choice) => choice.targetPath?.toString());
    const key = JSON.stringify([targets, Object.values(readVars()), [...owned].sort()]);
    if (!nodes.has(key)) {
      for (const choice of story.currentChoices) {
        choiceTags.push({
          stitch: stitchOf(lastPath),
          text: choice.text,
          tags: choice.tags ?? [],
        });
      }
      nodes.set(key, { state: story.state.ToJson(), owned: [...owned] });
    }
    return key;
  }

  const startKey = settle();
  const queue = [startKey];
  const queued = new Set(queue);
  while (queue.length) {
    const key = queue.shift()!;
    const node = nodes.get(key);
    if (!node) continue;
    story.state.LoadJson(node.state);
    const before = readVars();
    const choices = story.currentChoices.map((choice) => ({
      index: choice.index,
      text: choice.text,
      tags: choice.tags ?? [],
    }));
    for (const choice of choices) {
      const presenting = tagValues(choice.tags, 'present').length > 0;
      // Contradiction and present choices are tried with every clue the player owns.
      const submitted = presenting ? [...node.owned] : [null];
      for (const id of submitted) {
        story.state.LoadJson(node.state);
        owned = new Set(node.owned);
        if (id !== null) story.variablesState.$(presentSubmissionVariable, id);
        story.ChooseChoiceIndex(choice.index);
        const child = settle();
        if (id !== null) {
          submissions.push({
            choice: choice.text,
            clue: id,
            before,
            after: readVars(),
            state: story.state.ToJson(),
          });
        }
        edges.set(key, [...(edges.get(key) ?? []), child]);
        if (!queued.has(child)) {
          queued.add(child);
          queue.push(child);
        }
      }
    }
  }

  // Reverse reachability from every ending proves there is no dead end or trap loop.
  const canEnd = new Set(ends.keys());
  for (let changed = true; changed;) {
    changed = false;
    for (const [from, tos] of edges) {
      if (!canEnd.has(from) && tos.some((to) => canEnd.has(to))) {
        canEnd.add(from);
        changed = true;
      }
    }
  }
  const stuck = [...queued].filter((key) => !canEnd.has(key));

  return {
    lines: [...lines.values()],
    choiceTags,
    ends: [...ends.values()],
    stuck,
    submissions,
    reachedStitches,
    reachedKnots,
    grants,
    tagsSeen,
    nodeCount: queued.size,
  };
}
