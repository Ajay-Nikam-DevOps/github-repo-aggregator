# 🚀 GitHub Repo Aggregator

A reusable automation script to merge **all public repositories**
from any GitHub user into a single target repository as folders.

---

## ✅ Features

- Works for ANY source GitHub username
- Works for ANY target SSH repository
- No hardcoded usernames
- Removes nested `.git` directories
- Avoids unrelated history errors
- Works even if target repo already has README
- Automatically removes files larger than 100MB
- Safe force push to main branch
- Fully CLI compatible (EC2 / Ubuntu)

---

## 📦 Requirements

- Git
- GitHub CLI (`gh`)
- SSH configured with GitHub

---

## ⚙️ Installation

Clone this repository:

```bash
git clone git@github.com:Ajay-Nikam-DevOps/github-repo-aggregator.git
cd github-repo-aggregator
chmod +x merge-repos.sh
```

---

## 🚀 Usage

```bash
./merge-repos.sh <SOURCE_USERNAME> <TARGET_SSH_URL>
```

### Example 1

```bash
./merge-repos.sh ajay200123 git@github.com:Ajay-Nikam-DevOps/practice.git
```

### Example 2

```bash
./merge-repos.sh Alpesh-Rajendra git@github.com:Ajay-Nikam-DevOps/practice-ap.git
```

---

## 📂 Final Structure Example

```
target-repo/
 ├── repo1/
 ├── repo2/
 ├── repo3/
 └── README.md
```

---

## 🧠 How It Works

Instead of merging Git histories (which causes errors), the script:

1. Clones target repository
2. Fetches all public repositories from source user
3. Copies only file contents
4. Removes `.git` metadata
5. Creates a single clean commit
6. Force pushes to main branch

---

## ⚠️ Warning

Force push will overwrite the target branch history.

Use carefully.

---

## 👨‍💻 Author

Ajay Nikam
