# frozen_string_literal: true

describe(Deck) do
  let(:deck) { Deck.new }

  describe "a new deck" do
    it "has 52 cards" do
      expect(deck.size).to eq(52)
    end

    it "is not empty" do
      expect(deck.empty?).to be false
    end

    it "contains all four suits" do
      suits = deck.cards.map(&:suit).uniq.sort
      expect(suits).to eq(['Clubs', 'Diamonds', 'Hearts', 'Spades'])
    end

    it "contains all thirteen ranks" do
      ranks = deck.cards.map(&:rank).uniq.sort_by { |rank| Card::RANKS.index(rank) }
      expect(ranks).to eq(Card::RANKS)
    end

    %w[Hearts Diamonds Clubs Spades].each do |suit|
      it "has 13 #{suit} cards" do
        expect(deck.cards.count { |card| card.suit == suit }).to eq(13)
      end
    end
  end

  shared_examples "reduces the deck size" do |draw_count|
    context "after drawing #{draw_count} card(s)" do
      it "reduces the deck size by #{draw_count}" do
        original_size = deck.size
        draw_count.times { deck.draw }
        expect(deck.size).to eq(original_size - draw_count)
      end
    end
  end

  describe "#draw" do
    it "returns a Card" do
      expect(deck.draw).to be_a(Card)
    end

    it_behaves_like "reduces the deck size", 1
    it_behaves_like "reduces the deck size", 2
    it_behaves_like "reduces the deck size", 5
    it_behaves_like "reduces the deck size", 10

    it "draws exactly 52 unique cards from a full deck" do
      cards_drawn = []
      cards_drawn << deck.draw until deck.empty?
      expect(cards_drawn.length).to eq(52)
      expect(cards_drawn.uniq.length).to eq(52)
    end

    context "when the deck is empty" do
      before { 52.times { deck.draw } }

      it "has a size of 0" do
        expect(deck.size).to eq(0)
      end

      it "is empty" do
        expect(deck.empty?).to be true
      end

      it "returns nil when drawing" do
        expect(deck.draw).to be_nil
      end
    end
  end

  describe "#shuffle!" do
    it "changes the card order" do
      original_order = deck.cards.dup
      deck.shuffle!
      expect(deck.cards).not_to eq(original_order)
    end

    it "keeps the same number of cards" do
      original_size = deck.size
      deck.shuffle!
      expect(deck.size).to eq(original_size)
    end

    it "keeps all the same cards" do
      original_cards = deck.cards.dup
      deck.shuffle!
      expect(deck.cards.sort_by(&:to_s)).to eq(original_cards.sort_by(&:to_s))
    end

    it "still allows drawing afterward" do
      deck.shuffle!
      expect(deck.draw).to be_a(Card)
    end

    it "keeps the size correct after multiple shuffles" do
      3.times { deck.shuffle! }
      expect(deck.size).to eq(52)
    end
  end
end