/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {
      colors: {
        brand: '#4B3EFF',
        accent: '#00C389',
        warning: '#F59E0B',
        danger: '#EF4444',
        bg: '#F8F9FF',
      },
      fontFamily: {
        sans: ['Inter', 'sans-serif'],
        devanagari: ['Noto Sans Devanagari', 'sans-serif'],
      },
      screens: {
        'tablet': '768px',
      },
    },
  },
  plugins: [],
}
