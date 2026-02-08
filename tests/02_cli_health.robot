*** Settings ***
Resource    ../resources/keywords.robot   # Import shared keywords

*** Test Cases ***
# -------------------------------------------------------------------
# Ensure CLI configuration is valid
# -------------------------------------------------------------------
CLI Configuration Is Valid
    # Run configuration check command
    ${output}=    Run Command And Check Success    mycli config check

    # Verify the CLI outputs success message
    Should Contain    ${output}    Configuration OK