# OMAI: Oriental Museum AI Guide

Welcome to **OMAI**, an intelligent mobile companion for visitors of the [Durham University Oriental Museum](https://www.durham.ac.uk/things-to-do/venues/oriental-museum/). 

Designed with the elderly and workshop participants in mind, OMAI leverages Artificial Intelligence to identify artefacts from a simple smartphone photo, offer tailored recommendations, and spark meaningful conversations about the role of AI in our daily lives.

---

## Features

- **AI-Powered Artefact Identification**: Snap a picture of an object on display, and our custom classification model will identify it instantly.
- **Intelligent Recommendations**: Discover related items in the museum's collection based on what you're currently looking at.
- **AI Education**: Learn about how the AI works behind the scenes, demystifying technology for everyday users.

---

## Architecture & Tech Stack

OMAI is built using a modern, scalable architecture separated into distinct modules:

- **Frontend (`/client`)**: A sleek, cross-platform mobile application built with **Flutter**.
- **Backend API (`/server`)**: A robust REST API built with **NestJS** (TypeScript) uniting the frontend, database, and machine learning models.
- **Machine Learning (`/models`)**: Python-based **PyTorch** image classification using **CLIP**, alongside recommendation pipelines leveraging **TF-IDF** and **Sentence BERT**.
- **Data Pipelines (`/data`)**: Scripts for automated data ingestion and syncing from the museum's existing *Adlib* collection database into our system.

---

## Project Structure

```text
software-engineering-group25-26-26/
├── client/                 # Flutter mobile application (Frontend)
├── server/                 # NestJS application (Backend API)
├── models/                 # Python machine learning models and datasets
│   ├── image_recognition/  # Classification model training and evaluation
│   └── recommender/        # Recommendation engine algorithms
├── data/                   # Data ingestion, scraping, and DB seeding scripts
└── docs/                   # Project documentation and meeting notes
```

---

## Run Instructions

Start back-end service with docker-compose
```bash
user@host ~/software-engineering-group-25-26 $ docker compose --env-file .env up --build --watch
```

On a new shell session, start the preferred method of front-end testing:
```bash
user@host ~/software-engineering-group-25-26/client $ flutter run --flavor dev
```

---


## Documentation & Resources

For deeper insights into the project's requirements, design decisions, and meeting notes, check out the `/docs` directory:

| Resource | Description |
|----------|-------------|
| [Project Info](./docs/info.md) | Core requirements, client Q&A, and MVP definitions. |
| [Communications](./docs/communications.md) | Contact details and communication protocols. |
| [Requirements](./docs/requirements_doc/main.pdf) | Formal requirements specification. |
| [Meeting Notes](./docs/meeting_notes/README.md) | Logs from our bi-weekly client meetings. |
| [Accessibility Guidelines](./docs/accessibility.md) | UI/UX accessibility guidelines for the app. |

---

## Group Members

- [Anelise](https://github.com/a-e-sumar) 
- [Emilia](https://github.com/emiliasams)
- [Emre](https://github.com/eozden-wq)
- [Karrison](https://github.com/SnakeCherry)
- [Malina](https://github.com/malinawyszynska)
- [Yuvraj](https://github.com/YGI11)

---

*Developed by Software Engineering Group 25-26-26 for COMP2281.*
