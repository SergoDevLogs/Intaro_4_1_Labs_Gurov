<script setup>
import { ref } from 'vue'
import Convert from './components/Convert.vue'
import Resume from './components/Resume.vue'

const page = ref('convert')
</script>

<template>
  <div class="app-wrapper">
    <nav class="app-nav">
    <button
      class="btn me-2"
      :class="page === 'convert' ? 'btn-primary' : 'btn-outline-primary'"
      @click="page = 'convert'"
    >
      Перевод единиц
    </button>
    <button
      class="btn"
      :class="page === 'resume' ? 'btn-primary' : 'btn-outline-primary'"
      @click="page = 'resume'"
    >
      Резюме
    </button>
    </nav>

    <Convert v-if="page === 'convert'" />
    <Resume v-if="page === 'resume'" />
  </div>
</template>