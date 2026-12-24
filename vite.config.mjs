import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';

export default defineConfig({
  plugins: [
    react({
      include: /\.(js|jsx)$/
    })
  ],

  build: {
    outDir: 'build',
    emptyOutDir: true
  },

  test: {
    environment: 'jsdom',
    setupFiles: './src/test-setup.js',
    globals: true,
    coverage: {
      provider: 'v8',
      reporter: ['text', 'lcov', 'clover'],
      include: ['src/**/*.{js,jsx}'],
      exclude: [
        'src/index.js',
        'src/reportWebVitals.js',
        'src/**/*.test.js',
        'src/**/*.test.jsx'
      ]
    }
  }
});