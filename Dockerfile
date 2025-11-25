# Gunakan Node.js versi LTS
FROM node:18

# Buat folder kerja
WORKDIR /app

# Copy file package.json dan package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy semua file project ke dalam container
COPY . .

# Port server kamu
EXPOSE 5000

# Jalankan server
CMD ["node", "server.js"]
