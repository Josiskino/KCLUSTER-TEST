const origin = 'http://127.0.0.1:8080';
const collection = `${origin}/v1/projects/demo-kcluster/databases/(default)/documents/workspaces/demo/interventions`;
const sites = [
  ['north-cabinet', 'Network cabinet inspection', 'Agoè, Lomé', 'Inspect the cabinet, verify the power supply and record the result.', 6.2159, 1.1782, 'scheduled', 8],
  ['east-fiber', 'Fiber link test', 'Bè, Lomé', 'Check the optical link and verify the signal readings at the endpoint.', 6.1488, 1.2485, 'in_progress', 9],
  ['market-router', 'Router replacement', 'Grand Marché, Lomé', 'Replace the site router and verify that the network reconnects.', 6.1297, 1.2276, 'scheduled', 10],
  ['west-power', 'Backup power check', 'Adidogomé, Lomé', 'Check the backup battery and run a short transfer test.', 6.1912, 1.1614, 'scheduled', 11],
  ['port-sensor', 'Sensor calibration', 'Port area, Lomé', 'Calibrate the outdoor sensor and confirm the expected readings.', 6.1353, 1.2848, 'completed', 12],
  ['airport-relay', 'Relay maintenance', 'Airport district, Lomé', 'Inspect the relay housing and confirm normal transmission.', 6.1662, 1.2556, 'completed', 13],
];

const text = (stringValue) => ({ stringValue });
const number = (doubleValue) => ({ doubleValue });
const today = new Date();

for (const [id, title, address, description, lat, lng, status, hour] of sites) {
  const scheduledAt = new Date(Date.UTC(today.getUTCFullYear(), today.getUTCMonth(), today.getUTCDate(), hour));
  const response = await fetch(`${collection}?documentId=${id}`, {
    method: 'POST',
    headers: { 'Authorization': 'Bearer owner', 'Content-Type': 'application/json' },
    body: JSON.stringify({
      fields: {
        title: text(title),
        address: text(address),
        description: text(description),
        latitude: number(lat),
        longitude: number(lng),
        status: text(status),
        scheduledAt: { timestampValue: scheduledAt.toISOString() },
      },
    }),
  });

  if (!response.ok && response.status !== 409) {
    throw new Error(`Unable to seed ${id}: ${response.status} ${await response.text()}`);
  }
}
console.log(`Demo interventions ready (${sites.length}).`);
