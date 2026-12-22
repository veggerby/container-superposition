Feature: Jupyter image selection
  Scenario: Jupyter uses the upstream Quay notebook image
    Given an inline workspace fixture:
      """
      files:
        superposition.yml:
          yaml:
            stack: compose
            overlays:
              - jupyter
      """
    When I run the CLI command
      """
      regen
      """
    Then the command exits successfully
    And the YAML file ".devcontainer/docker-compose.yml" should have value at "services.jupyter.image" equal:
      """
      quay.io/jupyter/minimal-notebook:${JUPYTER_VERSION:-python-3.12}
      """

  Scenario Outline: Adopt recognizes both notebook image repositories
    Given an inline workspace fixture:
      """
      files:
        .devcontainer/devcontainer.json:
          json:
            dockerComposeFile: docker-compose.yml
            service: devcontainer
            workspaceFolder: /workspace
        .devcontainer/docker-compose.yml:
          yaml:
            services:
              devcontainer:
                image: mcr.microsoft.com/devcontainers/base:ubuntu
              jupyter:
                image: <image>
      """
    When I run the CLI command
      """
      adopt --dir .devcontainer --json
      """
    Then the command exits successfully
    And the command JSON output should contain array item at "suggestedOverlays" equal:
      """
      jupyter
      """

    Examples:
      | image                                                                                                   |
      | jupyter/minimal-notebook:python-3.11                                                                     |
      | jupyter/minimal-notebook@sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef          |
      | quay.io/jupyter/minimal-notebook:python-3.12                                                             |
