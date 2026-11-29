# AI Task Manager 

A program to organize tasks, prioritize workloads, and recommends productivity improvement. 

## Project Overview 
AI Task Manager is a desktop application that helps its user base to organize their workload, prioritize certain tasks, create schedules to ensure deliverables meet their due date, and make productivity recommendations based on the user's history sourced from a locally running language model. It is intended for students, or those working with a deadline. 

**Scope:** Single-user Windows desktop application. No user accounts or cloud sync. All data and AI processing stay on the user's computer.

## Features 
- Task Management 
    - Create Tasks 
    - Edit Tasks 
    - Delete tasks 
    - Mark tasks complete 
    - Overdue highlighting 
- Prioritization 
    - Priority queue score
    - Color-coded badges 
    - Auto-sorted task list 
- Smart Recommendations 
    - Next focus recommendation 
    - Overdue alert
    - Heavy day ahead alrt 
    - Task breakdown 
    - Quick tasks to knock out reccommendation 
    - Workload summary 
- AI insights 
    - Personalized AI advice 
    - Multi-thread, app is usable while AI is thinking 
    - Automatic fallback, if AI is available, the app still works 
- Reliability 
    - Saved after every change 
    - Tasks are saved to local device 
    - Input validation
- Distributuion 
    - Standalone Windows app
    - Hosted on GitHub Releases 

- Development Features 
    - Built in unit tests 
    - One-command build 
    - Modular Code 

## Installation Instructions 

This guide covers two ways to install AI Task Manager:

