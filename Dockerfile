# ---------- Base Image ----------
FROM node:18-alpine AS base
WORKDIR /app

# ---------- Install Dependencies ----------
COPY package.json package-lock.json ./
RUN npm install

# ---------- Copy Source ----------
COPY . .

# ---------- Build (Medusa v2) ----------
RUN npm run build

# ---------- Production Image ----------
FROM node:18-alpine AS runner
WORKDIR /app

# Copy only necessary files
COPY --from=base /app ./

EXPOSE 9000
CMD ["npm", "start"]
