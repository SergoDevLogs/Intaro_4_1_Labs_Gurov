<script setup>
import { ref } from 'vue'
import QueriesPanel from './components/QueriesPanel.vue'
import ApiErrorsPanel from './components/ApiErrorsPanel.vue'

const page = ref('queries')
</script>

<template>
  <div class="app-wrapper">
    <nav class="app-nav">
      <button
        class="btn me-2"
        :class="page === 'queries' ? 'btn-primary' : 'btn-outline-primary'"
        @click="page = 'queries'"
      >
        Запросы
      </button>
      <button
        class="btn"
        :class="page === 'api' ? 'btn-primary' : 'btn-outline-primary'"
        @click="page = 'api'"
      >
        JSON
      </button>
    </nav>

    <QueriesPanel v-if="page === 'queries'" />
    <ApiErrorsPanel v-if="page === 'api'" />
  </div>
</template>
