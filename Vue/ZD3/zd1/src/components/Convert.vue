<script setup>
import { ref, computed } from 'vue'

const mode = ref('feet')
const value = ref(0)

const result = computed(() => {
  if (mode.value === 'feet') return value.value * 0.3048
  if (mode.value === 'miles') return value.value * 1.852
  if (mode.value === 'degrees') return value.value * Math.PI / 180
  if (mode.value === 'temp') return value.value * 9 / 5 + 32
})
</script>

<template>
  <div class="convert-page">
    <h2 class="page-title">Перевод единиц</h2>

    <select v-model="mode" class="form-select mb-3">
      <option value="feet">Футы в метры</option>
      <option value="miles">Морские мили в километры</option>
      <option value="degrees">Градусы в радианы</option>
      <option value="temp">Цельсий в Фаренгейт</option>
    </select>

    <input v-model.number="value" class="form-control mb-3" placeholder="Введите значение">

    <div class="result-box">
      Результат: <span class="result-value">{{ result }}</span>
    </div>
  </div>
</template>