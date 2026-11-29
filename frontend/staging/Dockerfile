# Source: https://dev.to/rodrigokamada/creating-and-running-an-angular-application-in-a-docker-container-40mk

FROM node:alpine

WORKDIR ../shortesttm-path/src/app

COPY . ../shortesttm-path/src/app

RUN npm install -g @angular/cli

RUN npm install

CMD ["ng", "serve", "--host", "0.0.0.0"]