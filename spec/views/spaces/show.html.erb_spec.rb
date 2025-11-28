require 'rails_helper'

RSpec.describe "spaces/show", type: :view do
  let(:library) { Library.create!(name: "Butler Library", location: "Columbia University") }
  let(:space) { Space.create!(name: "Main Room", capacity: 3, library: library) }

  before(:each) do
    assign(:space, space)
  end

  it "renders the space name" do
    render
    expect(rendered).to have_content("Main Room")
  end

  it "renders the space capacity" do
    render
    expect(rendered).to have_content("Capacity:")
    expect(rendered).to have_content("3/5")
  end

  it "renders the library ID" do
    render
    expect(rendered).to have_content("Library:")
    expect(rendered).to have_content(library.id.to_s)
  end

  it "renders edit and back links" do
    render
    expect(rendered).to have_link("Edit this space", href: edit_space_path(space))
    expect(rendered).to have_link("Back to spaces", href: spaces_path)
  end

  context "when capacity is not set" do
    let(:space) { Space.create!(name: "Main Room", capacity: nil, library: library) }

    it "displays 'Not set' for capacity" do
      render
      expect(rendered).to have_content("Not set")
    end
  end
end
