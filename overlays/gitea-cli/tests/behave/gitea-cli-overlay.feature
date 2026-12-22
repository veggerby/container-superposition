Feature: Gitea CLI overlay
  Scenario Outline: Gitea CLI setup is generated without adding a Gitea service
    Given an inline workspace fixture:
      """
      files:
        superposition.yml:
          yaml:
            stack: <stack>
            overlays:
              - gitea-cli
      """
    When I run the CLI command
      """
      regen
      """
    Then the command exits successfully
    And the JSON file ".devcontainer/devcontainer.json" should have value at "postCreateCommand.setup-gitea-cli" equal:
      """
      bash .devcontainer/scripts/setup-gitea-cli.sh
      """
    And the JSON file ".devcontainer/superposition.json" should have value at "overlays" equal:
      """
      [gitea-cli]
      """
    And the script ".devcontainer/scripts/setup-gitea-cli.sh" should assign "TEA_VERSION" equal "0.16.0"

    Examples:
      | stack   |
      | plain   |
      | compose |
