const { defineConfig } = require('@vue/cli-service')

module.exports = defineConfig({
  transpileDependencies: true,
  devServer: {
    proxy: {
      '/api': {
        target: 'http://localhost:3000',
        changeOrigin: true
      },
      '/yandex-suggest': {
        target: 'https://suggest-maps.yandex.ru',
        changeOrigin: true,
        pathRewrite: { '^/yandex-suggest': '' }
      }
    }
  }
})
