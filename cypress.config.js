const { defineConfig } = require("cypress");
const allureWriter = require("@shelex/cypress-allure-plugin/writer");

module.exports = defineConfig({
  e2e: {
    baseUrl: 'http://lojaebac.ebaconline.art.br/',

    setupNodeEvents(on, config) {
      // ativa o plugin Allure
      allureWriter(on, config);
      return config;
    },

  },
});
