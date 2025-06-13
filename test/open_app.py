from utils.driver_setup import init_driver

def test_open_duolingo():
    driver = init_driver()
    assert driver.is_app_installed("com.duolingo")
    driver.quit()
