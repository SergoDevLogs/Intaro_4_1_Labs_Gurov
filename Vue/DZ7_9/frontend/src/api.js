const BASE = '/api/cv'

async function handle(res) {
  const data = await res.json()
  if (!res.ok) throw new Error(data.error || 'Ошибка запроса')
  return data
}

export function getList() {
  return fetch(BASE).then(handle)
}

export function getById(id) {
  return fetch(`${BASE}/${id}`).then(handle)
}

export function add(data) {
  return fetch(`${BASE}/new/add`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
  }).then(handle)
}

export function edit(id, data) {
  return fetch(`${BASE}/${id}/edit`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
  }).then(handle)
}

export function updateStatus(id, status) {
  return fetch(`${BASE}/${id}/status/update`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ status })
  }).then(handle)
}
