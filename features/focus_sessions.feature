@javascript
Feature: Focus Sessions (Lock-In)
  As a student
  I want to start a focus session with a timer
  So that I can stay committed to my study time

  Background:
    Given the following libraries exist:
      | name   | location          |
      | Butler | Columbia University|
    And the following spaces exist:
      | name      | capacity | library |
      | Main Room | 3        | Butler  |
      | Room 209  | 2        | Butler  |

  Scenario: Starting a lock-in session
    Given I am on the lock-in page
    Then I should see "Focus Mode"
    And I should see "Turn On Focus Mode" button
    And I should see a duration slider set to "60 minutes"
    When I set the duration to "30 minutes"
    And I click the "Turn On Focus Mode" button
    Then I should see "LOCKED..." button
    And the timer should be running
    And the duration slider should be disabled
    And I should see a "Cancel session" button

  Scenario: Starting a lock-in session with custom duration
    Given I am on the lock-in page
    When I set the duration to "90 minutes"
    And I click the "Turn On Focus Mode" button
    Then the timer should show "90:00"
    And the timer should be running

  Scenario: Ending a lock-in session by completion
    Given I am on the lock-in page
    And I have started a lock-in session with duration "15 minutes"
    When I wait for the timer to complete
    Then I should see "Session complete!" message
    And I should see "Start another session" button
    And I should see a success message for the session

  Scenario: Ending a lock-in session by cancellation
    Given I am on the lock-in page
    And I have started a lock-in session with duration "60 minutes"
    When I click the "Cancel session" button
    Then the timer should stop
    And I should see "Turn On Focus Mode" button enabled
    And the duration slider should be enabled
    And the "Cancel session" button should be hidden

  Scenario: Behavior when capacity changes during a session
    Given I am on the lock-in page
    And I have started a lock-in session with duration "60 minutes"
    And I am viewing the library page for "Butler" in another browser window
    When I update "Main Room" capacity to "4" in the other window
    Then my lock-in session should still be active
    And I should be able to continue the session normally

  Scenario: Rating a space during a lock-in session
    Given I am on the lock-in page
    When I click "Rate a Room's Capacity" button
    Then I should see a survey modal
    And I should see a list of spaces
    When I search for "Main Room"
    And I select "Main Room" from the list
    And I set the rating to "4"
    And I submit the rating
    Then I should see a success message about the rating
    And the survey modal should close

