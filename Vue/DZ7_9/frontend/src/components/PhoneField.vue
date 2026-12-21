<script setup>
import { computed } from 'vue'

const props = defineProps({
  modelValue: {
    type: String,
    default: ''
  }
})

defineEmits(['update:modelValue'])

const error = computed(() => {
  if (props.modelValue === '') return ''
  if (!/^\d+$/.test(props.modelValue)) return 'Телефон может содержать только цифры'
  if (props.modelValue.length < 6) return 'Телефон должен содержать минимум 6 цифр'
  if (props.modelValue.length > 10) return 'Телефон должен содержать максимум 10 цифр'
  return ''
})
</script>

<template>
  <input
    :value="modelValue"
    class="form-control mb-2"
    placeholder="Телефон"
    @input="$emit('update:modelValue', $event.target.value)"
  >
  <div v-if="error" class="text-danger mb-2">{{ error }}</div>
</template>
