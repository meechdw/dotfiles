local cmp = require("blink.cmp")

cmp.build():pwait()

cmp.setup({
  sources = {
    providers = {
      markdown = {
        name = "RenderMarkdown",
        module = "render-markdown.integ.blink",
      },
    },
  },
})
