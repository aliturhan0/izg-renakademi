/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  darkMode: 'class',
  theme: {
    extend: {
      colors: {
        primary: '#F97316',
        'primary-hover': '#EA580C',
        accent: '#DC2626',
        'accent-hover': '#B91C1C',
        dark: '#111111',
        light: '#FFFFFF',
        surface: '#F5F5F4',
        'surface-dark': '#1C1C1C',
        border: '#E7E5E4',
        'border-hover': '#D6D3D1',
        'border-dark': '#44403C',
        'border-dark-hover': '#52525B',
        background: 'var(--background)',
        foreground: 'var(--foreground)',
      },
    },
  },
  plugins: [],
}