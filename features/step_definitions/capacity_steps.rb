Given(/^I am on the (.+) library page$/) do |library_name|
  library = Library.find_by!(name: library_name)
  visit library_path(library)
end

Then(/^I should be on the (.+) library page$/) do |library_name|
  library = Library.find_by!(name: library_name)
  expect(page).to have_current_path(library_path(library))
end

Then(/^I should see "([^"]*)"$/) do |message|
  expect(page).to have_content(message)
end
