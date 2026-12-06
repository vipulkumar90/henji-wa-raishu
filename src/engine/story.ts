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
  story.BindExternalFunction('present', (value: unknown) => {
    const id = clueId(value);
    return id !== null && (externals.present?.(id) ?? false);
  });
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
        choices: story.currentChoices.map((choice) => ({
          ...line(choice.text, choice.tags),
          index: choice.index,
        })),
      };
    },
    choose(index: number) {
      story.ChooseChoiceIndex(index);
    },
    saveState() {
      return story.state.ToJson();
    },
    loadState(state: string) {
      story.state.LoadJson(state);
    },
  };
}
