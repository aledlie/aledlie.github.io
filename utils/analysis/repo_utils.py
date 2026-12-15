"""Shared utility functions for repository operations."""
import logging
import subprocess

logger = logging.getLogger(__name__)


def get_repo_name() -> str | None:
    """Return the repository name from the current repo's `origin` remote URL.

    Handles HTTPS (https://github.com/user/repo.git) and SSH (git@github.com:user/repo.git).

    Returns:
        The repository name, or None if it cannot be determined.
    """
    try:
        url = subprocess.check_output(
            ["git", "remote", "get-url", "origin"], text=True, stderr=subprocess.DEVNULL
        ).strip()
    except (subprocess.CalledProcessError, OSError):
        logger.error("Could not read the origin remote URL")
        return None
    name = url.rstrip("/").rsplit("/", 1)[-1].rsplit(":", 1)[-1].removesuffix(".git")
    return name or None
