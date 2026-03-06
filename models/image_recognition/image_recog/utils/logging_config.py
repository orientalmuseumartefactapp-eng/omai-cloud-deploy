import logging
from pathlib import Path

def setup_logging(log_file_name="image_recognition.log"):
    """
    Setup logging to both console and a file.

    Args:
        log_file_name (str): Name of the log file inside logs/ folder
    """

    # Determine project root relative to this file
    IMAGE_RECOGNITION_ROOT = Path(__file__).resolve().parents[2] 
    # ../../logs
    # adjust based on your folder depth
    LOG_DIR = IMAGE_RECOGNITION_ROOT / "logs"
    LOG_DIR.mkdir(parents=True, exist_ok=True)
    log_file_path = LOG_DIR / log_file_name

    # Create root logger
    logger = logging.getLogger()
    logger.setLevel(logging.INFO)

    # Remove existing handlers
    if logger.hasHandlers():
        logger.handlers.clear()

    # Formatter
    formatter = logging.Formatter(
        "%(asctime)s | %(levelname)s | %(name)s | %(message)s"
    )

    # Console Handler
    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formatter)
    logger.addHandler(console_handler)

    # File Handler
    file_handler = logging.FileHandler(log_file_path, mode="a")
    file_handler.setFormatter(formatter)
    logger.addHandler(file_handler)

    logger.info(f"Logging initialized. Logs will be saved to {log_file_path}")

    return logger
