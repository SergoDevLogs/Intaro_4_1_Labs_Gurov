import { createRouter, createWebHistory } from 'vue-router'
import HomePage from '../components/HomePage.vue'
import AddResume from '../components/AddResume.vue'
import EditResume from '../components/EditResume.vue'

const routes = [
  { path: '/', component: HomePage },
  { path: '/add', component: AddResume },
  { path: '/edit/:id', component: EditResume }
]

export default createRouter({
  history: createWebHistory(),
  routes
})
