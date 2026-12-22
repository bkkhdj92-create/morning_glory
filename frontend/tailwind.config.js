/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./src/**/*.{html,ts}"],
  theme: {
    extend: {
      colors: {
        mg: {
          primary: "#59358F",
          "primary-dark": "#432570",
          "primary-light": "#7853AE",
          lavender: "#F3EDFC",
          soft: "#E9DDF7",
          ink: "#292044",
          muted: "#6E6288",
          green: "#4B8B59",
          "green-soft": "#EAF5EC",
          sage: "#759E7B",
          amber: "#D9B24C"
        }
      },
      fontFamily: {
        display: ['"Playfair Display"', '"Lora"', "Georgia", "serif"],
        serif: ['"Lora"', "Georgia", "serif"],
        sans: ['"Plus Jakarta Sans"', '"Inter"', "Arial", "sans-serif"]
      },
      boxShadow: {
        mg: "0 10px 30px -10px rgba(89, 53, 143, 0.14)",
        "mg-lg": "0 20px 50px -15px rgba(89, 53, 143, 0.22)"
      }
    }
  },
  plugins: []
};
