<script setup>
import { ref, computed } from 'vue'

const job = ref('')
const city = ref('')
const photo = ref('')
const name = ref('')
const phone = ref('')
const email = ref('')
const birth = ref('')
const education = ref('')
const salary = ref('')
const skills = ref('')
const about = ref('')

const resume = computed(() => {
  return name.value + ', ' + job.value + ', ' + city.value
})
</script>

<template>
  <div class="resume-page">
    <h2 class="page-title">Заполнение резюме</h2>

    <div class="row">
      <div class="col-md-6">
        <input v-model="job" class="form-control mb-2" placeholder="Профессия">
        <input v-model="city" class="form-control mb-2" placeholder="Город">
        <input v-model="photo" class="form-control mb-2" placeholder="Ссылка на фото">
        <input v-model="name" class="form-control mb-2" placeholder="ФИО">
        <input v-model="phone" class="form-control mb-2" placeholder="Телефон">
        <input v-model="email" class="form-control mb-2" placeholder="Email">
        <input v-model="birth" class="form-control mb-2" placeholder="Дата рождения">
        <input v-model="education" class="form-control mb-2" placeholder="Образование">
        <input v-model="salary" class="form-control mb-2" placeholder="Желаемая зарплата">
        <input v-model="skills" class="form-control mb-2" placeholder="Ключевые навыки">
        <textarea v-model="about" class="form-control mb-2" placeholder="О себе"></textarea>
      </div>

      <div class="col-md-6">
        <div class="resume-card">
          <div class="resume-header">
            <img :src="photo" class="resume-photo" alt="Фото">
            <div class="resume-header-text">
              <h3 class="resume-name">{{ name || 'ФИО' }}</h3>
              <p class="resume-job">{{ job || 'Профессия' }}</p>
              <p class="resume-city">{{ city || 'Город' }}</p>
            </div>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">Телефон:</span> {{ phone || 'Не указано' }}</p>
            <p><span class="resume-label">Email:</span> {{ email || 'Не указано' }}</p>
            <p><span class="resume-label">Дата рождения:</span> {{ birth || 'Не указано' }}</p>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">Образование:</span> {{ education || 'Не указано' }}</p>
            <p><span class="resume-label">Желаемая зарплата:</span> {{ salary || 'Не указано' }}</p>
            <p><span class="resume-label">Ключевые навыки:</span> {{ skills || 'Не указано' }}</p>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">О себе:</span> {{ about || 'Не указано' }}</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>