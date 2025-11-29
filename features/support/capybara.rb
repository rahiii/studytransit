require 'capybara/cucumber'
require 'selenium-webdriver'

# Configure Capybara to use a JavaScript-capable driver for @javascript scenarios
Capybara.default_driver = :rack_test
Capybara.javascript_driver = :selenium_headless

Capybara.register_driver :selenium_headless do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--headless')
  options.add_argument('--no-sandbox')
  options.add_argument('--disable-dev-shm-usage')
  options.add_argument('--disable-gpu')
  options.add_argument('--window-size=1400,1400')
  
  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.default_max_wait_time = 5

