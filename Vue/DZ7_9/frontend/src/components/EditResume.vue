<script setup>
import { ref, onMounted } from 'vue'
import { useStore } from 'vuex'
import { useRoute, useRouter } from 'vue-router'
import ResumeForm from './ResumeForm.vue'
import * as api from '../api'

const store = useStore()
const route = useRoute()
const router = useRouter()
const cv = ref(null)
const error = ref('')
const savingError = ref('')

onMounted(async () => {
  try {
    cv.value = await api.getById(route.params.id)
  } catch (e) {
    error.value = e.message || 'Резюме не найдено'
  }
})

async function onSubmit(data) {
  try {
    await store.dispatch('edit', { id: route.params.id, data })
    router.push('/')
  } catch (e) {
    savingError.value = e.message
  }
}
</script>

<template>
  <div>
    <router-link to="/" class="back-link">Назад к списку</router-link>
    <h2 class="page-title">Редактирование резюме</h2>
    <div v-if="error" class="alert alert-danger">{{ error }}</div>
    <div v-else-if="savingError" class="alert alert-danger">{{ savingError }}</div>
    <ResumeForm v-if="cv" :initial="cv" @submit="onSubmit" />
  </div>
</template>
