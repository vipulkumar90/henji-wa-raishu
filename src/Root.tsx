import { lazy, Suspense, useState } from 'react';
import Case from './case/Case';
import { cases } from './case/content';
import type { CaseId } from './case/content';
import { readSave } from './case/useCase';

const Classic = lazy(() => import('./App'));

/** Opens on the first case that is not finished yet. */
const firstCase = () =>
  (Object.keys(cases) as CaseId[]).find((id) => !readSave(id)?.play.ended) ?? 'case1';

export default function Root() {
  const [classic, setClassic] = useState(false);
  const [id, setId] = useState(firstCase);
  if (!classic)
    return <Case key={id} id={id} choose={setId} openClassic={() => setClassic(true)} />;
  return (
    <Suspense>
      <Classic />
      <button type="button" className="classic-back" onClick={() => setClassic(false)}>
        返事は来週
      </button>
    </Suspense>
  );
}
