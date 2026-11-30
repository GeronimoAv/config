return {
  {
    "nvim-java/nvim-java",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "mfussenegger/nvim-dap",
      {
        "nvim-java/spring-boot.nvim",
        commit = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0",
      },
    },
    config = function()
      require("java").setup({
        -- Usar el JDK 25 ya instalado en el sistema.
        -- (nvim-java 1.54.0 está pensado para JDK 25; no descargamos otro.)
        jdk = {
          auto_install = false,
          path = "/usr/lib/jvm/java-25-openjdk-amd64",
        },
        -- jdtls + extensiones (java-test, java-debug, lombok y Spring Boot Tools)
        -- se descargan la primera vez que se abre un archivo Java.
        spring_boot_tools = {
          enable = true,
          auto_install = true,
        },
      })
      vim.lsp.enable("jdtls")
    end,
  },

  -- LazyVim usaba nvim-jdtls para Java; nvim-java no convive con él.
  { "mfussenegger/nvim-jdtls", enabled = false },
}
