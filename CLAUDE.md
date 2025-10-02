# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Application Overview

Lawn Alert is a Rails 8 application that notifies users by email when the Utah DNR Weekly Lawn Watering Guide changes for their county. The app polls a Google Sheets document hourly, compares irrigation data, and emails subscribers when their county's recommendations change.

Data source: https://docs.google.com/spreadsheets/d/1zuDDgkmWXHZ8H2gc3iW240930zOgRdoBvBEWsbJydhQ/edit?gid=0#gid=0

## Key Commands

### Development Server
```bash
bin/rails server
# or
bin/dev  # if using foreman/overmind for multiple processes
```

### Background Jobs
```bash
bin/jobs  # Start Solid Queue worker for background jobs
```

### Database
```bash
bin/rails db:migrate          # Run pending migrations
bin/rails db:seed             # Seed database
bin/rails db:reset            # Drop, create, migrate, and seed
bin/rails db:prepare          # Create database if needed, then migrate
```

### Testing
```bash
bin/rails test                # Run all tests
bin/rails test:system         # Run system tests
bin/rails test path/to/test   # Run specific test file
```

### Console
```bash
bin/rails console             # Interactive Rails console
```

### Code Quality
```bash
bin/rubocop                   # Run linter
bin/brakeman                  # Run security scanner
```

## Architecture

### Background Jobs
- **Job Processor**: Uses Solid Queue (database-backed, no Redis required)
- **Recurring Jobs**: Configured in `config/recurring.yml`
- **FetchWateringDataJob**: Runs hourly to fetch watering data from Google Sheets
  - Location: `app/jobs/fetch_watering_data_job.rb`
  - Currently unimplemented (placeholder with TODO comments)
  - Should fetch data, compare to previous values, and trigger email notifications

### Database
- **Development/Test**: SQLite3
- **Queue Tables**: Managed by Solid Queue in `db/queue_schema.rb`

### Web Interface
- **Framework**: Rails 7.2 with Hotwire (Turbo + Stimulus)
- **Root Page**: `home#index` - displays static "Hello World" message
- **Asset Pipeline**: Importmap (no Node.js required for JavaScript)
- **Styling**: CSS in `app/assets/stylesheets/`

## Project Structure

```
app/
├── controllers/
│   └── home_controller.rb        # Root page controller
├── jobs/
│   └── fetch_watering_data_job.rb  # Hourly data fetch job (unimplemented)
├── models/                         # (Future: User, County, WateringData models)
├── views/
│   └── home/
│       └── index.html.erb          # Root page view
config/
├── recurring.yml                   # Solid Queue recurring job schedule
├── queue.yml                       # Solid Queue configuration
└── routes.rb                       # Route definitions
```

## Future Implementation Notes

The core functionality still needs to be implemented:
1. Models for users, counties, and watering data tracking
2. Google Sheets API integration for data fetching
3. Email notification system using ActionMailer
4. User subscription management interface
