Feature: számok kerekítése
  Scenario Outline: kerekít
    Given the number is "<number>" 
    And the decimal is "<decimals>"
    When I check the number 
    Then I should be told "<answer>"  

Examples:
| number | decimals | answer |
| 3.7 | 0 | 4 |
| 3.2 | 0 | 3 |
| 3.45 | 1 | 3.5 |
| 3.456 | 2 | 3.46 |
| 3.5 | 0 | 4 |
| -3.7 | 0 | -4 |
| -3.2 | 0 | -3 |
| 1234567.89 | 0 | 1234568 |
| 0.000123 | 0 | 0 |
