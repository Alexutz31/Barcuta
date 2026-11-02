import assert from 'node:assert/strict';
import { readFile } from 'node:fs/promises';
import { test } from 'node:test';

import {
  assertSucceeds,
  initializeTestEnvironment,
} from '@firebase/rules-unit-testing';
import {
  collection,
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  setDoc,
} from 'firebase/firestore';

const projectId = 'demo-barcuta-rules';

test('temporary wildcard rule permits unauthenticated reads and writes', async () => {
  const rules = await readFile(new URL('../firestore.rules', import.meta.url), 'utf8');
  const testEnvironment = await initializeTestEnvironment({
    projectId,
    firestore: { rules },
  });

  try {
    const firestore = testEnvironment.unauthenticatedContext().firestore();
    const documentPaths = [
      'games/rule-test',
      'games/rule-test/players/player-test',
      'gameCodeReservations/1234',
    ];
    const references = documentPaths.map((path) => doc(firestore, path));

    for (const reference of references) {
      await assertSucceeds(setDoc(reference, { test: true }));
      await assertSucceeds(getDoc(reference));
    }

    const games = await assertSucceeds(getDocs(collection(firestore, 'games')));
    assert.equal(games.size, 1);

    for (const reference of references) {
      await assertSucceeds(deleteDoc(reference));
    }
  } finally {
    await testEnvironment.cleanup();
  }
});

test('the source retains the configured expiration date', async () => {
  const rules = await readFile(new URL('../firestore.rules', import.meta.url), 'utf8');
  assert.match(rules, /request\.time < timestamp\.date\(2026, 12, 12\)/);
});
