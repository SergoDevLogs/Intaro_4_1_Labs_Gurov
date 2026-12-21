import { createStore } from 'vuex'
import * as api from '../api'

export default createStore({
  state: {
    resumes: []
  },
  getters: {
    byStatus: (state) => (status) => state.resumes.filter((cv) => cv.status === status)
  },
  mutations: {
    setResumes(state, list) {
      state.resumes = list
    },
    addResume(state, cv) {
      state.resumes.push(cv)
    },
    updateResume(state, cv) {
      const i = state.resumes.findIndex((x) => x.id === cv.id)
      if (i !== -1) state.resumes.splice(i, 1, cv)
    },
    setStatus(state, { id, status }) {
      const cv = state.resumes.find((x) => x.id === id)
      if (cv) cv.status = status
    }
  },
  actions: {
    async load({ commit }) {
      const list = await api.getList()
      commit('setResumes', list)
    },
    async add({ commit }, data) {
      const cv = await api.add(data)
      commit('addResume', cv)
      return cv
    },
    async edit({ commit }, { id, data }) {
      const cv = await api.edit(id, data)
      commit('updateResume', cv)
      return cv
    },
    async changeStatus({ commit }, { id, status }) {
      commit('setStatus', { id, status })
      await api.updateStatus(id, status)
    }
  }
})
