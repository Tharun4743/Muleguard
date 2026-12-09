# Muleguard — Express 5 + MongoDB + React Graph Fraud Detection

[![Express](https://img.shields.io/badge/Backend-Express_5_%2B_Socket.IO-000000?style=flat-square&logo=express&logoColor=white)](https://expressjs.com/)
[![MongoDB](https://img.shields.io/badge/Database-MongoDB_Mongoose-47A248?style=flat-square&logo=mongodb&logoColor=white)](https://www.mongodb.com/)
[![React](https://img.shields.io/badge/Frontend-React_19_%2B_Vite-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)

A full-stack fraud and mule-account network visualizer built with **Node.js / Express 5** (`server.js`), **MongoDB (Mongoose)**, **Socket.IO**, and a **React 19 + Vite + `react-force-graph`** frontend (`client/`).

---

## ⚙️ Technical Approach & System Architecture

```mermaid
graph TD
    Client["React 19 + Vite + react-force-graph (client/)"] --> Server["Express 5 + Socket.IO (server.js)"]
    Server --> Mongo[("MongoDB (Mongoose)")]
```

---

## 🔒 License

Governed by [LICENSE.md](LICENSE.md). • [Technical Report](REPORT.pdf)
