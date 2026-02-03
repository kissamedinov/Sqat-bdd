@regression
Feature: CRUD operations for Posts API (JSONPlaceholder)

  Scenario: Create a post using POST
    Given the API base url is "https://jsonplaceholder.typicode.com"
    And I have a JSON body
      """
      {
        "title": "bdd test",
        "body": "hello",
        "userId": 1
      }
      """
    When I send a POST request to "/posts"
    Then the response status code should be 201
    And the response should contain fields "id,title,body,userId"

  Scenario: Update a post using PUT
    Given the API base url is "https://jsonplaceholder.typicode.com"
    And I have a JSON body
      """
      {
        "id": 1,
        "title": "updated title",
        "body": "updated body",
        "userId": 1
      }
      """
    When I send a PUT request to "/posts/1"
    Then the response status code should be 200
    And the response should have field "title" with value "updated title"
