# rafactools

Landing page for RAFAC tools: static HTML and CSS, served by nginx.

Add or change a card in the `apps` or `extensions` array in `index.html`.

```sh
docker compose up --build   # http://localhost:8080
```

Pushes to `main` build and publish one image, tagged `main-<commit>`, to `ghcr.io/kolonuk/rafactools`. Only the newest three are kept.
