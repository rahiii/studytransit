require 'rails_helper'

RSpec.describe "libraries/index", type: :view do
  let(:library1) { Library.create!(name: "Butler Library", location: "Columbia University") }
  let(:library2) { Library.create!(name: "Avery Library", location: "Columbia University") }

  before(:each) do
    assign(:libraries, [ library1, library2 ])
  end

  it "renders the app title" do
    render
    expect(rendered).to have_content("Study Transit")
  end

  it "renders the app tagline" do
    render
    expect(rendered).to have_content("Find a library")
  end

  it "renders all libraries as links" do
    render
    expect(rendered).to have_link("Butler Library", href: library_path(library1))
    expect(rendered).to have_link("Avery Library", href: library_path(library2))
  end

  it "renders library locations when present" do
    render
    expect(rendered).to have_content("Columbia University")
  end

  it "renders libraries with library-card class" do
    render
    expect(rendered).to have_css(".library-card", count: 2)
  end

  it "renders the footer" do
    render
    expect(rendered).to have_css("footer, .footer, [class*='footer']")
  end
end
