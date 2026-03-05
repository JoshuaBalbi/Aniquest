# AniQuest
# AniQuest
Author: **Joshua Balbi**
Z#: **Z23637324**

# YouTube Video Link
Click the following link to view full video: https://www.youtube.com/watch?v=hnnLEnL48Og

## Table of Contents
1. Overview
   a. Description
   b. App Evalutation
2. Product Spec
   a. Features
   b. Screen Archetypes
   c. Navigation Flow
3. Wireframes
4. Schema
5. User Stories
6. Build Progress Demo
7. Final Demos


## Overview

### Description
AniQuest is a mobile-first, anime-themed trivia app that delivers a new anime quiz every day. Users answer questions about anime characters, arcs, openings/endings, quotes, and battles. They earn XP, build streaks, and unlock anime character cards as rewards.

AniQuest is designed to be fun, fast, and habit-forming — perfect for anime fans who want a daily challenge and a collectible experience.


### App Evaluation

---
#### Mobile: 4.5 / 5
- Uses daily notifications for quiz reminders
- Animations, haptics, and real-time scoring
- Potential for camera unlock challenges (future)
- Clearly a mobile-first game experience

#### Story: 5 / 5
- SUPER compelling to anime fans
- Clear purpose: “Test your anime knowledge every day”
- Easy to explain, easy to show off
- Fun reward loop (XP + character cards)

#### Market: 5 / 5
- Anime is one of the fastest-growing global fandoms
- Trivia is extremely popular (TikTok, IG Reels, Discord communities)
- Big appeal to students & young adults

#### Habit: 5 / 5
- Daily quiz
- Streaks
- XP leveling
- Reward cards
- All of these form a strong habit loop

#### Scope: 4 / 5
- Daily quiz
- Score + streak
- Character card reward
- Simple UI
- API integration
- Stretch: leaderboards, friend challenges, categories.

## Product Spec

### 🌟 Features (Completed Functionality)

This section lists ONLY the features that AniQuest currently supports — everything here is **implemented** and working.  
Features not yet built are moved to the **Future Implementations** section.

---

#### ✅ Core Gameplay Features

- [X] **Start Trivia From Home Screen**  
  User can tap "Start Trivia" to begin a full trivia session.

- [X] **Multiple-Choice Questions**  
  Each question displays 4 answers. User can select exactly one.

- [X] **Sequential Question Flow**  
  Questions appear one at a time and the quiz progresses smoothly.

- [X] **20-Second Timer Per Question**  
  A functional countdown timer resets each question.

- [X] **Auto-Advance Logic**  
  Quiz moves forward automatically when:
  - User selects an answer  
  - Timer reaches 0  

- [X] **Real-Time Score Tracking**  
  Score increases immediately when a correct answer is selected.

- [X] **Final Results Screen**  
  Displays:
  - Total score  
  - Number of correct answers  

- [X] **View Correct Answers After Quiz**  
  User can see which answers were correct along with their mistakes.

---

#### 🧠 Data & Logic Features

- [X] **Trivia API Integration**  
  Trivia questions are fetched from a real API instead of local JSON.  
  Ensures:
  - New sets of questions  
  - Dynamically loaded data  

- [X] **Anime Character Info API Integration**  
  A SECOND API is successfully used to load:
  - Character names  
  - Images  
  - Additional card details  
  This supports the collection card system you are building.

- [X] **Local State Management (SwiftUI)**  
  Quiz state is tracked using:
  - @State  
  - @StateObject  
  - @Published  
  Provides reactive UI updates.

- [X] **Question Model Implemented**  
  Model includes:
  - question text  
  - answer options  
  - correct answer  
  - optional metadata  

- [X] **Answer Storage Logic**  
  Tracks user-selected answers for final review.

- [X] **Timer Logic Implemented**  
  Uses Combine/SwiftUI timer to update countdown.

---

#### 🖼️ UI Features

- [X] **Home Screen UI**
  Includes:
  - App title  
  - Start button  
  - Clean user interface  

- [X] **Quiz Screen UI**
  Includes:
  - Question text  
  - Four selectable answers  
  - Visual countdown  
  - Progress indicator (“3 of 10”)  

- [X] **Results Screen UI**
  Includes:
  - Total score  
  - Correct answers count  
  - Ability to view correct responses  

- [X] **Smooth Navigation Using NavigationStack**
  User can transition between:
  - Home → Quiz  
  - Quiz → Results  
  - Results → Review answers  

- [X] **Organized SwiftUI Layout Structure**
  Built using:
  - VStack / HStack  
  - Spacers  
  - Buttons with consistent styling  

---

#### 🔐 Authentication & Backend

