Feature: Testing the edge cases
  Background:
    Given the Genderize API is accessible

  Scenario: Handling name with mixed case letter
    When I send a GET request with the name parameter like PEteR
    Then I should see success(200 OK) response code status
    And response should be like PEteR is male with 100% certainty

  Scenario: Handling country and name match
    When I send a GET request with the name parameter like navya
    And country as KH selected from dropdown
    Then I should see success(200 OK) response code status
    And response should be like Uh oh. navya in Cambodia is unknown to us

  Scenario: Handling alpha numeric characters in name field
    When I send a GET request with the name parameter like nav012
    Then I should see success(200 OK) response code status
    And response should be like Uh oh. nav012 is unknown to us

  Scenario Outline: Predicting gender for single names with various inputs
    When I send a GET request with the name parameter "<Names>"
    Then I should see success(200 OK) response code status
    Examples: Test Data
    | Names |
    | Navya |
    | Kiran |
    | Aarthi |

  Scenario Outline: Handling invalid names
    When I send a GET request with name parameter  "<Names>"
    Then the response status code should be 200
    Examples:
      | Names   |
      | jdhklm  |
    And The response should be unknown
