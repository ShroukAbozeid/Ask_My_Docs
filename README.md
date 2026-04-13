# Ask My Docs

A Rails application for managing documents with embeddings for semantic search.

## Setup Instructions

### Prerequisites

- Ruby 3.4.9
- PostgreSQL 17 (or via Docker)
- Node.js/Yarn

### Installation

1. **Clone the repository and install dependencies:**
   ```bash
   bundle install
   ```

2. **Start PostgreSQL (using Docker Compose):**
   ```bash
   docker-compose up -d postgres
   ```

3. **Create and setup the database:**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Start the Rails server:**
   ```bash
   ./bin/dev
   ```

The application will be available at `http://localhost:3000`

### Database Configuration

The app uses PostgreSQL. Development database credentials are configured in `.env.development`:
- User: `postgres`
- Password: `postgres`
- Host: `localhost`
- Port: `5432`

### Models

- **User**: Stores user information with name and email
- **Document**: Represents uploaded documents with file attachments via Active Storage
- **Chunk**: Text chunks extracted from documents with embeddings storage

### Services (job queues, cache servers, search engines, etc.)

- Solid Queue for background jobs
- Solid Cache for caching
- Solid Cable for WebSockets

### Deployment

See `config/deploy.yml` for Kamal deployment configuration.
