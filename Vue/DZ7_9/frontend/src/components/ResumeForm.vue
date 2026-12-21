<script setup>
import { ref, watch } from 'vue'
import PhoneField from './PhoneField.vue'
import CityField from './CityField.vue'
import EducationField from './EducationField.vue'

const props = defineProps({
  initial: { type: Object, default: () => ({}) }
})

const emit = defineEmits(['submit'])

const job = ref(props.initial.job || '')
const city = ref(props.initial.city || '')
const photo = ref(props.initial.photo || '')
const photoError = ref(false)
const name = ref(props.initial.name || '')
const phone = ref(props.initial.phone || '')
const email = ref(props.initial.email || '')
const birth = ref(props.initial.birth || '')
const status = ref(props.initial.status || 'Новый')
const salary = ref(props.initial.salary || '')
const skills = ref(props.initial.skills || '')
const about = ref(props.initial.about || '')

watch(photo, () => {
  photoError.value = false
})

const educations = ref(
  props.initial.educations && props.initial.educations.length
    ? props.initial.educations.map((e) => ({ ...e }))
    : [{ level: '', institution: '', faculty: '', specialization: '', graduationYear: '' }]
)

function submit() {
  emit('submit', {
    job: job.value,
    city: city.value,
    photo: photo.value,
    name: name.value,
    phone: phone.value,
    email: email.value,
    birth: birth.value,
    status: status.value,
    educations: educations.value.map((e) => ({ ...e })),
    salary: salary.value,
    skills: skills.value,
    about: about.value
  })
}
</script>

<template>
  <div class="row">
    <div class="col-md-6 mx-auto">
      <input v-model="job" class="form-control mb-2" placeholder="Профессия">
      <CityField v-model="city" />
      <input v-model="photo" class="form-control mb-2" placeholder="Ссылка на фото">
      <img
        v-if="photo && !photoError"
        :src="photo"
        class="photo-preview"
        alt="Предпросмотр фото"
        @error="photoError = true"
      >
      <input v-model="name" class="form-control mb-2" placeholder="ФИО">

      <PhoneField v-model="phone" />

      <input v-model="email" class="form-control mb-2" placeholder="Email">
      <input v-model="birth" class="form-control mb-2" placeholder="Дата рождения">

      <select v-model="status" class="form-select mb-2">
        <option value="Новый">Новый</option>
        <option value="Назначено собеседование">Назначено собеседование</option>
        <option value="Принят">Принят</option>
        <option value="Отказ">Отказ</option>
      </select>

      <EducationField :educations="educations" :city="city" />

      <input v-model="salary" class="form-control mb-2" placeholder="Желаемая зарплата">
      <input v-model="skills" class="form-control mb-2" placeholder="Ключевые навыки">
      <textarea v-model="about" class="form-control mb-2" placeholder="О себе"></textarea>

      <button class="btn btn-primary" @click="submit">Применить</button>
    </div>
  </div>
</template>
