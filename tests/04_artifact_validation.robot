*** Settings ***
Library    OperatingSystem   # Used for file validation

*** Test Cases ***
# -------------------------------------------------------------------
# Verify that the build produced a binary artifact
# -------------------------------------------------------------------
Verify Release Artifact
    # Ensure the binary file exists
    File Should Exist    output/mycli.bin

    # Ensure the binary is not empty
    File Should Not Be Empty    output/mycli.bin