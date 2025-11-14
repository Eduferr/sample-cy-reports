FROM cypress/base:latest

# Diretório de trabalho
WORKDIR /home/cypress/

# Atualiza pacotes e instala Java (para Allure)
RUN apt-get update && apt-get install -y default-jre

# Copia o projeto para dentro do container
COPY . /home/cypress/

# Volume para salvar o relatório do Allure
VOLUME [ "/home/cypress/allure-report" ]

# Instala as dependências do projeto
RUN npm install

# Instala o binário do Cypress DENTRO DA IMAGEM
RUN npx cypress cache clear && \
    npx cypress install --force

# Comando padrão ao subir o container
CMD ["npm", "run", "test:allure"]
