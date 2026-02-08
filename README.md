# CLI Release Automation with Robot Framework

This project demonstrates an automated **CLI testing and release pipeline** using **Robot Framework**.  
It includes environment checks, CLI health checks, build automation, and artifact validation.

---

## Project Structure
```
cli-release-automation/
├── tests/ # All the Robot test suites
├── resources/ # Shared keywords for Robot
├── libraries/ # Optional Python helpers
├── mycli.bat # Fake CLI for testing
├── requirements.txt # Python dependencies
└── README.md

```

## How it works

The project is split into four stages (test suites):

1. **Environment Check** (`01_environment.robot`)  
   - Makes sure Python is installed.  
   - Makes sure the CLI exists.  

2. **CLI Health Check** (`02_cli_health.robot`)  
   - Runs a smoke test on the CLI to see if it works.  
   - Checks that `mycli config check` prints `"Configuration OK"`.  

3. **Build CLI Project** (`03_build_tests.robot`)  
   - Runs `mycli build`.  
   - Makes sure the `output` folder is created.  

4. **Artifact Validation** (`04_artifact_validation.robot`)  
   - Checks that the build produced a binary (`mycli.bin`).  
   - Makes sure the file isn’t empty.

---

## Getting Started

1. Clone the project:

```bash
git clone <repo_url>
cd cli-release-automation
Install dependencies:

pip install -r requirements.txt
Run all tests:

robot -d reports tests
This will generate a reports/ folder with logs and a summary.

Run a single test suite (if you just want to check one part):

robot tests/01_environment.robot
Notes
Right now, we’re using mycli.bat as a fake CLI for demo purposes.

In a real project, you would replace it with your actual CLI.

You can add more smoke tests, build steps, or artifact checks as needed