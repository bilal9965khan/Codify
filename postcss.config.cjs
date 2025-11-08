module.exports = {
  plugins: {
    // Tailwind's PostCSS plugin moved to a separate package. Use the
    // `@tailwindcss/postcss` package here so PostCSS can resolve it.
    '@tailwindcss/postcss': {},
    autoprefixer: {},
  }
}
