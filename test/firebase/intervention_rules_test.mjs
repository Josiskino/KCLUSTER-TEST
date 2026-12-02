import assert from 'node:assert/strict';
import { randomUUID } from 'node:crypto';
import test from 'node:test';

const project = 'projects/demo-kcluster/databases/(default)';
const firestore = `http://127.0.0.1:8080/v1/${project}/documents`;
const auth = 'http://127.0.0.1:9099/identitytoolkit.googleapis.com/v1/accounts:signUp?key=demo-key';
const collection = 'workspaces/demo/interventions';
const text = (stringValue) => ({ stringValue });

async function post(url, body, token) {
  return fetch(url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      ...(token && { Authorization: `Bearer ${token}` }),
    },
    body: JSON.stringify(body),
  });
}

test('only authenticated demo clients can read and submit a valid completion', async () => {
  const id = `rules-${randomUUID()}`;
  const document = `${firestore}/${collection}/${id}`;
  const created = await post(
    `${firestore}/${collection}?documentId=${id}`,
    { fields: { status: text('scheduled'), title: text('Rules check') } },
    'owner',
  );
  assert.equal(created.status, 200, await created.text());

  try {
    assert.equal((await fetch(document)).status, 403);
    const credentials = await Promise.all(
      [1, 2].map(async () => {
        const response = await post(auth, { returnSecureToken: true });
        assert.equal(response.status, 200);
        return response.json();
      }),
    );
    const [technician, manager] = credentials;
    const asManager = { headers: { Authorization: `Bearer ${manager.idToken}` } };
    assert.equal((await fetch(document, asManager)).status, 200);

    function validate(uid, extraFields = {}) {
      const fields = {
        status: text('completed'),
        completedBy: text(uid),
        validationId: text('01234567890123456789'),
        ...extraFields,
      };
      return post(
        `${firestore}:commit`,
        {
          writes: [{
            update: { name: `${project}/documents/${collection}/${id}`, fields },
            updateMask: { fieldPaths: Object.keys(fields) },
            updateTransforms: [{ fieldPath: 'completedAt', setToServerValue: 'REQUEST_TIME' }],
            currentDocument: { exists: true },
          }],
        },
        technician.idToken,
      );
    }

    assert.equal((await validate(manager.localId)).status, 403);
    assert.equal((await validate(technician.localId, { title: text('Tampered') })).status, 403);
    const valid = await validate(technician.localId);
    assert.equal(valid.status, 200, await valid.text());
    assert.equal((await validate(technician.localId)).status, 403);

    const verified = await (await fetch(document, asManager)).json();
    assert.equal(verified.fields.status.stringValue, 'completed');
    assert.equal(verified.fields.completedBy.stringValue, technician.localId);
    assert.equal(verified.fields.title.stringValue, 'Rules check');
  } finally {
    await fetch(document, { method: 'DELETE', headers: { Authorization: 'Bearer owner' } });
  }
});
