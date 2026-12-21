<script setup>
import { ref, computed } from 'vue'

const data = ref(null)
const page = ref(1)
const pageSize = 10

const pages = computed(() => (data.value && data.value.rows && data.value.rows.length ? Math.ceil(data.value.rows.length / pageSize) : 1))
const paged = computed(() => {
  if (!data.value || !data.value.rows) return []
  const start = (page.value - 1) * pageSize
  return data.value.rows.slice(start, start + pageSize)
})

async function run() {
  page.value = 1
  const res = await fetch('/api/api-errors')
  data.value = await res.json()
}
</script>

<template>
  <div>
    <button class="btn btn-primary mb-3" @click="run">payload ? 'error'</button>

    <template v-if="data">
      <div v-if="data.error" class="alert alert-danger">{{ data.error }}</div>
      <template v-else>
        <div class="table-responsive">
          <table class="table table-striped">
            <thead>
              <tr>
                <th>id</th>
                <th>endpoint</th>
                <th>payload</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="row in paged" :key="row.id">
                <td>{{ row.id }}</td>
                <td>{{ row.endpoint }}</td>
                <td>{{ JSON.stringify(row.payload) }}</td>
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
