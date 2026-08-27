# frozen_string_literal: true

describe Card do
  subject(:card) { Card.new(suit, rank) }

  let(:suit) { 'Hearts' }
  let(:rank) { 'A' }

  shared_examples 'a face card' do
    it 'is a face card' do
      expect(card.face_card?).to be true
    end

    it 'has a value of 10' do
      expect(card.value).to eq(10)
    end
  end

  context('with a valid suit and rank') do
    it 'stores the suit' do
      expect(card.suit).to eq('Hearts')
    end

    it 'stores the rank' do
      expect(card.rank).to eq('A')
    end
  end

  context('with another valid suit and rank') do
    let(:suit) { 'Diamonds' }
    let(:rank) { 'K' }

    it 'stores the suit' do
      expect(card.suit).to eq('Diamonds')
    end

    it 'stores the rank' do
      expect(card.rank).to eq('K')
    end
  end

  context('with an invalid suit') do
    let(:suit) { 'InvalidSuit' }

    it 'raises an ArgumentError' do
      expect { card }.to raise_error(ArgumentError, 'Invalid suit')
    end
  end

  context('with an invalid rank') do
    let(:rank) { 'InvalidRank' }

    it 'raises an ArgumentError' do
      expect { card }.to raise_error(ArgumentError, 'Invalid rank')
    end
  end

  describe '#face_card?' do
    context('when the rank is J') do
      let(:rank) { 'J' }

      it_behaves_like 'a face card'
    end

    context('when the rank is Q') do
      let(:rank) { 'Q' }

      it_behaves_like 'a face card'
    end

    context('when the rank is K') do
      let(:rank) { 'K' }

      it_behaves_like 'a face card'
    end

    context('when the rank is not a face card') do
      let(:rank) { '10' }

      it 'is not a face card' do
        expect(card.face_card?).to be false
      end
    end
  end

  describe '#ace?' do
    context('when the rank is A') do
      it 'is an ace' do
        expect(card.ace?).to be true
      end
    end

    context('when the rank is not A') do
      let(:rank) { '10' }

      it 'is not an ace' do
        expect(card.ace?).to be false
      end
    end
  end

  describe '#value' do
    context('when the card is an ace') do
      it 'has a value of 11' do
        expect(card.value).to eq(11)
      end
    end

    context('when the card is a numbered card') do
      let(:rank) { '7' }

      it 'has its numeric rank as its value' do
        expect(card.value).to eq(7)
      end
    end
  end

  describe '#to_s' do
    it 'returns the rank and suit' do
      expect(card.to_s).to eq('A of Hearts')
    end
  end
end