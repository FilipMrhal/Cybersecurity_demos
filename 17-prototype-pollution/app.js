const express = require('express');
const _ = require('lodash');
const app = express();
app.use(express.json());

app.post('/api/merge', (req, res) => {
  const user = {};
  _.merge(user, req.body);
  res.json({ user, isAdmin: ({}).isAdmin || false });
});

app.get('/api/check', (req, res) => {
  const obj = {};
  res.json({ isAdmin: obj.isAdmin || false });
});

app.listen(3000, () => console.log('Listening on :3000'));
