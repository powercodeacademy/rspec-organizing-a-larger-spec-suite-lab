# frozen_string_literal: true

describe Deck do
  subject(:deck) { Deck.new }

  shared_examples 'a full deck' do
    it 'has 52 cards' do
      expect(deck.size).to eq(52)
    end

    it 'is not empty' do
      expect(deck.empty?).to be false
    end

    it 'has all four suits' do
      suits = deck.cards.map(&:suit).uniq.sort
      expect(suits).to eq(['Clubs', 'Diamonds', 'Hearts', 'Spades'])
    end

    it 'has all thirteen ranks' do
      ranks = deck.cards.map(&:rank).uniq.sort_by { |rank| Card::RANKS.index(rank) }

      expect(ranks).to eq(
        ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A']
      )
    end
  end

  context('when newly created') do
    it_behaves_like 'a full deck'

    it 'has 13 hearts' do
      hearts = deck.cards.select { |card| card.suit == 'Hearts' }
      expect(hearts.length).to eq(13)
    end

    it 'has 13 diamonds' do
      diamonds = deck.cards.select { |card| card.suit == 'Diamonds' }
      expect(diamonds.length).to eq(13)
    end

    it 'has 13 clubs' do
      clubs = deck.cards.select { |card| card.suit == 'Clubs' }
      expect(clubs.length).to eq(13)
    end

    it 'has 13 spades' do
      spades = deck.cards.select { |card| card.suit == 'Spades' }
      expect(spades.length).to eq(13)
    end
  end

  describe '#draw' do
    context('when the deck has cards') do
      it 'returns a Card' do
        expect(deck.draw).to be_a(Card)
      end

      it 'reduces the size by 1' do
        original_size = deck.size
        deck.draw

        expect(deck.size).to eq(original_size - 1)
      end

      it 'reduces the size by 2 after drawing twice' do
        original_size = deck.size

        2.times { deck.draw }

        expect(deck.size).to eq(original_size - 2)
      end

      it 'reduces the size by 3 after drawing three times' do
        original_size = deck.size

        3.times { deck.draw }

        expect(deck.size).to eq(original_size - 3)
      end

      it 'reduces the size by 5 after drawing five times' do
        original_size = deck.size

        5.times { deck.draw }

        expect(deck.size).to eq(original_size - 5)
      end

      it 'reduces the size by 10 after drawing ten times' do
        original_size = deck.size

        10.times { deck.draw }

        expect(deck.size).to eq(original_size - 10)
      end
    end

    context('when all cards have been drawn') do
      before do
        52.times { deck.draw }
      end

      it 'is empty' do
        expect(deck.empty?).to be true
      end

      it 'has a size of 0' do
        expect(deck.size).to eq(0)
      end

      it 'returns nil when drawing again' do
        expect(deck.draw).to be_nil
      end
    end

    context('when drawing the entire deck') do
      let(:cards_drawn) do
        drawn = []

        drawn << deck.draw until deck.empty?

        drawn
      end

      it 'draws 52 cards' do
        expect(cards_drawn.length).to eq(52)
      end

      it 'draws 52 unique cards' do
        expect(cards_drawn.uniq.length).to eq(52)
      end
    end
  end

  describe '#shuffle!' do
    it 'changes the order of the cards' do
      original_order = deck.cards.dup

      deck.shuffle!

      expect(deck.cards).not_to eq(original_order)
    end

    it 'maintains the deck size' do
      original_size = deck.size

      deck.shuffle!

      expect(deck.size).to eq(original_size)
    end

    it 'keeps all of the same cards' do
      original_cards = deck.cards.dup

      deck.shuffle!

      expect(deck.cards.sort_by(&:to_s)).to eq(
        original_cards.sort_by(&:to_s)
      )
    end

    context('after shuffling') do
      before do
        deck.shuffle!
      end

      it 'can still draw a card' do
        expect(deck.draw).to be_a(Card)
      end

      it 'reduces the deck size when drawing' do
        original_size = deck.size

        deck.draw

        expect(deck.size).to eq(original_size - 1)
      end
    end

    context('when shuffled multiple times') do
      before do
        3.times { deck.shuffle! }
      end

      it 'still has 52 cards' do
        expect(deck.size).to eq(52)
      end
    end
  end
end