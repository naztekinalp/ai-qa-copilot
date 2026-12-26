Feature: Multi-Factor Authentication

  Scenario: Successful MFA login
    Given the user has entered valid credentials
    When they submit a valid MFA code
    Then they should be redirected to the dashboard

  Scenario: Invalid MFA code
    Given the user is on the MFA screen
    When they submit an incorrect code
    Then an error message should be displayed
    And they should remain on the MFA screen
