# Usa la imagen oficial de Node.js con Alpine Linux, versión 20.
FROM node:20-alpine

# Establece el directorio de trabajo para la aplicación frontend
WORKDIR /app/frontend

# **Paso Añadido:** Actualiza npm a la versión más reciente globalmente
RUN npm install -g npm@latest

# Exponer el puerto por el que se ejecutará la aplicación Angular
EXPOSE 4200

# Comando para iniciar la aplicación Angular (típicamente ng serve)
CMD ["npm", "start", "--", "--host", "0.0.0.0"]