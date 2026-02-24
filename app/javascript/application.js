import { createApp } from "vue"

const App = {
  data() {
    return {
      title: "Welcome to our family travels!",
      tagline: "Stories, photos, and memories."
    }
  },
  template: `
  <div class="hero-content">
    <h1>{{ title }}</h1>
    <p>{{ tagline }}</p>
  </div>
`
}

document.addEventListener("DOMContentLoaded", () => {
  const root = document.getElementById("vue-root")
  if (root) {
    createApp(App).mount(root)
  }
})
