# AniQuest
Author: **Joshua Balbi**
Z#: **Z23637324**

## Table of Contents
1. Overview
2. Product Spec
3. Wireframes
4. Schema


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

### Features 

**Required (MVP) Features — Must Have**

These are the minimum features AniQuest needs to function.
- [ ] User can start the daily anime trivia quiz
- [ ] User can answer multiple-choice questions one at a time
- [ ] User can view their score and correct answers on a results screen
- [ ] User can track their daily streak after completing each quiz
- [ ] User receives a random anime character card as a daily reward
- [ ] User can view the list of all collected character cards
- [ ] App fetches trivia questions from an API or local JSON
- [ ] App saves streak and collected cards using local persistence

**Optional (“Nice to Have”) Features**

These improve the experience but aren’t required for MVP.
- [ ] User can tap a card to view full character details (rarity, anime, description)
- [ ] User can share their quiz results to social media (IG/TikTok style)
- [ ] User can choose quiz categories (One Piece, Shonen, Romance, etc.)
- [ ] User can compete on a leaderboard with friends
- [ ] User can play Hard Mode (timed questions)
- [ ] User can customize the app theme or UI color palette
- [ ] User can create an account to sync streak & collection across devices


### Screen Archetypes (App Screens)

List of core screens your app needs based on required features:

1. **Home Screen (Daily Quiz Hub)** 
    - Shows streak
    - Shows XP (optional)
    - “Start Quiz” button

2. **Quiz Question Screen**
    - Displays one question at a time
    - Multiple-choice options
    - Progress indicator (“3 of 10”)

3. **Results Screen**
    - Shows final score
    - Shows correct/incorrect answers
    - Button to claim reward card

4. **Reward Card Reveal Screen**
    - Animated reveal of character card
    - “Add to Collection” button

5. **Collection Screen**
    - Grid list of collected anime character cards

6. **Character Detail Screen (optional)**
    - Shows character info (name, anime, rarity, description)

7. **Settings Screen**
    - Notification toggle
    - Reset data (for testing)
    - App info



### Navigation Flow

Now define how users move between screens.

#### Tab Navigation (Bottom Tabs)

AniQuest uses three main tabs:

1. Home Tab → Daily quiz hub
2. Collection Tab → View collected anime cards
3. Settings Tab → Preferences + app info

#### Flow Navigation (Screen → Screen)

Below is the complete flow.

**Home Screen**
- → Quiz Screen (when user taps “Start Quiz”)

**Quiz Screen**
- → Results Screen (after the last question is answered)

**Results Screen**
- → Reward Card Reveal Screen (tap “Claim Reward”)
- → Back to Home Screen

**Reward Card Reveal Screen**
- → Collection Screen (when user saves the card)

**Collection Screen**
- → Character Detail Screen (optional, if user taps a card)

**Settings Screen**
- → Notification preferences
- → About/info




## Wireframes

<img src="wireframe.jpg" width=600>



## User Stories

- [x] User can tap "Start Trivia" to begin a quiz.
- [x] User can see one anime trivia question at a time with 4 answer choices.
- [x] User sees a 15-second timer for each question.
- [x] User’s score is updated based on correct answers.
- [x] User sees a results screen with final score after 10 questions.
- [ ] User can view the correct answers after the quiz.
- [ ] User can play a daily trivia mode.
- [ ] User can see a history or high score.

## Build Progress Demo
<p align="center">
  <img src="BuildProgressDemo.gif" width="400" />
</p>
<p align="center"><em>
Focuses on showing trivia functionality, timer, results page.
</em></p>

