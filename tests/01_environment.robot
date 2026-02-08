*** Settings ***
Resource    ../resources/keywords.robot   # Import shared keyword library

*** Test Cases ***
# -------------------------------------------------------------------
# Verify required tools exist: Python and the CLI
# -------------------------------------------------------------------
Check Required Tools Are Installed
    # Check Python installation
    ${python_out}=    Run Command And Check Success    python --version
    Should Contain    ${python_out}    Python

    # Check CLI installation
    ${cli_out}=    Run Command And Check Success    mycli --version
    Should Contain    ${cli_out}    mycli