import { lazy, Suspense, useState } from 'react';
import Case from './case/Case';

const Classic = lazy(() => import('./App'));

export default function Root() {
  const [classic, setClassic] = useState(false);
  if (!classic) return <Case openClassic={() => setClassic(true)} />;
  return (
    <Suspense>
      <Classic />
      <button type="button" className="classic-back" onClick={() => setClassic(false)}>
        六杯目は、まだ
      </button>
    </Suspense>
  );
}
