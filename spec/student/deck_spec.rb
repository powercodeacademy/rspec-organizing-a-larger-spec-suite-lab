# frozen_string_literal: true

describe(Deck) do
  subject(:deck) { Deck.new }

  shared_examples 'a full deck' do
    it 'has 52 cards' do
      expect(deck.size).to eq(52)
    end

    it 'is not empty' do
      expect(deck.empty?).to be false
    end
  end

  shared_examples 'has 13 cards of suit' do |suit|
    it "has 13 #{suit} cards" do
      suit_cards = deck.cards.select { |card| card.suit == suit }
      expect(suit_cards.length).to eq(13)
    end
  end

  describe('#initialize') do
    context 'when a new deck is created' do
      it_behaves_like 'a full deck'

      it 'contains all four suits' do
        suits = deck.cards.map(&:suit).uniq.sort
        expect(suits).to eq(['Clubs', 'Diamonds', 'Hearts', 'Spades'])
      end

      it 'contains all thirteen ranks' do
        ranks = deck.cards.map(&:rank).uniq.sort_by { |rank| Card::RANKS.index(rank) }
        expect(ranks).to eq(['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A'])
      end
    end

    context 'when checking suits' do
      it_behaves_like 'has 13 cards of suit', 'Hearts'
      it_behaves_like 'has 13 cards of suit', 'Diamonds'
      it_behaves_like 'has 13 cards of suit', 'Clubs'
      it_behaves_like 'has 13 cards of suit', 'Spades'
    end
  end

  describe('#draw') do
    context 'when drawing one card' do
      it 'returns a Card' do
        expect(deck.draw).to be_a(Card)
      end

      it 'reduces the deck size by 1' do
        original_size = deck.size
        deck.draw
        expect(deck.size).to eq(original_size - 1)
      end
    end

    context 'when drawing multiple cards' do
      it 'reduces the deck size by 2 after drawing twice' do
        original_size = deck.size
        2.times { deck.draw }
        expect(deck.size).to eq(original_size - 2)
      end

      it 'reduces the deck size by 3 after drawing three times' do
        original_size = deck.size
        3.times { deck.draw }
        expect(deck.size).to eq(original_size - 3)
      end

      it 'reduces the deck size by 5 after drawing five times' do
        original_size = deck.size
        5.times { deck.draw }
        expect(deck.size).to eq(original_size - 5)
      end

      it 'reduces the deck size by 10 after drawing ten times' do
        original_size = deck.size
        10.times { deck.draw }
        expect(deck.size).to eq(original_size - 10)
      end
    end

    context 'when drawing all cards' do
      let(:empty_deck) do
        d = Deck.new
        52.times { d.draw }
        d
      end

      it 'empties the deck' do
        expect(empty_deck.empty?).to be true
      end

      it 'leaves the deck with size 0' do
        expect(empty_deck.size).to eq(0)
      end

      it 'returns nil when drawing from the empty deck' do
        expect(empty_deck.draw).to be_nil
      end

      it 'draws exactly 52 unique cards when emptied' do
        drawn = []
        drawn << deck.draw until deck.empty?
        expect(drawn.length).to eq(52)
        expect(drawn.uniq.length).to eq(52)
      end
    end
  end

  describe('#shuffle!') do
    context 'when shuffling a full deck' do
      it 'changes the order of cards' do
        original_order = deck.cards.dup
        deck.shuffle!
        expect(deck.cards).not_to eq(original_order)
      end

      it 'maintains the deck size' do
        original_size = deck.size
        deck.shuffle!
        expect(deck.size).to eq(original_size)
      end

      it 'keeps all cards in the deck' do
        original_cards = deck.cards.dup
        deck.shuffle!
        expect(deck.cards.sort_by(&:to_s)).to eq(original_cards.sort_by(&:to_s))
      end
    end

    context 'when shuffling multiple times' do
      it 'maintains the deck size' do
        3.times { deck.shuffle! }
        expect(deck.size).to eq(52)
      end
    end

    context 'when drawing from a shuffled deck' do
      let(:shuffled_deck) do
        d = Deck.new
        d.shuffle!
        d
      end

      it 'returns a Card' do
        expect(shuffled_deck.draw).to be_a(Card)
      end

      it 'reduces the deck size by 1' do
        original_size = shuffled_deck.size
        shuffled_deck.draw
        expect(shuffled_deck.size).to eq(original_size - 1)
      end
    end
  end
end
