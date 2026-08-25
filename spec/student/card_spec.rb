# frozen_string_literal: true

RSpec.shared_examples "a face card" do
  it 'has a value of 10' do
    expect(subject.value).to eq(10)
  end

  it 'is not a 10 rank card' do
    expect(subject.rank).not_to eq('10')
  end
end

describe Card do
  subject(:card) { described_class.new(suit, rank) }

  describe 'identifying face cards' do
    context 'king' do
      let(:suit) { 'Hearts' }
      let(:rank) { 'K' }
      it_behaves_like 'a face card'
    end

    context 'queen' do
      let(:suit) { 'Clubs' }
      let(:rank) { 'Q' }
      it_behaves_like 'a face card'
    end

    context 'jack' do
      let(:suit) { 'Spades' }
      let(:rank) { 'J' }
      it_behaves_like 'a face card'
    end
  end

  describe 'creation' do
    context('with a valid suit and rank') do
      let(:suit) { 'Hearts' }
      let(:rank) { 'A' }

      it 'sets the suit' do
        expect(card.suit).to eq('Hearts')
      end

      it 'sets the rank' do
        expect(card.rank).to eq('A')
      end
    end

    context 'with an invalid suit' do
      let(:suit) { 'InvalidSuit' }
      let(:rank) { 'A' }

      it 'raises an ArgumentError' do
        expect { card }.to raise_error(ArgumentError, 'Invalid suit')
      end
    end

    context 'with an invalid rank' do
      let(:suit) { 'Hearts' }
      let(:rank) { 'InvalidRank' }

      it 'raises an ArgumentError' do
        expect { card }.to raise_error(ArgumentError, 'Invalid rank')
      end
    end
  end

  describe '#ace?' do
    %w[Hearts Diamonds Clubs Spades].each do |s|
      context "#{s} ace" do
        let(:suit) { s }
        let(:rank) { 'A' }
        it { expect(card.ace?).to be true }
      end
    end

    context 'a non-ace card' do
      let(:suit) { 'Hearts' }
      let(:rank) { 'K' }
      it { expect(card.ace?).to be false }
    end
  end

  describe '#value' do
    let(:suit) { 'Hearts' }

    {
      'A' => 11, 'K' => 10, 'Q' => 10, 'J' => 10, '10' => 10,
      '9' => 9, '8' => 8, '7' => 7, '6' => 6, '5' => 5,
      '4' => 4, '3' => 3, '2' => 2
    }.each do |r, expected|
      context "rank #{r}" do
        let(:rank) { r }
        it { expect(card.value).to eq(expected) }
      end
    end
  end

  describe '#to_s' do
    let(:suit) { 'Hearts' }
    let(:rank) { 'A' }

    it 'formats as "rank of suit"' do
      expect(card.to_s).to eq('A of Hearts')
    end
  end
end