# Introduction 
## OrangeHRM Test Automation Suite (Robot Framework + SeleniumLibrary)

This repository contains end-to-end test automation for the **OrangeHRM** web application using **Robot Framework** and **SeleniumLibrary**.

---

## Features

- ✅ Automated tests using Robot Framework
- ✅ SeleniumLibrary for browser automation
- ✅ Page Object Model (POM) architecture
- ✅ Reusable keywords
- ✅ Tagging for smoke and regression suites
- ✅ Clean code practices

---

## Tech Stack

- **Language**: Robot Framework
- **Automation Library**: SeleniumLibrary
- **Browser**: Chrome (can be configured)
- **Python version**: 3.13

---

## Project Structure

```bash
.
├── Tests/                      # Test suites
│   └── OrangeHRM_TestSuite.robot
│
├── Resources/                  # Reusable keywords and variables
│   └── Keywords
|        └── Admin_Keywords.robot
|        └── Login_Keywords.robot
|        └── PIM_Keywords.robot
|        └── Recruitment_Keywords.robot
│   └── Variables
|        └── OrangeHRM_Variables.robot
│
├── Results/                    # Test result output (created after execution)
├── requirements.txt            # Python dependencies
├── README.md
└── .robotframework             # Optional config