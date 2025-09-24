# Defininmos la imagen base
FROM node:22-alpine

# añadimos la plataforma de la imagen base
# FROM --platform=linux/amd64 node:22-alpine

# # añadimos la plataforma de la imagen base mediant buildx
# FROM --platform=$BUILDPLATFORM node:22-alpine

# ya viene una carpeta interna llamada /app
# similar a hacer un cd a la carpeta /app
WORKDIR /app

# copiamos source destiny
# ./ hace referencia a la carpeta que definimos como WORKDIR
# si no tenemos WORKDIR, entonces deberiamos colocar /app/
# COPY app.js package.json ./

# solo se ejecutar´cuando haya cambios en el archivo package.json
COPY package.json ./

RUN npm install

# solo se ejecutar´cuando haya cambios en el archivo app.js
# COPY app.js ./

# Copiamo todo lo que hay en el directorio actual al WORKDIR
COPY . .

# # ejecutamos comandos en el contenedor al construir la imagen
# RUN npm install

# Realiza test
RUN npm run test

# Eliminar archios y dependencias innecesarias
RUN rm -rf test && rm -rf node_modules

# instalamos lad depenecias pero solo en modo prod
RUN npm install --prod

# Comando que se ejecuta al levantar el contenedor
CMD ["node", "app.js"]
