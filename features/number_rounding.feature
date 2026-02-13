Feature: számok kerekítése

  # TODO:    
    - Szám kerekítése felfelé (pl. 3.7 → 4) decimals=0 
   - Szám kerekítése lefelé (pl. 3.2 → 3) decimals=0
   - Szám kerekítése egy tizedesjegyre (pl. 3.45 → 3.5) decimals=1
   - Szám kerekítése két tizedesjegyre (pl. 3.456 → 3.46) decimals=2
   - Határon lévő szám (pl. 3.5 → 4) decimals=0
   - Negatív szám lefelé (pl. -3.7 → -4) decimals=0
   - Negatív szám lefelé (pl. -3.2 → -3) decimals=0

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
