# 1. Começa com uma imagem oficial do Node.js
FROM node:24-alpine

# 2. Define o diretório de trabalho dentro do container
WORKDIR /app

# 3. Copia os arquivos de pacote para o container
COPY package.json ./

# 4. Instala as dependências (npm install)
RUN npm install

# 5. COPIA O RESTO DO CÓDIGO (Essencial para o build funcionar!)
COPY . .

# 6. Roda o build (gera a pasta 'dist' ou 'build')
# RUN npm run build

# 7. Expõe a porta padrão do Vite (5173)
EXPOSE 5173

# 8. O comando padrão para iniciar o container:
#    Roda "npm run dev" e usa "--host" para que ele 
#    seja acessível de fora do container.
CMD ["npm", "run", "dev", "--", "--host"]