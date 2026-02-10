# MatchPoint Backend

A dating app API built with **Ruby on Rails 8.1**, **PostgreSQL**, **GraphQL**, **JWT authentication**, and **Cloudinary** for image uploads.

## Prerequisites

- Ruby (check `.ruby-version` or use the latest stable release)
- [Bundler](https://bundler.io/)
- A [NeonDB](https://neon.tech/) PostgreSQL instance (or any PostgreSQL database)
- A [Cloudinary](https://cloudinary.com/) account (for image uploads)

## Getting Started

### 1. Install dependencies

```bash
bundle install
```

### 2. Configure environment variables

Create a `.env` file in the project root (loaded automatically by `dotenv-rails`):

```env
DATABASE_URL=postgres://username:password@ep-xxxxx.region.aws.neon.tech/matchpoint
JWT_SECRET_KEY=your_jwt_secret_here
CLOUDINARY_URL=cloudinary://api_key:api_secret@cloud_name
```

| Variable         | Description                                      | Required |
| ---------------- | ------------------------------------------------ | -------- |
| `DATABASE_URL`   | PostgreSQL connection string                     | Yes      |
| `JWT_SECRET_KEY` | Secret key used to sign and verify JWT tokens    | Yes      |
| `CLOUDINARY_URL` | Cloudinary connection URL for image uploads      | Yes      |
| `FRONTEND_URL`   | Allowed CORS origin (defaults to `http://localhost:5173`) | No |

### 3. Set up the database

```bash
rails db:create
rails db:migrate
rails db:seed   # optional — loads sample data
```

### 4. Start the server

```bash
rails server
```

The API will be available at **http://localhost:3000**.

### 5. Explore the API

- **GraphQL endpoint:** `POST /graphql`
- **GraphiQL IDE:** visit `http://localhost:3000/graphiql` in your browser (development only)

## Running Tests

```bash
bundle exec rspec
```

## Tech Stack

| Layer          | Technology                |
| -------------- | ------------------------- |
| Framework      | Rails 8.1 (API mode)     |
| Database       | PostgreSQL                |
| API            | GraphQL (graphql-ruby)    |
| Auth           | JWT + bcrypt              |
| File Uploads   | Cloudinary + Active Storage |
| Testing        | RSpec, FactoryBot, Faker  |
| Web Server     | Puma                      |
