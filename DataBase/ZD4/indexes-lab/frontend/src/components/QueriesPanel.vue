<script setup>
import { ref, reactive, computed } from 'vue'

const QUERIES = [
  { id: 1, title: 'Страница товара', fields: [{ name: 'id', label: 'id', value: '4', type: 'number' }] },
  { id: 2, title: 'Список по умолчанию', fields: [] },
  { id: 3, title: 'Список по цене', fields: [] },
  { id: 4, title: 'Выбор менеджера', fields: [{ name: 'ids', label: 'id in', value: '1,5,7,8,10,34', type: 'text' }] },
  { id: 5, title: 'Поиск товаров', fields: [{ name: 'prefix', label: 'name like', value: 'Товар 999', type: 'text' }] },
  { id: 6, title: 'Недавно добавленные', fields: [{ name: 'minId', label: 'id >', value: '9500', type: 'number' }] }
]

const values = reactive({})
for (const q of QUERIES) for (const f of q.fields) values[q.id + ':' + f.name] = f.value

const data = ref(null)
const page = ref(1)
const pageSize = 10

const columns = computed(() => (data.value && data.value.rows && data.value.rows.length ? Object.keys(data.value.rows[0]) : []))
const pages = computed(() => (data.value && data.value.rows && data.value.rows.length ? Math.ceil(data.value.rows.length / pageSize) : 1))
const paged = computed(() => {
  if (!data.value || !data.value.rows) return []
  const start = (page.value - 1) * pageSize
  return data.value.rows.slice(start, start + pageSize)
})

async function run(q) {
  page.value = 1
  const params = new URLSearchParams()
  for (const f of q.fields) params.set(f.name, values[q.id + ':' + f.name])
  const qs = params.toString()
  const res = await fetch('/api/query/' + q.id + (qs ? '?' + qs : ''))
  data.value = await res.json()
}
</script>

<template>
  <div>
    <div v-for="q in QUERIES" :key="q.id" class="query-row">
      <span class="query-title">{{ q.id }}. {{ q.title }}</span>
      <template v-for="f in q.fields" :key="f.name">
        <span class="query-label">{{ f.label }}</span>
        <input v-model="values[q.id + ':' + f.name]" :type="f.type" class="form-control query-input">
      </template>
      <button class="btn btn-sm btn-outline-primary" @click="run(q)">Выполнить</button>
    </div>

    <template v-if="data">
      <div v-if="data.error" class="alert alert-danger">{{ data.error }}</div>
      <template v-else>
        <div class="sql-text">{{ data.sql }}</div>

        <div class="table-responsive">
          <table class="table table-striped">
            <thead>
              <tr>
                <th v-for="col in columns" :key="col">{{ col }}</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="(row, i) in paged" :key="i">
                <td v-for="col in columns" :key="col">{{ row[col] }}</td>
              </tr>
            </tbody>
          </table>
        </div>

        <div class="pager">
          <button class="btn btn-sm btn-outline-primary" :disabled="page <= 1" @click="page--">Назад</button>
          <span>{{ page }} / {{ pages }}</span>
          <button class="btn btn-sm btn-outline-primary" :disabled="page >= pages" @click="page++">Вперёд</button>
        </div>

        <pre class="plan">{{ (data.plan || []).join('\n') }}</pre>
      </template>
    </template>
  </div>
</template>
