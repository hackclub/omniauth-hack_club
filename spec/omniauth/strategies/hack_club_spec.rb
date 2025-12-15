# frozen_string_literal: true

require 'spec_helper'

RSpec.describe OmniAuth::Strategies::HackClub do
  let(:app) { ->(_env) { [200, {}, ['OK']] } }
  let(:strategy) { described_class.new(app, 'client_id', 'client_secret') }

  describe 'client_options' do
    subject { strategy.options.client_options }

    it 'has correct site' do
      expect(subject[:site]).to eq('https://auth.hackclub.com')
    end

    it 'has correct authorize_url' do
      expect(subject[:authorize_url]).to eq('/oauth/authorize')
    end

    it 'has correct token_url' do
      expect(subject[:token_url]).to eq('/oauth/token')
    end
  end

  describe 'info' do
    let(:raw_info) do
      {
        'identity' => {
          'id' => 'ident!abc123',
          'primary_email' => 'ada@example.com',
          'name' => 'Ada Lovelace',
          'first_name' => 'Ada',
          'last_name' => 'Lovelace',
          'slack_id' => 'U12345678',
          'verification_status' => 'verified'
        },
        'scopes' => ['email']
      }
    end

    before do
      allow(strategy).to receive(:raw_info).and_return(raw_info)
    end

    it 'returns the uid' do
      expect(strategy.uid).to eq('ident!abc123')
    end

    it 'returns the email' do
      expect(strategy.info[:email]).to eq('ada@example.com')
    end

    it 'returns the name' do
      expect(strategy.info[:name]).to eq('Ada Lovelace')
    end

    it 'returns the first_name' do
      expect(strategy.info[:first_name]).to eq('Ada')
    end

    it 'returns the last_name' do
      expect(strategy.info[:last_name]).to eq('Lovelace')
    end

    it 'returns the slack_id' do
      expect(strategy.info[:slack_id]).to eq('U12345678')
    end

    it 'returns the verification_status' do
      expect(strategy.info[:verification_status]).to eq('verified')
    end
  end
end
