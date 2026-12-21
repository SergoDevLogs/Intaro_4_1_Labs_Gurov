const express = require('express')
const cors = require('cors')
const { Pool } = require('pg')

const app = express()
app.use(cors())

const pool = new Pool({
  host: process.env.PGHOST,
  port: process.env.PGPORT,
  user: process.env.PGUSER,
  password: process.env.PGPASSWORD,
  database: process.env.PGDATABASE,
  client_encoding: process.env.PGCLIENTENCODING
})

const Q = {
  1: q => `SELECT * FROM product WHERE active = true AND id = ${+q.id || 4}`,
  2: () => 'SELECT id, code, name, price FROM product WHERE active = true ORDER BY sort LIMIT 100',
  3: () => 'SELECT id, code, name, price FROM product WHERE active = true ORDER BY price DESC LIMIT 100',
  4: q => `SELECT id, code, name, price FROM product WHERE active = true AND id IN (${(q.ids || '1,5,7,8,10,34').replace(/[^0-9,]/g, '')}) ORDER BY sort LIMIT 100`,
  5: q => `SELECT id, code, name, price FROM product WHERE active = true AND name LIKE '${(q.prefix || 'Товар 999').replace(/['\\%_]/g, '')}%' LIMIT 100`,
  6: q => `SELECT * FROM product WHERE active = true AND id > ${+q.minId || 9500} LIMIT 100`
}

app.get('/api/query/:id', async (req, res) => {
  const f = Q[req.params.id]
  if (!f) return res.status(404).json({ error: 'not found' })
  try {
    const sql = f(req.query)
    const r = await pool.query(sql)
    const e = await pool.query('EXPLAIN (ANALYZE, BUFFERS) ' + sql)
    res.json({ sql, rows: r.rows, rowCount: r.rowCount, plan: e.rows.map(x => x['QUERY PLAN']) })
  } catch (err) {
    res.status(500).json({ error: err.message })
  }
})

app.get('/api/api-errors', async (req, res) => {
  try {
    const r = await pool.query("SELECT id, endpoint, payload FROM api_response WHERE payload ? 'error' ORDER BY id")
    const e = await pool.query("EXPLAIN (ANALYZE, BUFFERS) SELECT id, endpoint, payload FROM api_response WHERE payload ? 'error'")
    res.json({ rows: r.rows, rowCount: r.rowCount, plan: e.rows.map(x => x['QUERY PLAN']) })
  } catch (err) {
    res.status(500).json({ error: err.message })
  }
})

app.listen(process.env.PORT, () => console.log('http://localhost:' + (process.env.PORT)))
