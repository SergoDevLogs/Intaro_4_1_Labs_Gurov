<script setup>
import draggable from 'vuedraggable'
import ResumeCard from './ResumeCard.vue'

const props = defineProps({
  status: { type: String, required: true },
  items: { type: Array, required: true }
})

const emit = defineEmits(['change'])

function onChange(evt) {
  if (evt.added) emit('change', evt.added.element, props.status)
}
</script>

<template>
  <div class="status-column">
    <div class="status-column__header">
      <span>{{ status }}</span>
      <span class="status-column__count">{{ items.length }}</span>
    </div>

    <draggable
      :list="items"
      group="cv"
      item-key="id"
      class="status-column__body"
      :animation="150"
      ghost-class="cv-card--ghost"
      @change="onChange"
    >
      <template #item="{ element }">
        <ResumeCard :cv="element" />
      </template>
    </draggable>
  </div>
</template>
