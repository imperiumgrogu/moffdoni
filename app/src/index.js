const express = require('express');
const app = express();
const port = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.send(`<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Leads</title>
  <style>
    body { font-family: Arial, sans-serif; background: #f4f4f4; display: flex; align-items: center; justify-content: center; height: 100vh; margin: 0; }
    .card { background: white; padding: 2rem; border-radius: 16px; box-shadow: 0 12px 30px rgba(0,0,0,0.12); text-align: center; }
    button { margin: 0.5rem; padding: 1rem 2rem; border: none; border-radius: 8px; color: white; background: #c62828; font-size: 1rem; cursor: pointer; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Which color do you like?</h1>
    <button>Red</button>
    <button>Red</button>
  </div>
</body>
</html>`);
});

app.get('/health', (req, res) => res.json({ status: 'ok' }));

app.listen(port, () => {
  console.log(`Leads app listening on port ${port}`);
});
