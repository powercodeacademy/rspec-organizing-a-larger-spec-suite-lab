# frozen_string_literal: true

RSpec.describe Deck do
  subject(:deck) { described_class.new }

  let(:expected_suits) do
    ["Clubs", "Diamonds", "Hearts", "Spades"]
  end

  let(:expected_ranks) do
    ["2", "3", "4", "5", "6", "7", "8", "9", "10", "J", "Q", "K", "A"]
  end

  describe ("#initialize") do
    it "creates a deck with 52 cards" do
      expect(deck.size).to eq(52)
    end

    it "creates a deck that is not empty" do
      expect(deck.empty?).to be false
    end

    it "contains all four suits" do
      suits = deck.cards.map(&:suit).uniq.sort

      expect(suits).to eq(expected_suits)
    end

    it "contains all thirteen ranks" do
      ranks = deck.cards
                  .map(&:rank)
                  .uniq
                  .sort_by { |rank| Card::RANKS.index(rank) }

      expect(ranks).to eq(expected_ranks)
    end
  end

  describe ("#draw") do
    context ("when the deck has cards") do
      it "returns a Card" do
        expect(deck.draw).to be_a(Card)
      end

      it "reduces the deck size by one" do
        expect {
          deck.draw
        }.to change { deck.size }.by(-1)
      end
    end

    shared_examples "drawing cards reduces deck size" do |number_of_cards|
      it "reduces the size by #{number_of_cards}" do
        expect {
          number_of_cards.times { deck.draw }
        }.to change { deck.size }.by(-number_of_cards)
      end
    end

    context ("when drawing multiple cards") do
      it_behaves_like "drawing cards reduces deck size", 2
      it_behaves_like "drawing cards reduces deck size", 3
      it_behaves_like "drawing cards reduces deck size", 5
      it_behaves_like "drawing cards reduces deck size", 10
    end

    context ("when the deck is empty") do
      before do
        52.times { deck.draw }
      end

      it "reports that it is empty" do
        expect(deck.empty?).to be true
      end

      it "has a size of zero" do
        expect(deck.size).to eq(0)
      end

      it "returns nil when drawing" do
        expect(deck.draw).to be_nil
      end
    end
  end

  describe ("#shuffle!") do
    it "changes the order of the cards" do
      original_order = deck.cards.dup

      deck.shuffle!

      expect(deck.cards).not_to eq(original_order)
    end

    it "keeps the same deck size" do
      expect {
        deck.shuffle!
      }.not_to change { deck.size }
    end

    it "keeps all of the original cards" do
      original_cards = deck.cards.dup

      deck.shuffle!

      expect(
        deck.cards.sort_by(&:to_s)
      ).to eq(
        original_cards.sort_by(&:to_s)
      )
    end

    context ("after shuffling") do
      before do
        deck.shuffle!
      end

      it "can still draw a card" do
        expect(deck.draw).to be_a(Card)
      end

      it "reduces the size when drawing" do
        expect {
          deck.draw
        }.to change { deck.size }.by(-1)
      end
    end

    context ("when shuffled multiple times") do
      before do
        3.times { deck.shuffle! }
      end

      it "still contains 52 cards" do
        expect(deck.size).to eq(52)
      end
    end
  end

  describe ("drawing the entire deck") do
    let(:cards_drawn) do
      drawn = []

      while !deck.empty?
        drawn << deck.draw
      end

      drawn
    end

    it "draws exactly 52 cards" do
      expect(cards_drawn.length).to eq(52)
    end

    it "draws 52 unique cards" do
      expect(cards_drawn.uniq.length).to eq(52)
    end
  end

  describe ("deck composition") do
    shared_examples "contains thirteen cards of a suit" do |suit|
      it "contains 13 #{suit} cards" do
        cards = deck.cards.select do |card|
          card.suit == suit
        end

        expect(cards.length).to eq(13)
      end
    end

    it_behaves_like "contains thirteen cards of a suit", "Hearts"
    it_behaves_like "contains thirteen cards of a suit", "Diamonds"
    it_behaves_like "contains thirteen cards of a suit", "Clubs"
    it_behaves_like "contains thirteen cards of a suit", "Spades"
  end
end