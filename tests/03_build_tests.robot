*** Settings ***
Resource    ../resources/keywords.robot


*** Test Cases ***
# -------------------------------------------------------------------
# Run CLI build and verify output folder exists
# -------------------------------------------------------------------
Build CLI Project
    # Execute build command
    Run Command And Check Success    mycli build

    # Confirm that output directory exists
    Directory Should Exist    output