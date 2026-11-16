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
