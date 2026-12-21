<script setup>
import EducationItem from './EducationItem.vue'

const props = defineProps({
  educations: { type: Array, required: true },
  city: { type: String, default: '' }
})

function addEducation() {
  props.educations.push({
    level: '',
    institution: '',
    faculty: '',
    specialization: '',
    graduationYear: ''
  })
}

function removeEducation(index) {
  if (index > 0) props.educations.splice(index, 1)
}
</script>

<template>
  <div>
    <EducationItem
      v-for="(edu, index) in educations"
      :key="index"
      :item="edu"
      :index="index"
      :city="city"
      @remove="removeEducation"
    />

    <button
      type="button"
      class="btn-add-education"
      @click="addEducation"
    >
      Указать ещё одно место обучения
    </button>
  </div>
</template>
