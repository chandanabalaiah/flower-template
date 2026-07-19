FROM node:20-alpine
 
WORKDIR /app
 
COPY package*.json ./
RUN npm install
 
COPY . .
 
EXPOSE 5000
ENV HOST=0.0.0.0
ENV PORT=5000
CMD ["npm", "start"]