- [X] **Firebase Auth Integration**  
  Fully implemented user authentication system:
  - User can create an account  
  - User can log in with email/password  
  - Firebase persists user session  
  - Used to personalize experience and secure user data  

---

#### 🗂️ Architecture Features

- [X] **Clean Multi-View Architecture**
  Application is organized into dedicated screens:
  - HomeView  
  - TriviaView  
  - ResultsView  
  - (Optional) AnswerReviewView  

- [X] **Reusable Components**
  Buttons, question cards, and text components are used consistently.

- [X] **Separation of Logic & UI**
  Quiz logic handled in view model.  
  UI stays clean and declarative.

---

#### 🎞️ Build State (What the App Currently Does)

- [X] Allows user to start a trivia game  
- [X] Shows questions fetched from a real API  
- [X] Tracks answers and score  
- [X] Shows results  
- [X] Allows user to review correct answers  
- [X] Integrates Firebase Auth to identify each user  
- [X] Uses another API to load anime character data for your collection system  

---

#### 🚧 Future Implementations (Not Yet Built)

These features are NOT implemented yet — they belong here:

##### Gameplay & Progression
- [ ] XP leveling  
- [ ] Daily streak system  
- [ ] Streak badges  
- [ ] Hard mode  
- [ ] Expanded categories  

##### Collection System
- [X] Full character card collection grid  
- [ ] Animated card reveal  
- [X] Rarity system  
- [X] Card detail screen  

##### Social & Backend
- [ ] Leaderboards  
- [ ] Friends system  
- [ ] Cloud sync of scores/cards (Firestore)  

##### UI/Effects
- [ ] Haptic feedback  
- [ ] Themed UI skins  
- [ ] Enhanced animations  

---


### Screen Archetypes (App Screens)

List of core screens your app needs based on required features:

1. **Home Screen (Daily Quiz Hub)** 
    - Profile Picture and name
    - “Collections” button
    - “Start Quiz” button
    - “Gear Icon” button

2. **Quiz Question Screen**
    - Displays one question at a time
    - Multiple-choice options
    - Progress indicator (“3 of 10”)
    - Timer 20 seconds

3. **Results Screen**
    - Shows final score
    - “Claim Reward” button
    - “Show Correct Answer” button

4. **Reward Card Reveal Screen**
    - Animated reveal of character card
    - “Claim Reward” button

5. **Correct answer Screen**
    - Shows all ten questions and respective correct answers
    - “Return to results” button

6. **Collection Screen**
    - look up and sort secton
    - Grid list of collected anime character cards

7. **Character Detail Screen (optional)**
    - Shows character info (name, anime, rarity, description)

8. **Settings Screen**
    - Logout button
    - Change Username
    - Music and Sound Setting
    - App info



#### Flow Navigation (Screen → Screen)

Below is the complete flow.

---

##### **1. Home Screen**
**User Actions:**
- Tap **Start Trivia**
- Tap **Gear Icon**
- Tap **View Collections**

**Leads To:**
- ➡️ **Quiz Screen**
- ➡️ **Settings Screen**
- ➡️ **Collection Screen**
---

##### **2. Quiz Screen**
**User Actions:**
- Select an answer  
- OR timer reaches 0  
- OR last question is reached  

**Leads To:**
- ➡️ **Next Quiz Question** (internal navigation)  
- ➡️ **Results Screen** (after final question)
- ➡️ **Home Screen** (If quiz was already taken)

---

##### **3. Results Screen**
**User Actions:**
- Tap **View Correct Answers**  
- Tap **Claim Reward Answers**

**Leads To:**
- ➡️ **Correct Answers Review Screen**  
- ➡️ **Reward Screen**

---

##### **4. Correct Answers Review Screen**
**User Actions:**
- View which questions were correct or incorrect  
- Tap **Done**  

**Leads To:**
- ➡️ **Result Screen**

---

##### **5.Reward Screen**
**User Actions:**
- Claim Reward
- Tap **Return To Results**  

**Leads To:**
- ➡️ **Result Screen**

---

##### **6. Collection Screen**
**User Actions:**
- Tap **Back**
- Tap A character Icon

**Leads To:**
- ➡️ **Home Screen**
- ➡️ **Character Detail Screen**

---

##### **7. Character Detail Screen**
**User Actions:**
- View Character Detail
- Set character as profile icon if desired  
- Tap **Back**  

**Leads To:**
- ➡️ **Collection Screen**

---

##### **8. Setting Screen**
**User Actions:**
- Edit settings
- Tap **Back**  

**Leads To:**
- ➡️ **Home Screen**

---

#### 🧭 Full Navigation Summary (Implemented)

