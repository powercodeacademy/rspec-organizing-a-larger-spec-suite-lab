# frozen_string_literal: true

RSpec.describe Card do
  describe ("#initialize") do
    shared_examples "a valid card" do |suit, rank|
      subject(:card) { described_class.new(suit, rank) }

      it "stores the correct suit" do
        expect(card.suit).to eq(suit)
      end

      it "stores the correct rank" do
        expect(card.rank).to eq(rank)
      end
    end

    it_behaves_like "a valid card", "Hearts", "A"
    it_behaves_like "a valid card", "Diamonds", "K"
    it_behaves_like "a valid card", "Clubs", "10"

    context ("with an invalid suit") do
      let(:invalid_suit) { "InvalidSuit" }

      it "raises an ArgumentError" do
        expect {
          described_class.new(invalid_suit, "A")
        }.to raise_error(ArgumentError, "Invalid suit")
      end
    end

    context ("with an invalid rank") do
      let(:invalid_rank) { "InvalidRank" }

      it "raises an ArgumentError" do
        expect {
          described_class.new("Hearts", invalid_rank)
        }.to raise_error(ArgumentError, "Invalid rank")
      end
    end
  end

  describe ("#face_card?") do
    subject(:card) { described_class.new("Hearts", rank) }

    context ("when the rank is a jack") do
      let(:rank) { "J" }

      it "returns true" do
        expect(card.face_card?).to be true
      end
    end

    context ("when the rank is a queen") do
      let(:rank) { "Q" }

      it "returns true" do
        expect(card.face_card?).to be true
      end
    end

    context ("when the rank is a king") do
      let(:rank) { "K" }

      it "returns true" do
        expect(card.face_card?).to be true
      end
    end

    context ("when the rank is not a face card") do
      let(:rank) { "A" }

      it "returns false" do
        expect(card.face_card?).to be false
      end
    end
  end

  describe ("#ace?") do
    subject(:card) { described_class.new(suit, rank) }

    let(:suit) { "Hearts" }

    context ("when the rank is an ace") do
      let(:rank) { "A" }

      it "returns true" do
        expect(card.ace?).to be true
      end
    end

    context ("when the rank is not an ace") do
      let(:rank) { "K" }

      it "returns false" do
        expect(card.ace?).to be false
      end
    end
  end

  describe ("#value") do
    shared_examples "a card with a value" do |rank, expected_value|
      subject(:card) { described_class.new("Hearts", rank) }

      it "returns #{expected_value} for #{rank}" do
        expect(card.value).to eq(expected_value)
      end
    end

    it_behaves_like "a card with a value", "A", 11

    it_behaves_like "a card with a value", "J", 10
    it_behaves_like "a card with a value", "Q", 10
    it_behaves_like "a card with a value", "K", 10

    it_behaves_like "a card with a value", "2", 2
    it_behaves_like "a card with a value", "3", 3
    it_behaves_like "a card with a value", "4", 4
    it_behaves_like "a card with a value", "5", 5
    it_behaves_like "a card with a value", "6", 6
    it_behaves_like "a card with a value", "7", 7
    it_behaves_like "a card with a value", "8", 8
    it_behaves_like "a card with a value", "9", 9
    it_behaves_like "a card with a value", "10", 10
  end

  describe ("#to_s") do
    shared_examples "a formatted card" do |suit, rank, expected_string|
      subject(:card) { described_class.new(suit, rank) }

      it "formats the card correctly" do
        expect(card.to_s).to eq(expected_string)
      end
    end

    it_behaves_like "a formatted card", "Hearts", "A", "A of Hearts"
    it_behaves_like "a formatted card", "Diamonds", "K", "K of Diamonds"
    it_behaves_like "a formatted card", "Clubs", "Q", "Q of Clubs"
    it_behaves_like "a formatted card", "Spades", "J", "J of Spades"
    it_behaves_like "a formatted card", "Hearts", "10", "10 of Hearts"
  end
end