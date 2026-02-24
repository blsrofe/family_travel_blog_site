import { createApp } from "vue"

const App = {
  data() {
    return {
      message: "Welcome to our family travels!",
      subtitle: "Stories, photos, and memories."
    }
  },
  template: `
    <section>
      <h2>{{ message }}</h2>
      <p>{{ subtitle }}</p>
    </section>
  `
}

document.addEventListener("DOMContentLoaded", () => {
  const root = document.getElementById("vue-root")
  if (root) {
    createApp(App).mount(root)
  }
})
