# Lawn Alert

The Utah DNR publishes a [Weekly Lawn Watering Guide](https://conservewater.utah.gov/weekly-lawn-watering-guide/) with a recommended water distribution amount for each county. I'd like to use this guide without the need to check back each week.

This app allows users to subscribe to be notified by email when the guide is changed for their county.

The watering guide's data is available in tabular format in [this Google Sheet.](https://docs.google.com/spreadsheets/d/1zuDDgkmWXHZ8H2gc3iW240930zOgRdoBvBEWsbJydhQ/edit?gid=0#gid=0) The app should poll this sheet hourly, compare each county's number of irrigations to the last fetch, then send an email to all subscribed users for each changed county.

## TODO

[x] Fetch watering data periodically
[x] Display current watering data
[x] Run job worker process in production
[ ] RSS feed
[ ] Allow subscription signups for email alerts
[ ] Send email alerts when watering data changes
[x] Implement authentication for Mission Control - Jobs UI (/jobs)
[ ] Validate fetched data format and contents
[ ] Migrate counties to use records and foreign keys

## Development

Start a development server:

```sh
docker build -t lawn-alert .
docker-compose up web
```

Start a development environment:

```sh
docker run --rm -it -v "${PWD}:/rails" node bash -c "cd /rails && bash"
docker run --rm -it -v "${PWD}:/rails" node bash -c "cd /rails && npm install -g @anthropic-ai/claude-code && claude"
```

## Deployment

Initialize the app, machines, and volumes:

```sh
fly launch --dockerfile ./Dockerfile
fly volume create sqlite_data -r dfw -n 1
fly machine create \
  --region dfw \
  --name scheduled-job-trigger \
  --schedule hourly \
  --entrypoint /rails/bin/scheduled-entrypoint \
  registry.fly.io/lawn-alert
```

Then, deploy when changes are made:

```sh
# Build, push, and deploy app image
fly deploy --ha=false
# Update scheduled-job-trigger with the new image
fly image update --yes --image $(fly machine list --json | jq -r '.[] | select(.config.metadata.fly_process_group == "app") | .config.image')
```
