Feature: app

  The Invariants app in src/App.lex.tex: it answers every request with the request itself.

  @APP-01 @build
  Scenario: The app answers every request with the request itself
    Given the model in app/src/App.lex.tex
    When prism-code check has Lean's kernel prove App.answers_with_the_request
    Then the answer to every request is that request, byte for byte
    And prism-code build replays the request hello, answered hello
