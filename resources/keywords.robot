*** Settings ***
Library    Process           # Used to run shell/CLI commands
Library    OperatingSystem   # Used to check directories/files

*** Keywords ***
# -------------------------------------------------------------------
# Run a shell command and ensure it succeeds
# Returns stdout for validation in test cases
# -------------------------------------------------------------------
Run Command And Check Success
    [Arguments]    ${command}    ${workdir}=.   # Command + optional working directory

    # Execute the command using the Process library
    ${result}=    Run Process
    ...    ${command}                
    ...    shell=True                # Use shell for command execution
    ...    cwd=${workdir}            # Run in working directory
    ...    stdout=PIPE               # Capture standard output
    ...    stderr=PIPE               # Capture standard error

    # Check if the command failed (non-zero exit code)
    IF    ${result.rc} != 0
        Log    STDOUT:\n${result.stdout}       # Log stdout for debugging
        Log    STDERR:\n${result.stderr}       # Log stderr for debugging
        Fail   Command failed: ${command}      # Fail the test immediately
    END

    # Return stdout for further assertions
    RETURN    ${result.stdout}