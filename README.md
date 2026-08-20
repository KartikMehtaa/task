# 🚀 Docker + Nginx Server Health Monitoring

A simple DevOps practice project that demonstrates Docker, Docker Compose, Nginx, Bash scripting, Linux monitoring, logging, and Git/GitHub.

---

## 📌 Project Objective

The objective of this project is to:

- Install Docker and Docker Compose
- Run an Nginx container using Docker Compose
- Configure a custom HTML page
- Display server information dynamically
- Configure automatic container restart
- Create a Bash health-check script
- Monitor CPU, Memory, Disk, Docker, and Nginx
- Save health-check results to a log file
- Push the complete project to GitHub

---

# 🏗️ Project Architecture

```text
                    ┌──────────────────────┐
                    │      EC2 Server      │
                    │      Ubuntu Linux    │
                    └──────────┬───────────┘
                               │
                               │ Port 80
                               ▼
                    ┌──────────────────────┐
                    │    Nginx Container   │
                    │      Port 80         │
                    └──────────┬───────────┘
                               │
                               ▼
                    ┌──────────────────────┐
                    │      HTML Page       │
                    │                      │
                    │ Name                 │
                    │ Date & Time          │
                    │ Hostname             │
                    │ Server IP            │
                    └──────────────────────┘


        Server Monitoring
               │
               ▼
       health-check.sh
               │
       ┌───────┼────────┬──────────┐
       ▼       ▼        ▼          ▼
      CPU    Memory    Disk      Docker
                                + Nginx
               │
               ▼
          Log File
