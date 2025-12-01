Feature: Session-Based Rating Features
  As a student
  I want to rate my study session after finishing
  So that I can contribute to the community and help others find good study spaces

  Background:
    Given the following libraries exist:
      | name   | location          |
      | Butler | Columbia University|
      | Avery  | Columbia University|
    And the following spaces exist:
      | name      | capacity | library |
      | Main Room | 3        | Butler  |
      | Room 209  | 2        | Butler  |
      | Study Pod | 1        | Avery   |

  @javascript
  Scenario: Rating a study session after finishing
    Given I am on the lock-in page
    And I have started a lock-in session with duration "15 minutes"
    And I have selected "Main Room" as my study space
    When I wait for the timer to complete
    Then I should see an option to rate my session
    When I click "Rate a Room's Capacity" button
    And I select "Main Room" from the list
    And I set the rating to "5"
    And I submit the rating
    Then I should see a success message
    And the rating should be saved with my session identifier

  Scenario: Viewing past session ratings
    Given I have completed a study session in "Main Room" with rating "4"
    And I have completed a study session in "Room 209" with rating "3"
    When I am on the library page for "Butler"
    Then I should see "Main Room" with an average rating
    And I should see "Room 209" with an average rating
    And I should see when each rating was last updated

  @javascript
  Scenario: Rating is associated with the session
    Given I am on the lock-in page
    And I have started a lock-in session with duration "15 minutes"
    When I complete the session and rate "Main Room" with rating "4"
    Then the rating should be linked to my session identifier
    When I start another session and rate "Main Room" with rating "5"
    Then both ratings should exist with different session identifiers

  @javascript
  Scenario: Multiple ratings from same session are limited
    Given I am on the lock-in page
    And I have started a lock-in session with duration "15 minutes"
    When I rate "Main Room" with rating "4"
    And I try to rate "Main Room" again with rating "5" within the same hour
    Then the existing rating should be updated to "5"
    And only one rating should exist for this session

  Scenario: Ensuring ratings affect recommendations
    Given I have completed multiple sessions with different ratings:
      | space     | rating |
      | Main Room | 5      |
      | Main Room | 5      |
      | Room 209  | 2      |
    When I am on the library page for "Butler"
    Then "Main Room" should show a higher average rating than "Room 209"
    And "Main Room" should appear more favorably than "Room 209"

  Scenario: Viewing ratings from past sessions
    Given I completed a session in "Main Room" yesterday with rating "4"
    And I completed a session in "Main Room" today with rating "5"
    When I am on the library page for "Butler"
    Then I should see the current average rating based on recent sessions
    And the rating should reflect ratings from the past hour

  @javascript
  Scenario: No rating prompt if session was cancelled
    Given I am on the lock-in page
    And I have started a lock-in session with duration "60 minutes"
    When I click the "Cancel session" button
    Then I should not see a prompt to rate my session
    And no rating should be created

