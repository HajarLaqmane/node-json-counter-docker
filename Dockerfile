FROM node:18-alpine

# Dossier de travail dans le conteneur
WORKDIR /app

# Copier les fichiers de dépendances
COPY package*.json ./
RUN npm install

# Copier tout le projet
COPY . .

# Port exposé (Azure injecte PORT mais on met 3000 par défaut)
EXPOSE 3000

# Commande de lancement
CMD ["npm", "start"]