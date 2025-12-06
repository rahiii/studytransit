require 'rails_helper'

RSpec.describe "focus_sessions/new", type: :view do
  let!(:library) { Library.create!(name: "Butler Library", location: "Columbia University") }
  let!(:space1) { Space.create!(name: "Main Room", capacity: 3, library: library) }
  let!(:space2) { Space.create!(name: "Quiet Room", capacity: 2, library: library) }

  before(:each) do
    assign(:spaces, [ space1, space2 ])
  end

  it "sets the page title to Lock In" do
    render
    # The title is set via content_for :title, which is rendered in the layout
    # We can verify the view has the content_for block
    expect(view.content_for(:title)).to eq("Lock In")
  end

  it "renders the Focus Mode badge" do
    render
    expect(rendered).to have_content("Focus Mode")
  end

  it "renders the subtitle" do
    render
    expect(rendered).to have_content("Lock in for your study session")
  end

  it "renders the timer display" do
    render
    expect(rendered).to have_css(".timer-display")
    expect(rendered).to have_content("60:00")
  end

  it "renders the duration input slider" do
    render
    expect(rendered).to have_css("input[type='range'][id='duration-input']")
    expect(rendered).to have_css("input[data-lock-timer-target='durationInput']")
  end

  it "renders the LOCK IN button" do
    render
    expect(rendered).to have_button("Turn On Focus Mode")
    expect(rendered).to have_css("button[data-lock-timer-target='lockButton']")
  end

  it "renders the survey button" do
    render
    expect(rendered).to have_button("Rate a Room's Capacity")
    expect(rendered).to have_css("button[data-lock-timer-target='surveyButton']")
  end

  it "renders the cancel session button" do
    render
    expect(rendered).to have_button("Cancel session")
    expect(rendered).to have_css("button[data-lock-timer-target='resetButton']")
  end

  it "includes spaces data in the lock-timer controller" do
    render
    expect(rendered).to have_css("div[data-controller='lock-timer']")
    expect(rendered).to have_css("div[data-lock-timer-spaces-value]")
  end

  it "includes the ratings URL in the lock-timer controller" do
    render
    expect(rendered).to have_css("div[data-lock-timer-rating-url-value='#{ratings_path}']")
  end

  it "renders the survey modal" do
    render
    expect(rendered).to have_css(".survey-modal")
    expect(rendered).to have_content("Select the room you are in")
  end

  it "renders the rating slider in the survey" do
    render
    expect(rendered).to have_css("input[type='range'][id='rating-slider']")
    expect(rendered).to have_css("input[data-lock-timer-target='ratingSlider']")
  end

  it "renders rating values 1-5" do
    render
    (1..5).each do |value|
      expect(rendered).to have_content(value.to_s)
    end
  end

  it "renders the footer" do
    render
    expect(rendered).to have_css("footer, .footer, [class*='footer']")
  end

  context "when no spaces exist" do
    before(:each) do
      assign(:spaces, [])
    end

    it "still renders the lock screen" do
      render
      expect(rendered).to have_css(".lock-screen")
    end

    it "renders an empty spaces data attribute" do
      render
      expect(rendered).to have_css("div[data-lock-timer-spaces-value='[]']")
    end
  end
end
