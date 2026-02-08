import subprocess

class CliUtils:
    """
    Python helper library for Robot Framework.
    Provides advanced CLI handling for validation and release gates.
    """

    def run_and_fail_on_warning(self, command):
        """
        Run a shell command and fail if:
        - The command fails (non-zero exit code)
        - The stdout contains 'WARNING'
        """
        result = subprocess.run(
            command,
            shell=True,             # Execute via shell
            capture_output=True,    # Capture stdout/stderr
            text=True               # Return outputs as text
        )

        # Fail if the command failed
        if result.returncode != 0:
            raise AssertionError(result.stderr)

        # Fail if any warning is present in stdout
        if "WARNING" in result.stdout:
            raise AssertionError(f"Command output contains warnings:\n{result.stdout}")

        # Return stdout for further validation
        return result.stdout