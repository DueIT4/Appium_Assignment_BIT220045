from appium import webdriver
from appium.options.android import UiAutomator2Options

def init_driver():
    options = UiAutomator2Options()
    options.platform_name = 'Android'
    options.device_name = 'emulator-5554'  # Hoặc tên thiết bị thật
    options.app_package = 'com.duolingo'
    options.app_activity = '.app.FirstTimeLandingActivity'  # Hoặc activity chính
    options.no_reset = True

    driver = webdriver.Remote("http://localhost:4723", options=options)
    driver.implicitly_wait(10)
    return driver
