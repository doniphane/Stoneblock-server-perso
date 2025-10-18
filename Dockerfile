# Utilise une image Java 8 (requis pour Minecraft 1.12.2)
FROM openjdk:8-jre-slim

# Définit le répertoire de travail
WORKDIR /minecraft

# Copie tous les fichiers du serveur dans le conteneur
COPY . /minecraft/

# Accepte automatiquement l'EULA
RUN echo "eula=true" > eula.txt

# Expose le port par défaut de Minecraft
EXPOSE 25565

# Lance le serveur avec 5Go de RAM
CMD ["java", "-Xmx5G", "-Xms5G", "-jar", "forge-1.12.2-14.23.5.2854.jar", "nogui"]
