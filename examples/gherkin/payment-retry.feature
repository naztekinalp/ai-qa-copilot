Feature: Payment Retry

  Scenario: Successful retry after temporary failure
    Given the user is on the checkout page
    And the first payment attempt fails due to a network error
    When the system retries the payment
    Then the user should be charged only once
    And the order should be confirmed

  Scenario: Concurrent retries do not create duplicate charges
    Given two retry requests are triggered at the same time
    When both requests are processed
    Then only one charge should appear on the user's card
