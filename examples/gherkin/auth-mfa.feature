Feature: Multi-Factor Authentication Login
  As a user with MFA enabled
  I want to complete login with a second factor
  So that my account remains secure

  Background:
    Given the user has a registered account with MFA enabled
    And the user has entered valid email and password
    And the user is on the MFA verification screen

  @p0 @happy-path
  Scenario: Successful MFA with valid code
    Given a valid 6-digit MFA code was sent
    When the user enters the correct code within the time limit
    Then the user should be redirected to the dashboard
    And a new session should be created
    And the MFA challenge should be marked as completed

  @p0 @negative
  Scenario: Invalid MFA code
    When the user enters an incorrect code
    Then an error message "Invalid verification code" should be displayed
    And the user should remain on the MFA screen
    And the number of remaining attempts should decrease by 1

  @p1 @lockout
  Scenario: Account lockout after too many failed MFA attempts
    Given the user has already failed MFA 4 times
    When the user submits another incorrect code
    Then the account should be temporarily locked
    And the message "Too many failed attempts. Try again in 15 minutes." should appear
    And further MFA attempts should be blocked

  @p1 @expiry
  Scenario: Expired MFA code
    Given the MFA code was generated more than 5 minutes ago
    When the user submits the expired code
    Then the system should reject it
    And offer the option to resend a new code
    And the old code should no longer be valid

  @p2 @resend
  Scenario: Resend MFA code
    When the user clicks "Resend code"
    Then a new code should be generated and sent
    And the previous code should be invalidated
    And a rate limit should prevent more than 3 resends in 10 minutes

  @p2 @sms-delay
  Scenario: Delayed SMS delivery
    Given SMS delivery is delayed by more than 30 seconds
    When the user waits and then receives the code
    Then the code should still be accepted if within the validity window
    And the user should see a note about possible SMS delays
