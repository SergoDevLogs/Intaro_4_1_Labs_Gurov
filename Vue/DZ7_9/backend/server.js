const fs = require('fs')
const path = require('path')
const { loadEnvFile } = require('node:process');

loadEnvFile()

const express = require('express')
const cors = require('cors')
const { Pool, Client } = require('pg')

const app = express()
app.use(cors())
app.use(express.json())

const DB = {
  host: process.env.PGHOST,
  port: process.env.PGPORT,
  user: process.env.PGUSER,
  password: process.env.PGPASSWORD,
  database: process.env.PGDATABASE
}

const PORT = Number(process.env.PORT) || 3000

const pool = new Pool(DB)

function values(body) {
  return [
    body.job || '',
    body.city || '',
    body.photo || '',
    body.name || '',
    body.phone || '',
    body.email || '',
    body.birth || '',
    body.status || 'Новый',
    body.salary || '',
    body.skills || '',
    body.about || '',
    JSON.stringify(body.educations || [])
  ]
}

function idOf(req, res) {
  const id = parseInt(req.params.id, 10)
  if (Number.isNaN(id)) {
    res.status(404).json({ error: 'Резюме не найдено' })
    return null
  }
  return id
}

app.get('/api/cv', async (req, res) => {
  try {
    const { rows } = await pool.query('SELECT * FROM cv ORDER BY id')
    res.json(rows)
  } catch (e) {
    res.status(500).json({ error: e.message })
  }
})

app.get('/api/cv/:id', async (req, res) => {
  const id = idOf(req, res)
  if (id === null) return
  try {
    const { rows } = await pool.query('SELECT * FROM cv WHERE id = $1', [id])
    if (rows.length === 0) return res.status(404).json({ error: 'Резюме не найдено' })
    res.json(rows[0])
  } catch (e) {
    res.status(500).json({ error: e.message })
  }
})

app.post('/api/cv/:id/add', async (req, res) => {
  try {
    const { rows } = await pool.query(
      `INSERT INTO cv (job, city, photo, name, phone, email, birth, status, salary, skills, about, educations)
       VALUES ($1,$2,$3,$4,$5,$6,$7,$8,$9,$10,$11,$12) RETURNING *`,
      values(req.body)
    )
    res.status(201).json(rows[0])
  } catch (e) {
    res.status(500).json({ error: e.message })
  }
})

app.put('/api/cv/:id/edit', async (req, res) => {
  const id = idOf(req, res)
  if (id === null) return
  try {
    const { rows } = await pool.query(
      `UPDATE cv SET job=$1, city=$2, photo=$3, name=$4, phone=$5, email=$6, birth=$7, status=$8, salary=$9, skills=$10, about=$11, educations=$12
       WHERE id=$13 RETURNING *`,
      [...values(req.body), id]
    )
    if (rows.length === 0) return res.status(404).json({ error: 'Резюме не найдено' })
    res.json(rows[0])
  } catch (e) {
    res.status(500).json({ error: e.message })
  }
})

app.post('/api/cv/:id/status/update', async (req, res) => {
  const id = idOf(req, res)
  if (id === null) return
  try {
    const { rows } = await pool.query(
      'UPDATE cv SET status=$1 WHERE id=$2 RETURNING *',
      [req.body.status, id]
    )
    if (rows.length === 0) return res.status(404).json({ error: 'Резюме не найдено' })
    res.json(rows[0])
  } catch (e) {
    res.status(500).json({ error: e.message })
  }
})

app.listen(PORT, () => console.log('Backend running on http://localhost:' + PORT))