# OcrBrandTelegramBot

This project is configured to run with Docker for both development and production environments.

## Getting Started

### Prerequisites

*   Docker
*   Docker Compose

### Development

To start the development server with live reloading, run the following command:

```bash
docker-compose -f docker-compose.yml -f docker-compose-dev.yml up --build
```

Your application will be available at `http://localhost:4000`. The development setup uses `Dockerfile.dev` and `docker-compose-dev.yml` to enable live reloading, so any changes you make to the code will be reflected immediately.

### Production

The production environment is optimized for a small and secure footprint.

**To build the production image:**

```bash
docker-compose build
```

**To run the production application:**

```bash
docker-compose up
```

This will use the multi-stage `Dockerfile` to create a minimal release image.

## Learn more

*   Official website: https://www.phoenixframework.org/
*   Guides: https://hexdocs.pm/phoenix/overview.html
*   Docs: https://hexdocs.pm/phoenix
*   Forum: https://elixirforum.com/c/phoenix-forum
*   Source: https://github.com/phoenixframework/phoenix
