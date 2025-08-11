Feature: Genderize application
  Scenario Outline: Predicting the gender of a single name
    Given The Genderize API is accessible
    When I send a GET request with the name parameter as "<name>","<gender>","<Certainity>"
    Then I should see success(200 OK) response code status
    Examples: Test Data
    |name|gender|Certainity|
    | peter   | male  | 100%  |


  Scenario: Classification in the scope of a specific country
    Given The Genderize API is accessible
    When I send a GET request with the name and country parameters
    Then I should see success(200 OK) response code status
    And I should also be able to see the certainity of name in that country

  Scenario: Checking the gender of multiple names in a request
    Given The Genderize API is accessible
    When I send a POST request with multiple names in message body in json format
    Then I should see success(200 OK) response code status
    And The response body should include all the names with gender










