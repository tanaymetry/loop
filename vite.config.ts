import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Relative assets make the build portable to any GitHub Pages project URL.
export default defineConfig({
  base: './',
  plugins: [react()],
})
