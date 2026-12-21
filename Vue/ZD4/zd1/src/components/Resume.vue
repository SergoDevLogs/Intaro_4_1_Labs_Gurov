
<script setup>
import { ref, computed } from 'vue'

const job = ref('')
const city = ref('')
const photo = ref('')
const name = ref('')
const phone = ref('')
const email = ref('')
const birth = ref('')
const educationLevel = ref('')
const institution = ref('')
const faculty = ref('')
const specialization = ref('')
const graduationYear = ref('')
const salary = ref('')
const skills = ref('')
const about = ref('')

const applied = ref({
  job: '',
  city: '',
  photo: '',
  name: '',
  phone: '',
  email: '',
  birth: '',
  educationLevel: '',
  institution: '',
  faculty: '',
  specialization: '',
  graduationYear: '',
  salary: '',
  skills: '',
  about: ''
})

const phoneError = computed(() => {
  if (phone.value === '') return ''
  if (!/^\d+$/.test(phone.value)) return 'Телефон может содержать только цифры'
  if (phone.value.length < 6) return 'Телефон должен содержать минимум 6 цифр'
  if (phone.value.length > 10) return 'Телефон должен содержать максимум 10 цифр'
  return ''
})

const resume = computed(() => applied.value)

function apply() {
  applied.value = {
    job: job.value,
    city: city.value,
    photo: photo.value,
    name: name.value,
    phone: phone.value,
    email: email.value,
    birth: birth.value,
    educationLevel: educationLevel.value,
    institution: institution.value,
    faculty: faculty.value,
    specialization: specialization.value,
    graduationYear: graduationYear.value,
    salary: salary.value,
    skills: skills.value,
    about: about.value
  }
}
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
        <div v-if="phoneError" class="text-danger mb-2">{{ phoneError }}</div>

        <input v-model="email" class="form-control mb-2" placeholder="Email">
        <input v-model="birth" class="form-control mb-2" placeholder="Дата рождения">

        <select v-model="educationLevel" class="form-select mb-2">
          <option value="" disabled>Уровень</option>
          <option value="Среднее">Среднее</option>
          <option value="Среднее специальное">Среднее специальное</option>
          <option value="Неоконченное высшее">Неоконченное высшее</option>
          <option value="Высшее">Высшее</option>
        </select>

        <div v-if="educationLevel !== '' && educationLevel !== 'Среднее'">
          <input v-model="institution" class="form-control mb-2" placeholder="Учебное заведение">
          <input v-model="faculty" class="form-control mb-2" placeholder="Факультет">
          <input v-model="specialization" class="form-control mb-2" placeholder="Специализация">
          <input v-model="graduationYear" class="form-control mb-2" placeholder="Год окончания">
        </div>

        <input v-model="salary" class="form-control mb-2" placeholder="Желаемая зарплата">
        <input v-model="skills" class="form-control mb-2" placeholder="Ключевые навыки">
        <textarea v-model="about" class="form-control mb-2" placeholder="О себе"></textarea>

        <button class="btn btn-primary" @click="apply">Применить</button>
      </div>

      <div class="col-md-6">
        <div class="resume-card">
          <div class="resume-header">
            <img :src="resume.photo" class="resume-photo" alt="Фото">
            <div class="resume-header-text">
              <h3 class="resume-name">{{ resume.name || 'ФИО' }}</h3>
              <p class="resume-job">{{ resume.job || 'Профессия' }}</p>
              <p class="resume-city">{{ resume.city || 'Город' }}</p>
            </div>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">Телефон:</span> {{ resume.phone || 'Не указано' }}</p>
            <p><span class="resume-label">Email:</span> {{ resume.email || 'Не указано' }}</p>
            <p><span class="resume-label">Дата рождения:</span> {{ resume.birth || 'Не указано' }}</p>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">Образование:</span> {{ resume.educationLevel || 'Не указано' }}</p>
            <p v-if="resume.educationLevel !== 'Среднее' && resume.educationLevel !== ''">
              <span class="resume-label">Учебное заведение:</span> {{ resume.institution || 'Не указано' }}
            </p>
            <p v-if="resume.educationLevel !== 'Среднее' && resume.educationLevel !== ''">
              <span class="resume-label">Факультет:</span> {{ resume.faculty || 'Не указано' }}
            </p>
            <p v-if="resume.educationLevel !== 'Среднее' && resume.educationLevel !== ''">
              <span class="resume-label">Специализация:</span> {{ resume.specialization || 'Не указано' }}
            </p>
            <p v-if="resume.educationLevel !== 'Среднее' && resume.educationLevel !== ''">
              <span class="resume-label">Год окончания:</span> {{ resume.graduationYear || 'Не указано' }}
            </p>
          </div>

          <div class="resume-divider"></div>

          <div class="resume-section">
            <p><span class="resume-label">Желаемая зарплата:</span> {{ resume.salary || 'Не указано' }}</p>
            <p><span class="resume-label">Ключевые навыки:</span> {{ resume.skills || 'Не указано' }}</p>
            <p><span class="resume-label">О себе:</span> {{ resume.about || 'Не указано' }}</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
