require "rails_helper"

RSpec.describe BlogPost, type: :model do
  it "is valid with a title and content" do
    post = described_class.new(
      title: "Trip to Paris",
      content: "We had a great time..."
    )

    expect(post).to be_valid
  end

  it "is invalid without a title" do
    post = described_class.new(
      content: "We had a great time..."
    )

    expect(post).not_to be_valid
    expect(post.errors[:title]).to include("can't be blank")
  end

  it "is invalid without content" do
    post = described_class.new(
      title: "Trip to Paris"
    )

    expect(post).not_to be_valid
    expect(post.errors[:content]).to include("can't be blank")
  end
end