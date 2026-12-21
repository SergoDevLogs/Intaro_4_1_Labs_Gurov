<script setup>
import { ref, watch } from 'vue'

const props = defineProps({
  modelValue: { type: String, default: '' }
})
const emit = defineEmits(['update:modelValue'])

const query = ref(props.modelValue)
const suggestions = ref([])
const showList = ref(false)
let timer = null
let isSelecting = false

watch(query, (val) => {
  emit('update:modelValue', val)

  if (isSelecting) {
    isSelecting = false
    return
  }

  if (!val || val.length < 1) {
    suggestions.value = []
    showList.value = false
    return
  }

  clearTimeout(timer)
  timer = setTimeout(async () => {
    try {
      const apikey = process.env.VUE_APP_YANDEX_SUGGEST_KEY
      const url = `/yandex-suggest/v1/suggest?apikey=${apikey}&text=${encodeURIComponent(val)}&types=locality&results=100`
      const res = await fetch(url)
      const data = await res.json()
      suggestions.value = (data.results || []).map(item => item.title?.text || item.displayName || '')
      showList.value = suggestions.value.length > 0
    } catch (e) {
      suggestions.value = []
    }
  }, 300)
})

function selectCity(city) {
  isSelecting = true
  query.value = city
  showList.value = false
}
</script>

<template>
  <div class="position-relative">
    <input
      v-model="query"
      class="form-control mb-2"
      placeholder="Город"
      @focus="showList = suggestions.length > 0"
    >
    <ul
      v-if="showList"
      class="list-group position-absolute w-100"
      style="z-index: 1000; max-height: 200px; overflow-y: auto;"
    >
      <li
        v-for="(city, i) in suggestions"
        :key="i"
        class="list-group-item list-group-item-action"
        style="cursor: pointer;"
        @click="selectCity(city)"
      >
        {{ city }}
      </li>
    </ul>
  </div>
</template>
