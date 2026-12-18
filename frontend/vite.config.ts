import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    port: 5173,
    proxy: {
      // Dev rejimida /api so'rovlari backend'ga yo'naltiriladi
      '/api': 'http://localhost:4000',
    },
  },
})
