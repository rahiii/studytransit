# Study Transit

## Team Members
- Zaryaab Khan (zfk2107)
- Rahi Mitra (rm381)
- Noel Negron (nmn2127)
- Erick Berlanga (eb3515)

## Links for Submission


- Heroku deployment: [(Heroku)](https://tranquil-springs-29537-42430299ccf0.herokuapp.com/)
- GitHub repository: [(Github)](https://github.com/rahiii/studytransit/)

## Overview
Study Transit is a Rails web application that helps students find available study spaces at libraries. The application allows users to view libraries and their study spaces, see real-time capacity information, and contribute to crowdsourced ratings of how full each space is.

Navigate the application:
  - **Home**: View all libraries and their study spaces (accessible via footer home icon)
  - **Lock In**: Access focus timer and space rating survey (accessible via footer lock icon)
  - **Library Details**: Click on any library to view its spaces with capacity indicators
  - **Back Navigation**: Use the back arrow on library detail pages to return to library list



### Core Functionality

**Libraries and Spaces**
- Each Library (e.g., Butler Library) has multiple Spaces (e.g., Main Room, Room 209)
- Library list page displays all libraries as clickable cards
- Library detail page shows all spaces with capacity indicators and ratings
- Back navigation from library detail to library list


**Capacity Management**
- Users can set and update a space's capacity (1-5 scale) via edit forms
- When a capacity is set or updated, it automatically creates a rating entry with that value
- Capacity updates are validated to ensure values are between 1 and 5
- Validation errors are displayed inline on the library detail page
- Capacity changes trigger automatic rating creation (initial rating on create, new rating on update)


**Crowdsourced Rating System**
- Users can rate how full a space is (1-5 scale) via the ratings feature 
- The system tracks ratings with session identifiers to prevent duplicate ratings within the same hour
- Ratings API returns JSON responses with status, rating ID, action (created/updated), and average rating
- If a user rates the same space again within an hour, the existing rating is updated rather than creating a duplicate
- Ratings are aggregated to show average occupancy levels of a space


**Real-Time Capacity Display**
- The application displays average ratings from the past hour
- If no recent ratings exist, it falls back to showing the average from the same time last week (1-hour window)
- Capacity is visualized using person icons (👤) - the number of icons corresponds to the average rating (rounded to nearest integer)
- Rating badges show the average value (e.g., "3.5/5") alongside the visual icons
- Spaces without ratings show "No occupancy data available" placeholder 
- Rating badges display "Avg (1hr):" for recent data or "Avg (last week):" for historical fallback


**Focus Sessions (Lock In Feature)**
- Study timer with configurable duration (15-180 minutes in 15-minute increments)
- Visual progress ring showing timer countdown with animated circular progress indicator
- Timer displays remaining time in MM:SS format
- Survey modal to rate the current study space (1-5 scale)
- Space selection with visual feedback showing selected space
- Rating slider with live preview of selected rating value (1-5)
- Timer automatically completes and shows success message when countdown reaches zero
- "Start another session" button appears after completion



**Potential Next Integrations for our Demo**
- Adding an authentication feature. By allowing users to authenticate, we plan to expand the Lock-In feature to include “Streaks.”
- The Streak incentive will further reinforce our crowdsourcing, as the Streaks will have users utilizing our app more frequently. 






## Instructions to Run


1. Install dependencies:
  ```bash
  bundle install
  ```


2. Set up the database:


  ```bash
  bundle exec rails db:migrate
  bundle exec rails db:seed
  ```


3. Start the Rails server:


  ```bash
  rails server
  ```


4. Open the app in a browser:


  ```
  http://localhost:3000/libraries
  ```


## Instructions to Test


Run the RSpec unit/request/view tests:


```bash
bundle exec rspec
```


Run the Cucumber user stories (acceptance tests):


```bash
bundle exec cucumber
```


Expected result:


- **RSpec Tests:** 157 examples, 0 failures
  - Model validation and association tests pass
  - Request/controller tests pass
  - View rendering tests pass
  - Routing tests pass
  - Test coverage: 95.48% line coverage, 88.89% branch coverage
- **Cucumber Tests:** 21 scenarios, 170 steps, all passing
  - Viewing libraries and spaces
  - Viewing space capacity indicators
  - Crowdsourced rating reporting
  - Session-based rating features
  - Focus sessions (Lock-In) functionality



### What's Done

- **RSpec suite (157 examples, 95.48% line / 88.89% branch coverage)**  
  Models (Library/Space/Rating), requests (Libraries/Spaces/Ratings), FocusSessions controller, views, routing, and helpers.

- **Cucumber stories (21 scenarios)**  
  Libraries list, capacity indicators, rating reporting, session-based ratings, and focus sessions (JS-enabled where needed).

- **Working SaaS prototype**  
  Library/Space/Rating models with CRUD, JSON ratings API, automatic rating creation on capacity changes, real-time capacity indicators with timestamps, focus-session timer with survey, responsive UI + footer nav, and back navigation.












