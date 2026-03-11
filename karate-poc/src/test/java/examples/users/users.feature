Feature: Users Management

  Background:
    * url 'https://petstore.swagger.io/v2'
    * def userBody =
    """
    {
      "id": 665,
      "username": "Alejo666",
      "firstName": "Alejandro",
      "lastName": "Roncancio",
      "email": "alejo@test.com",
      "password": "123",
      "phone": "123456789",
      "userStatus": 0
    }
    """

  Scenario: Full user lifecycle: Create, Find, Update, and Delete
    # 1. Create User
    Given path 'user'
    And request userBody
    When method post
    Then status 200

    # 2. Find Created User
    Given path 'user', 'Alejo666'
    When method get
    Then status 200
    And match response.username == 'Alejo666'

    # 3. Update User (Name and Email)
    * set userBody.firstName = 'Alejandro Updated'
    * set userBody.email = 'updated@test.com'
    Given path 'user', 'Alejo666'
    And request userBody
    When method put
    Then status 200

    # 4. Find Updated User
    Given path 'user', 'Alejo666'
    When method get
    Then status 200
    And match response.firstName == 'Alejandro Updated'
    And match response.email == 'updated@test.com'

    # 5. Delete User
    Given path 'user', 'Alejo666'
    When method delete
    Then status 200
    And match response.message == 'Alejo666'