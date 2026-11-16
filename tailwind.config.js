/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './app/helpers/**/*.rb',
    './app/views/**/*.{erb,haml,html,slim}',
    './app/javascript/**/*.js'
  ],
  theme: {
    extend: {
      colors: {
        irish: {
          DEFAULT: '#169b62',
          dark:    '#117a4e',
          darker:  '#0d5c3a',
          light:   '#e6f7f0',
          lighter: '#f0fbf6',
        },
        primary: '#2563eb',
        secondary: '#10b981',
        accent: '#f59e0b'
      }
    }
  },
  plugins: [
    require('@tailwindcss/forms')
  ]
}
