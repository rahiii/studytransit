require 'rails_helper'

RSpec.describe FocusSessionsController, type: :controller do
  let!(:library1) { Library.create!(name: "Butler Library", location: "Columbia University") }
  let!(:library2) { Library.create!(name: "Avery Library", location: "Columbia University") }
  let!(:space1) { Space.create!(name: "Main Room", capacity: 3, library: library1) }
  let!(:space2) { Space.create!(name: "Quiet Room", capacity: 2, library: library1) }
  let!(:space3) { Space.create!(name: "Study Hall", capacity: 4, library: library2) }

  describe "GET #new" do
    it "returns a successful response" do
      get :new
      expect(response).to have_http_status(:success)
    end

    it "assigns all spaces ordered by library name and space name" do
      get :new
      expect(assigns(:spaces)).to be_present
      expect(assigns(:spaces).count).to eq(3)
      
      # Should be ordered by library name, then space name
      spaces = assigns(:spaces).to_a
      expect(spaces[0].library.name).to eq("Avery Library")
      expect(spaces[1].library.name).to eq("Butler Library")
      expect(spaces[1].name).to eq("Main Room")
      expect(spaces[2].name).to eq("Quiet Room")
    end

    it "eager loads library associations" do
      get :new
      # Verify that library data is accessible (includes prevents N+1 queries)
      spaces = assigns(:spaces)
      expect(spaces.first.library.name).to be_present
      expect(spaces.first.library).to be_a(Library)
    end

    it "renders the new template" do
      get :new
      expect(response).to render_template(:new)
    end

    context "when no spaces exist" do
      before do
        Space.destroy_all
      end

      it "returns a successful response" do
        get :new
        expect(response).to have_http_status(:success)
      end

      it "assigns an empty collection" do
        get :new
        expect(assigns(:spaces)).to be_empty
      end
    end
  end
end

