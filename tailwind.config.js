module.exports = {
  // Use class-based dark mode so your ThemeContext (which toggles the
  // `dark` class on the documentElement) works as expected.
  darkMode: 'class',
  content: [
    './index.html',
    './src/**/*.{js,jsx,ts,tsx,html}'
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
