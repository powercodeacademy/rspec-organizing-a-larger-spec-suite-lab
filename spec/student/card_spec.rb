# frozen_string_literal: true

describe(Card) do
  describe "creation" do
    context "with a valid suit and rank" do
      let(:card) { Card.new('Hearts', 'A') }

      it "sets the suit" do
        expect(card.suit).to eq('Hearts')
      end

      it "sets the rank" do
        expect(card.rank).to eq('A')
      end
    end

    context "with an invalid suit" do
      it "raises an ArgumentError" do
        expect { Card.new('InvalidSuit', 'A') }.to raise_error(ArgumentError, 'Invalid suit')
      end
    end

    context "with an invalid rank" do
      it "raises an ArgumentError" do
        expect { Card.new('Hearts', 'InvalidRank') }.to raise_error(ArgumentError, 'Invalid rank')
      end
    end
  end

  shared_examples "a face card" do |suit, rank|
    context "#{rank} of #{suit}" do
      subject(:card) { Card.new(suit, rank) }

      it "is identified as a face card" do
        expect(card.face_card?).to be true
      end

      it "is not an ace" do
        expect(card.ace?).to be false
      end

      it "has a value of 10" do
        expect(card.value).to eq(10)
      end
    end
  end

  shared_examples "an ace" do |suit|
    context "ace of #{suit}" do
      subject(:card) { Card.new(suit, 'A') }

      it "is identified as an ace" do
        expect(card.ace?).to be true
      end

      it "is not a face card" do
        expect(card.face_card?).to be false
      end

      it "has a value of 11" do
        expect(card.value).to eq(11)
      end
    end
  end

  shared_examples "a number card" do |suit, rank|
    context "#{rank} of #{suit}" do
      subject(:card) { Card.new(suit, rank) }

      it "is not a face card" do
        expect(card.face_card?).to be false
      end

      it "is not an ace" do
        expect(card.ace?).to be false
      end

      it "has a value equal to its rank" do
        expect(card.value).to eq(rank.to_i)
      end
    end
  end

  describe "#face_card? and #value" do
    it_behaves_like "a face card", 'Hearts', 'J'
    it_behaves_like "a face card", 'Diamonds', 'Q'
    it_behaves_like "a face card", 'Clubs', 'K'
  end

  describe "#ace? and #value" do
    it_behaves_like "an ace", 'Hearts'
    it_behaves_like "an ace", 'Diamonds'
    it_behaves_like "an ace", 'Clubs'
    it_behaves_like "an ace", 'Spades'
  end

  describe "number cards" do
    it_behaves_like "a number card", 'Hearts', '2'
    it_behaves_like "a number card", 'Diamonds', '7'
    it_behaves_like "a number card", 'Clubs', '10'
  end

  describe "#to_s" do
    it "formats an ace correctly" do
      card = Card.new('Hearts', 'A')
      expect(card.to_s).to eq('A of Hearts')
    end

    it "formats a face card correctly" do
      card = Card.new('Diamonds', 'K')
      expect(card.to_s).to eq('K of Diamonds')
    end

    it "formats a numbered card correctly" do
      card = Card.new('Clubs', '3')
      expect(card.to_s).to eq('3 of Clubs')
    end
  end
end