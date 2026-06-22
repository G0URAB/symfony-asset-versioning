PHP Docker image with docker-compose

This creates a PHP (Apache) container optimized for Symfony development. It configures Apache to use the Symfony `public/` directory as the document root and installs Composer in the image.

Quick start (development)

1. Create a host folder for your Symfony project (we bind it to `./src/`):

```bash
mkdir -p src
```

2. Build and start the container:

```bash
docker compose up -d --build
```

3. Create a new Symfony project inside the bind-mounted folder (runs Composer in the container):

```bash
docker compose run --rm php composer create-project symfony/skeleton /var/www/html
```

4. Ensure permissions (if needed on Linux hosts):

```bash
docker compose exec php chown -R www-data:www-data /var/www/html
```

5. Open http://localhost:8080 (Symfony app served from `public/`)

Notes
- We use a host bind-mount (`./src:/var/www/html`) so files created inside the container appear on your host. If you prefer a named volume instead, remove the bind mount and use the `app-data` volume, but be aware a named volume starts empty and will hide any image-copied files until populated.
- If you get a 403 Forbidden, it usually means either the webroot is empty (no `public/index.php`) or file permissions deny Apache access — the steps above populate the webroot and set permissions.