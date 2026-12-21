<script setup>
import { computed } from 'vue'

const props = defineProps({
  cv: { type: Object, required: true }
})

const fallback = 'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="80" height="80"><rect width="80" height="80" fill="%23e5e2de"/><text x="40" y="46" font-size="28" text-anchor="middle" fill="%23999999">?</text></svg>'

function parseBirth(value) {
  if (!value) return null
  const m = String(value).match(/^(\d{1,2})\.(\d{1,2})\.(\d{4})$/)
  if (m) return new Date(Number(m[3]), Number(m[2]) - 1, Number(m[1]))
  const t = Date.parse(String(value))
  return Number.isNaN(t) ? null : new Date(t)
}

const age = computed(() => {
  const d = parseBirth(props.cv.birth)
  if (!d) return null
  const now = new Date()
  let years = now.getFullYear() - d.getFullYear()
  const before = now.getMonth() < d.getMonth() || (now.getMonth() === d.getMonth() && now.getDate() < d.getDate())
  if (before) years--
  return years
})
</script>

<template>
  <router-link :to="`/edit/${cv.id}`" class="cv-card">
    <img :src="cv.photo || fallback" class="cv-card__photo" alt="Фото">
    <div class="cv-card__info">
      <div class="cv-card__job">{{ cv.job || 'Профессия' }}</div>
      <div class="cv-card__name">{{ cv.name || 'ФИО' }}</div>
      <div class="cv-card__age">{{ age === null ? '—' : age + ' лет' }}</div>
    </div>
  </router-link>
</template>
