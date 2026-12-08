# CloudTrack

A small static website used to practise four cloud-computing workflows: AWS deployment, Git/GitHub, Docker, and GitHub Actions.

## Run locally

Open `index.html` in a browser, or use the VS Code Live Server extension if installed.

## Run with Docker

```bash
docker build -t cloudtrack .
docker run --name cloudtrack -d -p 8080:80 cloudtrack
```

Open http://localhost:8080.

To stop and remove the container:

```bash
docker stop cloudtrack
docker rm cloudtrack
```

## Run with Docker Compose

```bash
docker compose up --build -d
```

Open http://localhost:8080. Stop it with:

```bash
docker compose down
```

## Git workflow practice

```bash
git init
git add .
git commit -m "Initial CloudTrack project"
git branch -M main
git switch -c feature/update-copy
```

Make a small edit, then:

```bash
git add .
git commit -m "Update project copy"
git switch main
git merge feature/update-copy
```

## GitHub Actions

The workflow in `.github/workflows/ci.yml` runs on every push and pull request. It checks that the website files and Dockerfile exist and that the HTML contains the expected page title.

## AWS deployment notes

For the Week 1 task, deploy the static files to an EC2 web server and upload a copy of the site files to an S3 bucket. Use an IAM role with only the permissions needed for the task. Do not put access keys, passwords, or other secrets in this repository.

## Project scope

This repository contains the application and practice configuration. An AWS deployment, Docker Hub push, GitHub repository, and successful CI run must each be performed and verified separately before reporting them as completed.
