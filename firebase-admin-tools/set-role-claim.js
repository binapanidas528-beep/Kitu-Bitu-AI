const fs = require('fs');
const { initializeApp, cert } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');

async function main() {
  const keyPath = process.env.GOOGLE_APPLICATION_CREDENTIALS;

  if (!keyPath || !fs.existsSync(keyPath)) {
    throw new Error('Firebase credentials file not found.');
  }

  const serviceAccount = JSON.parse(fs.readFileSync(keyPath, 'utf8'));

  if (serviceAccount.project_id !== 'kitu-bitu') {
    throw new Error('Wrong Firebase project. Expected kitu-bitu.');
  }

  initializeApp({
    credential: cert(serviceAccount),
    projectId: 'kitu-bitu',
  });

  const apply = process.argv.includes('--apply');
  const auth = getAuth();
  let nextPageToken;

  let total = 0;

  do {
    const result = await auth.listUsers(1000, nextPageToken);
    nextPageToken = result.pageToken;

    for (const user of result.users) {
      total++;

      const claims = user.customClaims || {};

      if (claims.role === 'authenticated') continue;

      if (apply) {
        await auth.setCustomUserClaims(user.uid, {
          ...claims,
          role: 'authenticated',
        });
      }

      console.log(`${apply ? 'UPDATED' : 'WOULD UPDATE'}: ${user.uid}`);
    }
  } while (nextPageToken);

  console.log(`Total Firebase users checked: ${total}`);
  console.log(apply ? 'Update completed.' : 'Dry run only. No claims changed.');
}

main().catch((error) => {
  console.error(error.message);
  process.exitCode = 1;
});