##### **Home Screen**  
- Quiz Screen
- Collection Screen
- Settings Screen
##### **Quiz Screen**
- Result Screen or Home Screen
##### **Results Screen**
- Reward Screen or Collection Screen
- Correct Answers Screen
##### **Reward Screen**
- Result Screen
##### **Correct Answers Screen**  
- Result Screen 
##### **Collection Screen**
- Character Detail Screen
- Home Screen
##### **Character Detail Screen**
- Collection Screen 
##### **Setting Screen**
- Home Screen

---

## Wireframes

<img src="wireframe.jpg" width=600>


## Schema

### UserData
| Property | Type | Description |
|----------|------|-------------|
| email | String | Email |
| username | String | Username |
| cards | [CharacterCard] | Collection |
| Scores | [[Date , Int]] | Used to track Score |
| ProfileCharID | Int | used to locate Char |
| ProfileImage | Url | Pulls Image from URL |
| ProfileName | String | Character name |
| ProfileRraity | Rarity | Character rarity |
| Created | Date | Date Created |

---

### CharacterCard
| Property | Type | Description |
|----------|------|-------------|
| id | Int | Unique card ID |
| name | String | Character name |
| anime | String | Series origin |
| rarity | String | Common → Legendary |
| imageURL | String | Card artwork |

---


### CharacterCardDetail
| Property | Type | Description |
|----------|------|-------------|
| age | Int | Character age |
| name | String | Character name |
| anime | String | Series origin |
| BirthDate | Int | Char Birthdate |
| BirthMonth | String | Char Birthmonth |
| Description | String | Description |
| rarity | String | Common → Legendary |
| imageURL | String | Card artwork |
| ID | Int | Unique card ID |



---

### triviaQuestions --> Questiondate
| Property | Type | Description |
|----------|------|-------------|
| Question | String | Question |
| correct | String | Correct Answer |
| choices | [string] | Answer Choices |
| Date | Date | Used for tracking |

---

## User Stories

Below are the user stories written from the user’s point of view, describing how a user interacts with AniQuest and navigates through the current version of the app.  
These reflect ONLY the features actually implemented so far.

### **Account & Login**
- [X] *As a user, I want to create an account using my email and password so that I can securely access my quiz progress.*
- [X] *As a user, I want to log into my account so that the app recognizes me each time I return.*

---

### **Home Screen**
- [X] *As a user, I want to see a clear “Start Trivia” button so that I can begin a new quiz immediately.*
- [X] *As a user, I want the home screen to be simple and clean so I can quickly begin playing.*

---

### **Trivia Gameplay**
- [X] *As a user, I want each trivia question to show four answer choices so that I can choose my response easily.*
- [X] *As a user, I want to answer one question at a time so that I can focus without feeling rushed.*
- [X] *As a user, I want a countdown timer so that I know how much time I have left to answer.*
- [X] *As a user, I want the next question to appear immediately after I answer so that the quiz feels smooth and fast.*
- [X] *As a user, I want the quiz to automatically move forward when time runs out so I’m not stuck.*

---

### **Scoring & Results**
- [X] *As a user, I want to see my final score after the quiz ends so that I know how well I performed.*
- [X] *As a user, I want to see how many questions I got right so that I can evaluate my knowledge.*
- [X] *As a user, I want to review the correct answers at the end so that I can learn from my mistakes.*

---

### Collection System
- [X] *As a user, I want to earn a character card at the end of each quiz so that I have something collectible.*
- [X] *As a user, I want to see all my collected character cards in a grid so I can track my progress.*
- [X] *As a user, I want to tap a card to view its details so that I can appreciate character info and artwork.*
- [X] *As a user, I want cards to have rarity levels so that collecting feels exciting.*
- [X] *As a user, I want to set card images from my collection as my current profile picture.*

---

## Build Progress Demo
<p align="center">
  <img src="BuildProgress.gif" width="400" />
</p>
<p align="center"><em>
Focuses on showing trivia functionality, timer, results page.
</em></p>


## Final Demo

### Authentication
<p align="center">
  <img src="FinalDemo1.gif" width="400" />
</p>
<p align="center"><em>
Displays Log in, Sign up, and Log out features.
</em></p>

### Trivia
<p align="center">
  <img src="FinalDemo2.gif" width="400" />
</p>
<p align="center"><em>
Displays Trivia Question flow, reward system, result view and answer views.
</em></p>

### Collections
<p align="center">
  <img src="FinalDemo3.gif" width="400" />
</p>
<p align="center"><em>
Focuses on showing Collection, collection details, sorting, and setting user profile.
</em></p>

### Settings & Postgame
<p align="center">
  <img src="FinalDemo4.gif" width="400" />
</p>
<p align="center"><em>
Displays username change feature, as well as trivia completed page
</em></p>


## License

    Copyright 2025 Joshua Balbi
    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