- **[For Users](#for-users-windows):** download and run the app (no Python required)
- **[For Developers](#for-developers-run-from-source):** run from source, run tests, and build

---

### For Users (Windows)

#### System Requirements

- Windows 10 or 11
- About 100 MB of free disk space for the app
- About 2 GB of additional space for the AI model (optional)

#### Step 1: Download and Run the App

1. Go to the [latest release](https://github.com/not-kassie/ai-task-manager/releases/latest).
2. Download **AITaskManager-windows.zip**.
3. Right-click the zip file and choose **Extract All**.
4. Open the extracted **AITaskManager** folder.
5. Double-click **AITaskManager.exe**.

> **"Windows protected your PC" warning**
> The app isn't code-signed, so Windows SmartScreen may show a warning on first launch.
> Click **More info → Run anyway**.

> **Important:** Keep `AITaskManager.exe` in the same folder as the `_internal` folder.
> The app will not start if they are separated.

#### Step 2: Enable AI Insights (Optional)

The app works fully without this step. Only the **AI Insights** button requires it.

1. Download and install **Ollama** from [ollama.com](https://ollama.com).
   No account is needed, so you can skip any sign-in prompt.
2. Open **Command Prompt** and run:

   ```
   ollama pull llama3.2:3b
   ```

   This downloads the AI model (about 2 GB, one time only).
3. Make sure Ollama is running (its icon appears in the system tray).
4. Open AI Task Manager and click **AI Insights**.

---

### For Developers (Run from Source)

#### Requirements

- [Python 3.10+](https://www.python.org/downloads/)
- [Git](https://git-scm.com/)
- [Ollama](https://ollama.com) (optional, for AI Insights)

#### Step 1: Clone the Repository

```
git clone https://github.com/not-kassie/ai-task-manager.git
cd ai-task-manager
```

#### Step 2: Create and Activate a Virtual Environment

**Windows:**

```
python -m venv venv
venv\Scripts\activate
```

**macOS / Linux:**

```
python3 -m venv venv
source venv/bin/activate
```

#### Step 3: Install Dependencies

```
pip install -r requirements.txt
```

#### Step 4: Run the App

```
python app.py
```

#### Step 5: Run the Tests

```
python -m pytest -v
```

#### Step 6: Build the Windows App (Optional, Windows Only)

```
build.bat
```

The finished build is saved to `dist\AITaskManager-windows.zip`.


## Usage Guide 

This guide explains how to use AI Task Manager once it's installed.

### The Main Window

| Area | What it does |
|---|---|
| **+ Add Task** (top right) | Opens the form to create a new task |
| **AI Insights** (top right) | Asks the local AI for personalized advice |
| **Task list** (left) | Shows all your tasks, sorted by priority |
| **Recommendations** (right) | Shows tips that update automatically as your tasks change |


### Managing Tasks

#### Adding a Task

1. Click **+ Add Task**.
2. Fill in the form:

| Field | Required? | Description |
|---|---|---|
| **Title** | Yes | A short name for the task |
| **Description** | No | Notes or details  |
| **Due date** | Yes | Format: `YYYY-MM-DD` (for example, `2026-11-29`). Defaults to today. |
| **Importance** | Yes | 1 = low, 5 = high. Defaults to 3. |
| **Estimated hours** | Yes | How long you expect it to take. Decimals are allowed |

3. Click **Save**.

If something is wrong, such as a blank title or a badly formatted date, a red message
explains the problem and the task isn't saved until it's fixed.

#### Editing a Task

1. Click **Edit** on the task.
2. Change any fields. The form opens with the current values filled in.
3. Click **Save**.

#### Completing a Task

Check the **checkbox** on the left side of the task. Completed tasks:
- Are crossed out and grayed
- Move to the bottom of the list
- Show a gray **Done** badge
- No longer count toward recommendations

Uncheck the box to mark a task as not done again.

#### Deleting a Task

1. Click **Delete** on the task.
2. Confirm in the pop-up.

Deleted tasks cannot be recovered.

### Understanding Priority

Every open task gets a **priority score from 0 to 100**, shown on its badge.
The task list is always sorted with the highest score at the top.

| Badge | Score | Meaning |
|---|---|---|
| 🟥 **High** | 70–100 | Do these first |
| 🟨 **Medium** | 40–69 | Plan time for these soon |
| 🟩 **Low** | 0–39 | Not urgent yet |
| ⬜ **Done** | — | Completed |

#### How the Score Is Calculated

```
priority = 100 × [(urgency × 0.5) + (importance × 0.35) + (quick win × 0.15)]
```

- **Urgency (50%):** maximum if the task is due today or overdue, decreasing to zero
  for tasks due 14 or more days away
- **Importance (35%):** your 1–5 rating
- **Quick win (15%):** a bonus for tasks estimated at 1 hour or less

Overdue tasks also show a red **OVERDUE** label.

---

### Recommendations

The **Recommendations** sidebar updates automatically every time you add, edit,
complete, or delete a task.

| Card | When it appears |
|---|---|
| **Focus next** | Always (when you have open tasks); your highest-priority task |
| **Overdue** | One or more tasks are past their due date |
| **Heavy day ahead** | More than 6 hours of work are due on a single day in the next week |
| **Break it down** | A task is estimated at 4 or more hours |
| **Quick wins** | Tasks that take an hour or less (besides your focus task) |
| **Workload** | Always; your total open tasks and estimated hours |
| **Get started** | You have no tasks yet |
| **All caught up** | Every task is complete |


### AI Insights

AI Insights sends your open tasks to an AI model running **on your own computer**
and shows personalized advice, such as what to tackle first, what to reschedule,
and how to spread the work across the coming days.

1. Make sure Ollama is installed and running 
2. Click **AI Insights**.
3. Wait while the progress bar runs. It usually takes a few seconds, but can take up to a minute.
   You can keep using the main window while it works.
4. Read the advice, then click **Close**.

#### If AI Insights Is Unavailable

If Ollama isn't running or the model isn't installed, the window shows what went
wrong and how to fix it, followed by the built-in recommendations, so you always
get useful advice.


#### Privacy

Your tasks are only sent to Ollama on your own computer. Nothing goes to the internet,
and there are no API keys or costs.

## Screenshots 
![homescreen for app](docs/screenshots/homescreen.png)

![Add task](docs/screenshots/addscreen.png)

![Delete screen](docs/screenshots/deletescreen.png)

![Edit screen](docs/screenshots/editscreen.png)

![ai insights page](docs/screenshots/aiinsights.png)

## Technologies Used 
- Custom Tkinter for Frontend UI
- Python for backend 
- JSON file serves as a pseudo database 
- Storage.py handles data access 
- AI/ML: ollama 
- API: I use Ollama’s REST API
- Threading 
- Pytest for testing 
- Pyinstaller with build.bat to build and then zip desktop app. 
- Github for hosting and version control

## Future Enhancements 
In the future, I would like to change the AI to make it more aesthetic in a way that I would enjoy. As it stands, this is really plain, but the two-weeks didn't give me enough time, mixed with other work being due, to really go as out as I would like. 

I would also probably consider working with a different AI or further researching Ollama to see if there's a better way I could implement it to make it more of a learning partner. I suppose more conversational rather than it telling the user things. 

## Author 
Kassandra Flores 