/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./src/**/*.{html,ts}"],
  theme: {
    extend: {
      colors: {
        mg: {
          primary: "#3B3689",
          secondary: "#7371AD",
          sage: "#9AA781",
          lavender: "#F3F0F8",
          amber: "#E7C34A"
        }
      },
      fontFamily: {
        display: ['"Abril Fatface"', "serif"],
        serif: ['"Lora"', '"Times New Roman"', "serif"],
        sans: ['"Inter"', "Arial", "sans-serif"]
      }
    }
  },
  plugins: []
};
