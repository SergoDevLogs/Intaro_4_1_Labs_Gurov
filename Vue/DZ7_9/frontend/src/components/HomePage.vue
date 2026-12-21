<script setup>
import { onMounted } from 'vue'
import { useStore } from 'vuex'
import StatusColumn from './StatusColumn.vue'

const store = useStore()
const statuses = ['Новый', 'Назначено собеседование', 'Принят', 'Отказ']

onMounted(() => store.dispatch('load'))

function onStatusChange(cv, status) {
  store.dispatch('changeStatus', { id: cv.id, status })
}
</script>

<template>
  <div>
    <div class="home-header">
      <h2 class="page-title">База данных резюме</h2>
      <router-link to="/add" class="btn btn-primary">Новое резюме</router-link>
    </div>

    <div class="board">
      <StatusColumn
        v-for="s in statuses"
        :key="s"
        :status="s"
        :items="store.getters.byStatus(s)"
        @change="onStatusChange"
      />
    </div>
  </div>
</template>
