<div align="center">

# 💳 MuleGuard

**Financial crime & money mule account intelligence platform with graph analytics and behavioral heuristics for anti-fraud detection.**

[![Express 5](https://img.shields.io/badge/Backend-Express_5_%2B_Socket.IO-000000?style=flat-square&logo=express&logoColor=white)](https://expressjs.com/)
[![MongoDB](https://img.shields.io/badge/Database-MongoDB_Mongoose-47A248?style=flat-square&logo=mongodb&logoColor=white)](https://www.mongodb.com/)
[![React 19](https://img.shields.io/badge/Frontend-React_19_%2B_Vite-61DAFB?style=flat-square&logo=react&logoColor=black)](https://react.dev/)
[![Graph Analytics](https://img.shields.io/badge/Visualization-Force_Graph_2D-3B82F6?style=flat-square)](https://github.com/vasturiano/react-force-graph)
[![License](https://img.shields.io/badge/License-Proprietary-DC2626?style=flat-square)](LICENSE.md)

[Technical Report (PDF)](REPORT.pdf) • [IEEE Report](MuleGuard_IEEE_Report.md) • [Code Analysis](MuleGuard_Code_Analysis.md)

</div>

---

## 🖼️ Visual Preview & System Architecture

> **Architecture Note:** MuleGuard streams real-time transactions through a multi-rule fraud detection engine and Socket.IO event bus into a React 19 surveillance dashboard and interactive 2D force-directed identity graph.

```mermaid
flowchart LR
    Sim["Live Transaction & Attack Simulator"] --> Engine["Behavioral Fraud Engine (server.js)"]
    Engine -->|"12 Heuristics + Optional OpenRouter AI"| Risk["Risk Scoring & Alerting (>70% Flag Threshold)"]
    Risk -->|"Socket.IO Events"| UI["React 19 + Vite Surveillance UI (client/)"]
    UI --> Graph["Identity Graph (react-force-graph-2d)"]
    UI --> Triage["Analyst Investigation Modal & Analytics"]
    Engine <--> DB[("MongoDB via Mongoose\n(with In-Memory Fallback)")]
```

---

## ✨ Key Features

- **12-Rule Behavioral Fraud Engine:** Scores live transfers across high-velocity activity (`< 1 min`), circular flows (`A ↔ B`), shared device/IP linkage, fan-out & fan-in mule clustering, threshold structuring (`₹1L` / `₹2L`), smurfing, unusual IST hours (`12–3 AM`), rapid cross-jurisdiction hops, bank/KYC verification, and IP geolocation checks.
- **Interactive 2D Identity & Transaction Graph:** Visualizes account-to-account money flows in real time using `react-force-graph-2d`, highlighting flagged nodes, directional transfers, and live cluster statistics.
- **Real-Time Socket.IO Surveillance & Attack Simulator:** Streams incoming transactions, high-risk alerts, and aggregate network metrics over WebSockets while simulating legitimate banking/UPI traffic alongside mule ring and fraud scenarios.
- **Analyst Investigation & Triage Workflow:** Inspects transaction telemetry, device fingerprints, and flag reasons inside an investigation modal (`InvestigateModal`) with analyst notes and `Block`, `Investigate`, and `Clear` actions (`PATCH /transaction/:id/:action`).
- **Advanced Analytics & CSV Fraud Reporting:** Provides time-series, channel (`UPI`, `APP`, `WEB`, `WALLET`, `ATM`), geographic, hourly, and risk-distribution analytics via `/analytics`, plus structured JSON and CSV fraud exports via `/report/fraud`.
- **Optional OpenRouter AI Scoring & Resilient Persistence:** Augments heuristic rules with optional OpenRouter LLM pattern analysis (`getEnhancedAIScore`) and stores accounts, devices, transactions, alerts, and users in MongoDB with an automatic in-memory fallback.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Frontend UI** | React 19, Vite 7, Framer Motion, Lucide React |
| **Graph & Real-Time** | `react-force-graph-2d`, `react-force-graph`, Socket.IO Client 4, Axios |
| **Backend API** | Node.js, Express 5, Socket.IO 4, CORS, dotenv |
| **Database & Storage** | MongoDB (Mongoose 9) with automatic in-memory fallback store |
| **AI & Risk Intelligence** | 12-Rule Behavioral Engine + Optional OpenRouter API (`google/gemini-2.0-flash-lite-preview-02-05:free`) |
| **Technical Docs** | [REPORT.pdf](REPORT.pdf), [MuleGuard_IEEE_Report.md](MuleGuard_IEEE_Report.md), [MuleGuard_Code_Analysis.md](MuleGuard_Code_Analysis.md) |

---

## 👨‍💻 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 🔒 License

Copyright &copy; 2024–2026 **Tharunkumar K**. All Rights Reserved. Governed by the proprietary terms in [LICENSE.md](LICENSE.md).

<!--
SEO & Recruiter Metadata:
Project: MuleGuard — Financial Crime & Money Mule Account Intelligence Platform
Author: Tharunkumar K | B.Tech IT, V.S.B. Engineering College (VSBEC), Karur
Stack: Node.js, Express 5, Socket.IO, MongoDB, Mongoose, React 19, Vite 7, react-force-graph-2d, Framer Motion, OpenRouter AI
Domain: Anti-Money Laundering (AML), Fraud Detection, Money Mule Graph Analytics, Behavioral Heuristics, FinTech Security, Real-Time Transaction Monitoring
-->