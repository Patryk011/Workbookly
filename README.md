# Workbookly

Workbookly turns PDF workbooks into interactive exercises. Upload a PDF and, instead of printing it, fill it in right on
the page: type into the gaps, choose the options, play the recordings and check your answers.

## Why I built it

I learn English from workbooks in PDF and did not want to print every page just to fill it in. I built Workbookly for
myself, and private use is still its main purpose: my own books and answers stay on my computer and are not part of this
repository.

The demo is open to everyone, to show what the app looks like. It needs no account, runs entirely in your browser and
comes with a sample book. The interface is in Polish.

**[Try the live demo](https://patryk011.github.io/WorkbooklyPdf-Frontend/)** · [See the design in Figma](https://www.figma.com/design/hqst7rzz4DxzTFivtycBeF/%C4%86wiczenia-z-PDF?node-id=0-1)

![A checked exercise on a PDF page](https://raw.githubusercontent.com/Patryk011/WorkbooklyPdf-Frontend/main/docs/exercise.png)

## What is in this repository

This is the main repository. It joins the two parts of the app, added as Git submodules, and runs them with Docker.

| Path                                                              | What it is                                                         |
| ----------------------------------------------------------------- | ------------------------------------------------------------------ |
| [`frontend`](https://github.com/Patryk011/WorkbooklyPdf-Frontend) | The web app: React, TypeScript, Vite, pdf.js                       |
| [`backend`](https://github.com/Patryk011/WorkbooklyPdf-Backend)   | The API: Java, Spring Boot, PostgreSQL                             |
| `docker-compose.yml`, `docker`                                    | The whole app in containers, with nginx and daily database backups |

Each part has its own README with the details. The [frontend one](https://github.com/Patryk011/WorkbooklyPdf-Frontend#readme)
also lists the features and explains what a book consists of.

## Run it

You need Git and Docker with Compose.

```bash
git clone --recurse-submodules https://github.com/Patryk011/Workbookly.git
cd Workbookly
docker compose up -d --build
```

Open http://localhost:3000. The demo account and its sample book are ready to use. The other local accounts are described
in the [backend README](https://github.com/Patryk011/WorkbooklyPdf-Backend#key-environment-variables).

If `frontend` and `backend` are empty, you cloned without the submodules. Run `git submodule update --init`.

The default settings are for local use only: they contain known passwords and turn two-factor authentication off. On a
server, set `SPRING_PROFILES_ACTIVE=prod` and your own secrets first.

## Update the submodules

This repository remembers one commit of each part. To move both to their latest `main`:

```bash
git submodule update --remote --merge
git commit -am "chore: update submodules"
```
