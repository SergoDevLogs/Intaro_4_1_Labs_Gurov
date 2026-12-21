<script setup>
import { ref, watch } from 'vue'

const props = defineProps({
  modelValue: { type: String, default: '' },
  city: { type: String, default: '' }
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
      const searchText = `${val} университет`
      const url = `/yandex-suggest/v1/suggest?apikey=${apikey}&text=${encodeURIComponent(searchText)}&types=biz&results=7`
      const res = await fetch(url)
      const data = await res.json()

      const items = (data.results || [])
        .map(item => item.title?.text || item.displayName || '')
        .filter(name => /университет|институт|академия/i.test(name))

      suggestions.value = items
      showList.value = items.length > 0
    } catch (e) {
      suggestions.value = []
    }
  }, 400)
})

function selectItem(name) {
  isSelecting = true
  query.value = name
  showList.value = false
}
</script>

<template>
  <div class="position-relative">
    <input
      v-model="query"
      class="form-control mb-2"
      placeholder="Учебное заведение"
      @focus="showList = suggestions.length > 0"
    >
    <ul
      v-if="showList"
      class="list-group position-absolute w-100"
      style="z-index: 1000; max-height: 200px; overflow-y: auto;"
    >
      <li
        v-for="(item, i) in suggestions"
        :key="i"
        class="list-group-item list-group-item-action"
        style="cursor: pointer;"
        @click="selectItem(item)"
      >
        {{ item }}
      </li>
    </ul>
  </div>
</template>
