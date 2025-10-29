from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
from webdriver_manager.chrome import ChromeDriverManager
import time
import random
import string

# Create a random filename
def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"test_google_{random_string}.py"

# Set up the Chrome driver
options = webdriver.chrome.options.Options()
options.add_argument('--headless')  # Run in background
options.add_argument('--no-sandbox')
options.add_argument('--disable-dev-shm-usage')

# Initialize the driver
driver = webdriver.Chrome(service=Service(ChromeDriverManager().install()), options=options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for page to load
    time.sleep(2)
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the title!")
    
    # Find the search box element (optional, just to show interaction)
    search_box = driver.find_element(By.NAME, "q")
    print(f"Found search box element: {search_box.tag_name}")
    
except Exception as e:
    print(f"An error occurred: {e}")
    
finally:
    # Close the browser
    driver.quit()
    print("Browser closed successfully.")