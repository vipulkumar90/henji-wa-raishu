import { Story } from 'inkjs';
import { parseLine } from './markup';

export function tagValues(tags: readonly string[], name: string) {
  return tags.flatMap((tag) => {
    const separator = tag.indexOf(':');
    if (separator < 0 || tag.slice(0, separator).trim() !== name) return [];
    const value = tag.slice(separator + 1).trim();
    return value ? [value] : [];
  });
}

function line(text: string, tags: string[] | null) {
  const trimmed = text.trim();
  return { text: trimmed, segments: parseLine(trimmed), tags: tags ?? [] };
}

export type InkLine = ReturnType<typeof line>;
export type Beat = InkLine & {
  kind: 'beat';
  choices: (InkLine & { index: number })[];
  chapter: string;
  contradiction?: string;
};
export type End = { kind: 'end' };

type Externals = {
  present?: (clueId: string) => boolean;
  grantClue?: (clueId: string) => void;
};

// Ink supports both inputs at runtime, but its overloads omit the union.
const InkStory = Story as new (json: string | Record<string, unknown>) => Story;

export function loadStory(json: string | Record<string, unknown>, externals: Externals = {}) {
  const story = new InkStory(json);
  story.allowExternalFunctionFallbacks = true;
  const clueId = (value: unknown) => (typeof value === 'string' ? value : null);
  const present = (value: unknown) => {
    const id = clueId(value);
    return id !== null && (externals.present?.(id) ?? false);
  };
  const hasLinkRule = story.HasFunction('check_link');
  let linkEvaluator: Story | undefined;
  const checkLink = (a: string, b: string) => {
    if (!hasLinkRule) return false;
    // Ink evaluates the rule against the current flags without moving the reader's story.
    if (!linkEvaluator) {
      linkEvaluator = new InkStory(json);
      linkEvaluator.allowExternalFunctionFallbacks = true;
      linkEvaluator.BindExternalFunction('present', present);
      linkEvaluator.BindExternalFunction('grant_clue', () => {});
    }
    linkEvaluator.state.LoadJson(story.state.ToJson());
    return linkEvaluator.EvaluateFunction('check_link', [a, b]) === true;
  };
  if (!hasLinkRule) story.BindExternalFunction('check_link', () => false);
  story.BindExternalFunction('present', present);
  story.BindExternalFunction('grant_clue', (value: unknown) => {
    const id = clueId(value);
    if (id !== null) externals.grantClue?.(id);
  });

  return {
    next(): Beat | End {
      if (!story.canContinue && !story.currentChoices.length) return { kind: 'end' };
      const current = story.canContinue
        ? line(story.Continue() ?? '', story.currentTags)
        : line('', []);
      if (
        !story.canContinue &&
        !story.currentChoices.length &&
        !current.text &&
        !current.tags.length
      ) {
        return { kind: 'end' };
      }
      const chapter =
        (
          story.state.outputStream[0]?.path ??
          story.state.previousPointer.path ??
          story.currentChoices[0]?.targetPath
        )?.componentsString.split('.')[0] ?? '';
      return {
        kind: 'beat',
        ...current,
        chapter,
        contradiction: tagValues(current.tags, 'contradiction').at(-1),
        choices: story.currentChoices.map((choice) => ({
          ...line(choice.text, choice.tags),
          index: choice.index,
        })),
      };
    },
    choose(index: number) {
      story.ChooseChoiceIndex(index);
    },
    tryLinkViaStory(a: string, b: string) {
      return checkLink(a, b);
    },
    presentViaStory(id: string, choiceIndex: number) {
      if (
        !story.currentChoices.some((choice) => choice.index === choiceIndex) ||
        typeof story.variablesState.$('submitted_clue') !== 'string'
      )
        return false;
      story.variablesState.$('submitted_clue', id);
      story.ChooseChoiceIndex(choiceIndex);
      return true;
    },
    getVariable(name: string) {
      const value: unknown = story.variablesState.$(name);
      return typeof value === 'string' ? value : undefined;
    },
    setVariable(name: string, value: string) {
      if (typeof story.variablesState.$(name) === 'string') story.variablesState.$(name, value);
    },
    saveState() {
      return story.state.ToJson();
    },
    loadState(state: string) {
      story.state.LoadJson(state);
    },
  };
}
