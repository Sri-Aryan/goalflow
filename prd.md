## Overview

Build a polished cross-platform mobile application that helps users define personal goals, organize them into smaller actions, personalize how they want to work toward those goals, and understand their progress over time.

The application should feel like a modern consumer mobile product rather than a traditional project-management or task-management application.

The primary focus of this task is not simply creating CRUD functionality. The application should demonstrate strong thinking around:

- Personalization
- Goal setting
- Action planning
- Progress tracking
- Consistency
- User experience
- Data organization
- Meaningful feedback
- Scalable application architecture

The final application should have a clean, intuitive, modern UI/UX and a properly structured backend.


## 2. Core Product Objective

A user should be able to come into the application and answer a simple question:

“What do I want to achieve, and how am I going to work toward it?”

The application should then allow the user to:

1. Create a goal
2. Define why the goal matters
3. Set a timeframe
4. Define how they want to approach it
5. Break the goal into smaller milestones
6. Create actionable steps
7. Define their preferred routine
8. Track completed actions
9. Understand whether they are on track
10. Review their progress over time

The experience should remain simple even though the underlying data model may be more sophisticated.

## 3. User Onboarding

Create a short and polished onboarding flow.

The onboarding should collect enough information to personalize the experience without making the user complete a long questionnaire.

## Required onboarding information

The user should be able to provide:

- Name
- Optional profile image
- Main objective
- One or more personal goals
- Goal timeframe
- Preferred schedule
- Preferred days
- Preferred working frequency
- Optional personal constraints
- Preferred progress style

For example:

A user might create:

Goal: Improve physical fitness

Target: Exercise 4 times per week

Preferred time: Evening

Duration: 45 minutes

Preferred days: Monday, Wednesday, Friday, Sunday

The exact example is not important. The system should support different categories of goals.

## 4. Goal Management

Users must be able to create, edit, pause, resume and complete goals.

Each goal should contain at minimum:

- Goal title
- Description
- Category
- Priority
- Start date
- Target date
- Frequency
- Preferred days
- Preferred time
- Status
- Progress
- Milestones
- Actions

## Goal Categories

The application should support general categories such as:

- Health
- Learning
- Career
- Personal
- Finance
- Relationships
- Productivity
- Custom

Users should also be able to create a custom category.

## 5. Goal Breakdown

A goal should not simply exist as one large task.

Users should be able to divide a goal into:

Goal → Milestones → Actions

Example:

## Goal

Learn a new language

## Milestone 1

Build basic vocabulary

## Actions

- Learn 20 words
- Complete one lesson
- Practice for 20 minutes

## Milestone 2

Improve conversation

## Actions

- Practice speaking
- Complete conversation exercise
- Review previous vocabulary

The hierarchy should be represented clearly in the UI.

## 6. Action / Task System

Users should be able to create actionable items associated with a goal or milestone.

Each action can contain:

- Title
- Description
- Goal
- Milestone
- Due date
- Preferred time
- Estimated duration
- Frequency
- Priority
- Status

## Action states

At minimum:

- Upcoming
- In progress
- Completed
- Missed
- Skipped

The system should preserve historical records rather than simply deleting completed actions.

## UI/UX Expectations

This is a mobile-first consumer application.

The UI should feel:

- Modern
- Clean
- Premium
- Simple
- Calm
- Intuitive
- Fast

Avoid making the application look like:

- Jira
- Trello
- ClickUp
- Enterprise project management software

The experience should feel personal rather than corporate.

## Important UX principle

The user should not need to understand the application’s internal architecture.

Complexity should remain behind the interface.

## Required Screens

At minimum, implement:

1. Splash screen
2. Onboarding
3. Login
4. Registration
5. Home dashboard
6. Goals list
7. Create goal
8. Goal details
9. Create milestone
10. Create action
11. Today’s actions
12. Calendar/schedule
13. Progress
14. Weekly reflection
15. Profile
16. Settings
17. Notification preferences

The application should demonstrate:

- Clean code
- Reusable components
- Proper state management
- API abstraction
- Error handling
- Form validation
- Secure authentication
- Database relationships
- Proper backend validation
- Meaningful API responses
- Environment configuration
- Logging
- Maintainable folder structure

Do not hardcode business logic throughout UI components.

## Primary User Journey

The final application should allow us to complete this journey without encountering broken or placeholder screens:

```
Open App
    ↓
Create Account
    ↓
Complete Onboarding
    ↓
Create Personal Goal
    ↓
Define Goal Preferences
    ↓
Create Milestones
    ↓
Create Actions
    ↓
View Personalized Dashboard
    ↓
Complete Actions
    ↓
View Progress
    ↓
Review Weekly Progress
    ↓
Adjust Goal / Routine
```

This is the minimum end-to-end experience expected.