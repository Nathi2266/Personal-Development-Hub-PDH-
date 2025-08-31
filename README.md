# PHD: Personal Development Hub (PDH)

This Flutter application is a **Personal Development Hub (PDH)** designed to be a single, centralized place to plan, track, and celebrate employee growth with intuitive progress visuals, timely alerts, and engaging gamification.

### Use Case
Personal development plans often suffer from being scattered across various documents and ad hoc notes, making it challenging for both employees and managers to gain a clear overview of **what’s due**, **what’s at risk**, and **what’s been achieved**. The PDH addresses this by providing a central hub where every employee can set goals, track progress with clear visuals, receive timely alerts for approaching deadlines, and stay motivated through lightweight gamification. All key activities—from creating goals and reviewing evidence to seeing progress charts and closing off completed objectives—happen seamlessly within the tool, eliminating the need for external files or formats.

### Business Objectives
The PDH is built as a self-contained web application with the following core objectives:
*   **Personal Development Plan Management**: Allow each employee to create and manage a Personal Development Plan (PDP) complete with goals, milestones, target dates, and associated evidence.
*   **Progress Visuals**: Provide clear and intuitive visualizations of progress, such as goal completion percentages, milestone burndown/burnup charts, and weekly streaks.
*   **Deadline-Aware Alerts**: Implement a robust alerting system that sends timely notifications (e.g., warnings when a course due in June typically takes more than four weeks and should be started in May).
*   **Evidence Capture & Manager Acknowledgements**: Enable users to capture and attach evidence (notes, links, files) directly within the hub, and facilitate manager acknowledgements for completed milestones and goals.
*   **Gamification**: Integrate gamified elements like badges, points, levels, streaks, and team challenges to maintain high employee motivation and engagement.
*   **Audit Timeline**: Maintain a comprehensive audit timeline of all updates, reviews, and completions for accountability and historical tracking.
*   **Dashboards**: Offer tailored dashboards for both employees and managers, providing insights at individual, team, and timeframe levels.

### Core Concept: Personal Development in One Place
The hub guides employees through a clear, visual journey from goal definition to completion:
*   **Plan**: Define goals and milestones, set target dates, and estimate typical effort/duration.
*   **Do**: Log learning and practice activities, attach evidence, and request feedback.
*   **Review**: Monitor progress visuals, receive alerts, and facilitate check-ins with managers.
*   **Celebrate**: Earn badges, complete levels, and share achievements on a lightweight leaderboard.

### System Design: Key Screens & Flows
*   **My Profile & PDP**:
    *   Create/edit personal goals (e.g., “Complete Cloud Architecture Course,” “Present a brownbag,” “Mentor a junior colleague”).
    *   Break down goals into milestones with target dates and expected effort.
    *   Mark dependencies between goals and milestones.
*   **Goal Workspace**:
    *   Update progress with quick actions (e.g., +1 session logged, “Module 2 complete”).
    *   Attach evidence (notes, links to learning content, slides, demo video).
    *   Request manager acknowledgement for major milestones.
*   **Progress Visuals**:
    *   Goal Completion % ring per goal.
    *   Milestone Burndown/Burnup charts.
    *   Timecode bar with color coding (Green/Amber/Red).
    *   Streaks (e.g., consecutive weeks with logged progress).
    *   Portfolio View: aggregate visuals across all goals.
*   **Alerts & Nudges**:
    *   Due soon alert: Warning when today’s date is within the typical effort window before the due date.
    *   Overdue alert: Triggered when the due date passes with an incomplete status, proposing a replan wizard.
    *   Inactivity alert: Nudges when no progress is logged for N days.
    *   Milestone slippage: Propagate warnings to dependent milestones/goals if an upstream milestone slips.
*   **Manager Review**:
    *   Team dashboard showing goal status per person, upcoming deadlines, and at-risk indicators.
    *   Check-in notes and acknowledgement buttons for completed milestones/goals.
    *   Option to add a stretch objective with a quick plan template.
*   **Gamification Layer**:
    *   Points for actions (e.g., logging progress, completing milestones, sharing learnings).
    *   Badges (e.g., “First Milestone,” “Course Finisher,” “Mentor Month”).
    *   Levels tied to cumulative points and completed goals.
    *   Leaderboards (optional) for friendly motivation.
    *   Celebration feed highlighting completions and badges.
*   **Repository & Audit**:
    *   Personal archive of completed goals with evidence and manager acknowledgements.
    *   Timeline view of all actions (who updated what, when).
    *   Search by goal, tag, timeframe.
*   **Settings & Privacy**:
    *   Goal visibility controls (private, manager only, team share).
    *   Notification preferences (frequency, channels inside the tool).
    *   Consent prompts for appearing on leaderboards/celebration feed.

### Deadline Aware Alerts (Illustrative Rules)
*   **Due Soon (Amber)**: Shows when today’s date is within the typical effort window before the due date.
*   **Overdue (Red)**: Triggers when the due date passes with incomplete status; proposes a replan wizard.
*   **Inactivity**: If no progress for N days while in an active period, nudges with “next logical step” suggestions.
*   **Milestone Risk**: If an upstream milestone slips, automatically propagate warnings to dependent milestones/goals.

### Wildcard Challenge: Team Challenges & “Growth Seasons”
The app includes a season-based challenge (e.g., “Q2 Learning Sprint”) where employees can opt in, choose a themed goal, and earn extra badges for completing milestones within the season window. It features a team progress bar and a celebratory “Season Wrap Up” page.

### Use of an AI component to further improve your solution.

### Deliverables
A working, interactive hub that demonstrates an end-to-end flow, including:
*   Creating a personal development plan with multiple goals and milestones.
*   Logging progress and attaching evidence inside the tool.
*   Viewing progress visuals (completion %, burndown/burnup, time to due, streaks).
*   Receiving alerts for due soon items (e.g., the “June course” scenario) and taking corrective actions.
*   Earning badges/points and seeing a leaderboard/celebration view.
*   Manager acknowledgement of a milestone and a final goal completion.
*   Dashboards for both employee and manager views, showing statuses and at-risk items.

### Project Structure Highlights:
- `build/native_assets`
- `build/native_assets/android`

### Screenshots:
- `Screenshot 2025-08-29 131810.png`
- `Screenshot 2025-08-29 132923.png`
- `Screenshot 2025-08-31 100154.png`
- `Screenshot 2025-08-31 100213.png`
- `Screenshot 2025-08-31 100225.png`