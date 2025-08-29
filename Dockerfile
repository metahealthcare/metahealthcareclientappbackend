FROM 692859952001.dkr.ecr.ap-southeast-2.amazonaws.com/node:18.20.7-alpine 
WORKDIR /app

COPY package*.json ./

RUN npm install
COPY . .
RUN npm run build

CMD [ "node", "dist/app.js"]