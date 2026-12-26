Feature: Payment Retry with Idempotency
  As a customer
  I want to retry a failed payment
  So that I can complete my order without being charged twice

  Background:
    Given the user is logged in
    And the user has items in the cart totaling 99.99 USD
    And the user is on the checkout payment page

  @p0 @critical @idempotency
  Scenario: Successful retry after temporary network failure
    Given the first payment attempt fails with a temporary network error
    And the payment gateway supports idempotency keys
    When the user clicks "Retry Payment"
    Then the system should send the same idempotency key
    And the user should be charged exactly once
    And the order status should become "Confirmed"
    And a success message should be displayed

  @p0 @critical @concurrency
  Scenario: Concurrent retry requests do not create duplicate charges
    Given a payment that previously failed
    When two retry requests with the same idempotency key are sent simultaneously
    Then only one charge should be created
    And both requests should return the same successful result
    And the order should not be duplicated

  @p1 @high
  Scenario: Maximum retries exceeded
    Given the payment has failed 3 times
    And the maximum retry limit is 3
    When the user attempts another retry
    Then the system should reject the retry
    And display "Maximum retries exceeded. Please try a different payment method."
    And no additional charge should be attempted

  @p1 @webhook
  Scenario: Webhook arrives after manual retry
    Given a payment failed and the user manually retried successfully
    When a delayed success webhook arrives for the original attempt
    Then the system should ignore the duplicate webhook
    And the order should remain confirmed with a single charge

  @p2 @negative
  Scenario Outline: Permanent failure codes are not retried
    Given the payment gateway returns a permanent error "<error_code>"
    When the system evaluates the failure
    Then automatic retry should be disabled
    And the user should be asked to use a different payment method

    Examples:
      | error_code   |
      | card_declined|
      | insufficient_funds |
      | expired_card |
