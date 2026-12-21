<script setup>
import UniversityField from './UniversityField.vue'

const props = defineProps({
  item: { type: Object, required: true },
  index: { type: Number, required: true },
  city: { type: String, default: '' }
})
const emit = defineEmits(['remove'])

const levels = ['Среднее', 'Среднее специальное', 'Неоконченное высшее', 'Высшее']
</script>

<template>
  <div class="education-item-wrapper mb-3 pt-2" :class="{ 'border-top': index > 0 }">
    <button
      v-if="index > 0"
      type="button"
      class="btn-remove-education"
      title="Удалить"
      @click="emit('remove', index)"
    >
      ✕
    </button>

    <select v-model="item.level" class="form-select mb-2">
      <option value="" disabled>Уровень</option>
      <option v-for="lv in levels" :key="lv" :value="lv">{{ lv }}</option>
    </select>

    <template v-if="item.level && item.level !== 'Среднее'">
      <UniversityField v-model="item.institution" :city="city" />
      <input v-model="item.faculty" class="form-control mb-2" placeholder="Факультет">
      <input v-model="item.specialization" class="form-control mb-2" placeholder="Специализация">
      <input v-model="item.graduationYear" class="form-control mb-2" placeholder="Год окончания">
      <div
        v-if="item.graduationYear && !/^\d{4}$/.test(item.graduationYear)"
        class="text-danger small mb-2"
      >
        Год должен состоять из 4 цифр
      </div>
    </template>
  </div>
</template>
