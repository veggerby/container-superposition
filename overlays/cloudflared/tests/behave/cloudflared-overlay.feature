Feature: Cloudflared overlay version
  Scenario: Cloudflared setup uses a supported default release
    Given an inline workspace fixture:
      """
      files:
        superposition.yml:
          yaml:
            stack: plain
            overlays:
              - cloudflared
      """
    When I run the CLI command
      """
      regen
      """
    Then the command exits successfully
    And the script ".devcontainer/scripts/setup-cloudflared.sh" should assign "CF_VERSION" equal "${CLOUDFLARED_VERSION:-2026.12.2}"
