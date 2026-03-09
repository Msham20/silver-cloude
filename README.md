# SkillMatch AI

A full-stack AI-powered job matching platform that connects job seekers with relevant opportunities by analyzing their resumes using OpenAI and computing smart match scores.

---

## 🏗️ Project Structure

```
hackathon/
├── backend/         # Node.js + Express + MongoDB
│   ├── models/      # User, Profile, Job, Application
│   ├── routes/      # auth, seeker, recruiter
│   ├── middlewares/ # JWT auth, file upload
│   ├── services/    # AI parsing + matching engine
│   ├── index.js     # Server entry
│   └── seed.js      # Demo data seeder
└── frontend/        # Vite + React + Tailwind CSS
    └── src/
        ├── context/ # AuthContext, ThemeContext
        ├── pages/   # All 9 pages
        ├── components/ # Navbar
        └── services/   # API layer
```

---

## 🚀 Getting Started

### Prerequisites
- Node.js v18+
- MongoDB (local or Atlas)
- (Optional) OpenAI API key

### 1. Setup Backend

```bash
cd backend
npm install
```

Edit `backend/.env`:
```env
PORT=5000
MONGODB_URI=mongodb://localhost:27017/skillmatch
JWT_SECRET=supersecretjwtkey_skillmatch
OPENAI_API_KEY=your_openai_api_key_here   # optional
```

Start the backend:
```bash
npm run dev
```

### 2. Seed Demo Data (optional)

```bash
node seed.js
```

This creates:
- **Seeker:** `seeker@demo.com` / `password123`
- **Recruiter:** `recruiter@demo.com` / `password123`
- 5 sample jobs from LinkedIn, Naukri, Internshala, Indeed

### 3. Setup Frontend

```bash
cd frontend
npm install
npm run dev
```

Open [http://localhost:5173](http://localhost:5173)

---

## 🎯 Feature Overview

### Job Seeker
| Feature | Page |
|---|---|
| Register / Login | `/auth` |
| Upload Resume (AI Parsed) | `/resume-upload` |
| AI Job Recommendations | `/jobs` |
| Match Score Visualization | `/jobs` |
| Apply for Jobs | `/jobs` |
| Personal Dashboard | `/dashboard` |

### Recruiter (HR)
| Feature | Page |
|---|---|
| Register / Login | `/auth` |
| Recruiter Dashboard | `/recruiter` |
| Post Job Opening | `/post-job` |
| View AI-Ranked Candidates | `/candidates/:jobId` |
| Shortlist / Reject Candidates | `/candidates/:jobId` |

---

## 🤖 AI Features

- **Resume Parser**: Sends resume text to OpenAI GPT-3.5 to extract structured data (skills, experience, certifications, summary)
- **Match Algorithm**: Calculates overlap % between seeker skills and job required skills
- **Candidate Ranking**: Sorts applicants and recommended candidates by match score descending
- **Fallback Mode**: If no OpenAI API key is set, smart mock data is used — fully functional for demos

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Frontend | React 18, Vite, Tailwind CSS, React Router |
| Backend | Node.js, Express |
| Database | MongoDB, Mongoose |
| Auth | JWT (JSON Web Tokens) |
| AI | OpenAI GPT-3.5-turbo |
| Icons | Lucide React |
