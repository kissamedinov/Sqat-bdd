@smoke
Feature: Retrieve posts from Posts API (JSONPlaceholder)

  Scenario: Get all posts
    Given the API base url is "https://jsonplaceholder.typicode.com"
    When I send a GET request to "/posts"
    Then the response status code should be 200
    And the response should be a list

  Scenario: Get post by ID
    Given the API base url is "https://jsonplaceholder.typicode.com"
    When I send a GET request to "/posts/1"
    Then the response status code should be 200
    And the response should have field "id" with value "1"
