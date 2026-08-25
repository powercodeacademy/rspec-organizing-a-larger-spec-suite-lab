# frozen_string_literal: true

describe(Card) do
  subject(:card) { Card.new('Hearts', 'A') }

  shared_examples 'a face card' do
    it 'is a face card' do
      expect(card.face_card?).to be true
    end

    it 'has a value of 10' do
      expect(card.value).to eq(10)
    end
  end

  shared_examples 'not a face card' do
    it 'is not a face card' do
      expect(card.face_card?).to be false
    end
  end

  shared_examples 'an ace' do
    it 'is an ace' do
      expect(card.ace?).to be true
    end

    it 'has a value of 11' do
      expect(card.value).to eq(11)
    end
  end

  shared_examples 'not an ace' do
    it 'is not an ace' do
      expect(card.ace?).to be false
    end
  end

  describe('#initialize') do
    context 'with valid attributes' do
      it 'has the correct suit' do
        expect(card.suit).to eq('Hearts')
      end

      it 'has the correct rank' do
        expect(card.rank).to eq('A')
      end
    end

    context 'with another valid card' do
      let(:card) { Card.new('Diamonds', 'K') }

      it 'has the correct suit' do
        expect(card.suit).to eq('Diamonds')
      end

      it 'has the correct rank' do
        expect(card.rank).to eq('K')
      end
    end

    context 'with a numeric rank' do
      let(:card) { Card.new('Clubs', '10') }

      it 'has the correct suit' do
        expect(card.suit).to eq('Clubs')
      end

      it 'has the correct rank' do
        expect(card.rank).to eq('10')
      end
    end

    context 'with an invalid suit' do
      it 'raises an ArgumentError' do
        expect { Card.new('InvalidSuit', 'A') }.to raise_error(ArgumentError, 'Invalid suit')
      end
    end

    context 'with another invalid suit' do
      it 'raises an ArgumentError' do
        expect { Card.new('NotASuit', 'K') }.to raise_error(ArgumentError, 'Invalid suit')
      end
    end

    context 'with an invalid rank' do
      it 'raises an ArgumentError' do
        expect { Card.new('Hearts', 'InvalidRank') }.to raise_error(ArgumentError, 'Invalid rank')
      end
    end

    context 'with another invalid rank' do
      it 'raises an ArgumentError' do
        expect { Card.new('Spades', 'NotARank') }.to raise_error(ArgumentError, 'Invalid rank')
      end
    end
  end

  describe('#face_card?') do
    context 'when the card is a Jack' do
      let(:card) { Card.new('Hearts', 'J') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Queen' do
      let(:card) { Card.new('Diamonds', 'Q') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a King' do
      let(:card) { Card.new('Clubs', 'K') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Jack of Spades' do
      let(:card) { Card.new('Spades', 'J') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Queen of Hearts' do
      let(:card) { Card.new('Hearts', 'Q') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a King of Diamonds' do
      let(:card) { Card.new('Diamonds', 'K') }
      it_behaves_like 'a face card'
    end

    context 'when the card is an Ace' do
      let(:card) { Card.new('Hearts', 'A') }
      it_behaves_like 'not a face card'
    end

    context 'when the card is a 2' do
      let(:card) { Card.new('Diamonds', '2') }
      it_behaves_like 'not a face card'
    end

    context 'when the card is a 10' do
      let(:card) { Card.new('Clubs', '10') }
      it_behaves_like 'not a face card'
    end
  end

  describe('#ace?') do
    context 'when the card is the Ace of Hearts' do
      let(:card) { Card.new('Hearts', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Diamonds' do
      let(:card) { Card.new('Diamonds', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Clubs' do
      let(:card) { Card.new('Clubs', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Spades' do
      let(:card) { Card.new('Spades', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is a King' do
      let(:card) { Card.new('Hearts', 'K') }
      it_behaves_like 'not an ace'
    end

    context 'when the card is a Queen' do
      let(:card) { Card.new('Diamonds', 'Q') }
      it_behaves_like 'not an ace'
    end

    context 'when the card is a Jack' do
      let(:card) { Card.new('Clubs', 'J') }
      it_behaves_like 'not an ace'
    end

    context 'when the card is a 2' do
      let(:card) { Card.new('Spades', '2') }
      it_behaves_like 'not an ace'
    end
  end

  describe('#value') do
    context 'when the card is an Ace' do
      let(:card) { Card.new('Hearts', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Diamonds' do
      let(:card) { Card.new('Diamonds', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Clubs' do
      let(:card) { Card.new('Clubs', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is the Ace of Spades' do
      let(:card) { Card.new('Spades', 'A') }
      it_behaves_like 'an ace'
    end

    context 'when the card is a Jack' do
      let(:card) { Card.new('Hearts', 'J') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Queen' do
      let(:card) { Card.new('Diamonds', 'Q') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a King' do
      let(:card) { Card.new('Clubs', 'K') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Jack of Spades' do
      let(:card) { Card.new('Spades', 'J') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a Queen of Hearts' do
      let(:card) { Card.new('Hearts', 'Q') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a King of Diamonds' do
      let(:card) { Card.new('Diamonds', 'K') }
      it_behaves_like 'a face card'
    end

    context 'when the card is a 2' do
      let(:card) { Card.new('Hearts', '2') }
      it 'has a value of 2' do
        expect(card.value).to eq(2)
      end
    end

    context 'when the card is a 3' do
      let(:card) { Card.new('Diamonds', '3') }
      it 'has a value of 3' do
        expect(card.value).to eq(3)
      end
    end

    context 'when the card is a 4' do
      let(:card) { Card.new('Clubs', '4') }
      it 'has a value of 4' do
        expect(card.value).to eq(4)
      end
    end

    context 'when the card is a 5' do
      let(:card) { Card.new('Spades', '5') }
      it 'has a value of 5' do
        expect(card.value).to eq(5)
      end
    end

    context 'when the card is a 6' do
      let(:card) { Card.new('Hearts', '6') }
      it 'has a value of 6' do
        expect(card.value).to eq(6)
      end
    end

    context 'when the card is a 7' do
      let(:card) { Card.new('Diamonds', '7') }
      it 'has a value of 7' do
        expect(card.value).to eq(7)
      end
    end

    context 'when the card is a 8' do
      let(:card) { Card.new('Clubs', '8') }
      it 'has a value of 8' do
        expect(card.value).to eq(8)
      end
    end

    context 'when the card is a 9' do
      let(:card) { Card.new('Spades', '9') }
      it 'has a value of 9' do
        expect(card.value).to eq(9)
      end
    end

    context 'when the card is a 10' do
      let(:card) { Card.new('Hearts', '10') }
      it 'has a value of 10' do
        expect(card.value).to eq(10)
      end
    end
  end

  describe('#to_s') do
    shared_examples 'formats correctly' do |suit, rank, expected|
      let(:card) { Card.new(suit, rank) }

      it "returns #{expected}" do
        expect(card.to_s).to eq(expected)
      end
    end

    it_behaves_like 'formats correctly', 'Hearts', 'A', 'A of Hearts'
    it_behaves_like 'formats correctly', 'Diamonds', 'K', 'K of Diamonds'
    it_behaves_like 'formats correctly', 'Clubs', 'Q', 'Q of Clubs'
    it_behaves_like 'formats correctly', 'Spades', 'J', 'J of Spades'
    it_behaves_like 'formats correctly', 'Hearts', '10', '10 of Hearts'
    it_behaves_like 'formats correctly', 'Diamonds', '2', '2 of Diamonds'
    it_behaves_like 'formats correctly', 'Clubs', '3', '3 of Clubs'
    it_behaves_like 'formats correctly', 'Spades', '9', '9 of Spades'
  end
end
