const db = require('../config/db');
(async () => {
  const { rows } = await db.query('SELECT status, COUNT(*) FROM online_quotation_requests GROUP BY status;');
  console.log(JSON.stringify(rows, null, 2));
  process.exit(0);
})().catch(err => { console.error(err); process.exit(1); });
