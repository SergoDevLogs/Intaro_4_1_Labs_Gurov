<script setup>
import { ref } from 'vue'
import { useStore } from 'vuex'
import { useRouter } from 'vue-router'
import ResumeForm from './ResumeForm.vue'

const store = useStore()
const router = useRouter()
const error = ref('')

async function onSubmit(data) {
  try {
    await store.dispatch('add', data)
    router.push('/')
  } catch (e) {
    error.value = e.message
  }
}
</script>

<template>
  <div>
    <router-link to="/" class="back-link">Назад к списку</router-link>
    <h2 class="page-title">Новое резюме</h2>
    <div v-if="error" class="alert alert-danger">{{ error }}</div>
    <ResumeForm @submit="onSubmit" />
  </div>
</template>
