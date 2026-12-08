# Waves Explorer

Waves Blockchain Explorer is available on https://wavesexplorer.com

## Setup

Install [NodeJS](https://nodejs.org/en/download/)

Install [yarn](https://yarnpkg.com/lang/en/docs/install/)

Install gulp-cli:
```
yarn global add gulp-cli
```

## Run locally

From the project directory run:

```
yarn install 
yarn start
```

Your browser will open local version of Waves Explorer automatically.

## Build

Build process creates ./dist directory with Waves Explorer distribution that supports mainnet, testnet and a custom network. 
To create the distribution, run from the project directory:
```
gulp buildOfficialProd
```

## Deploy to GitHub Pages

The explorer is published with GitHub Pages from the `docs` folder of the `master` branch
and is available at https://explorer.aintcoin.org.

Node.js 18+ is required to install dependencies and build the app.

To rebuild the site and publish it:
```
yarn build:gh-pages
git add docs
git commit -m "Update explorer build"
git push
```

`yarn build:gh-pages` builds the production bundle, copies it to `docs` and adds the files
GitHub Pages needs: `CNAME` (custom domain), `.nojekyll` and `404.html` (browser router fallback).

