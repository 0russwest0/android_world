import os
from android_world.env import env_launcher
from android_world.env.setup_device import setup
from absl import logging

def main():
    """
    Connects to an already running emulator and sets up all required apps
    for Android World.
    """
    logging.set_verbosity(logging.INFO)

    # Since this script runs within the Docker container, it connects to the
    # emulator that is started during the Docker build process.
    # We set launch_emulator=False to prevent it from starting a new instance.
    logging.info("Connecting to the running emulator...")
    env = env_launcher.load_and_setup_env(
        console_port=5554,
        emulator_setup=False,
        freeze_datetime=True,
        adb_path="/opt/android/platform-tools/adb",
    )

    # Call the main setup function to install and configure all default apps.
    logging.info("Starting app setup...")
    setup.setup_apps(env)
    logging.info("App setup complete.")

    # The emulator will be stopped by the Dockerfile's RUN command,
    # which will save the state.
    env.close()


if __name__ == "__main__":
    main()