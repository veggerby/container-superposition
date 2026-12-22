Feature: Fuseki image selection
  Scenario: Fuseki uses the published image tag by default
    Given an inline workspace fixture:
      """
      files:
        superposition.yml:
          yaml:
            stack: compose
            overlays:
              - fuseki
            composeEnvFiles: true
      """
    When I run the CLI command
      """
      regen
      """
    Then the command exits successfully
    And the YAML file ".devcontainer/docker-compose.yml" should have value at "services.fuseki.image" equal:
      """
      stain/jena-fuseki:${FUSEKI_VERSION:-5.1.0}
      """
    And the script ".devcontainer/.env.example" should assign "FUSEKI_VERSION" equal "5.1.0"
