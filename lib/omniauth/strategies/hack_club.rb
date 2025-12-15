# frozen_string_literal: true

require 'omniauth-oauth2'

module OmniAuth
  module Strategies
    class HackClub < OmniAuth::Strategies::OAuth2
      PRODUCTION_SITE = 'https://auth.hackclub.com'
      STAGING_SITE = 'https://hca.dinosaurbbq.org'

      option :name, 'hack_club'
      option :staging, false
      option :scope, 'email'

      option :client_options, {
        site: PRODUCTION_SITE,
        authorize_url: '/oauth/authorize',
        token_url: '/oauth/token'
      }

      option :authorize_options, %i[scope]

      def client
        options.client_options[:site] = options.staging ? STAGING_SITE : PRODUCTION_SITE
        super
      end

      uid { identity['id'] }

      info do
        {
          email: identity['primary_email'],
          name: identity['name'],
          first_name: identity['first_name'],
          last_name: identity['last_name'],
          slack_id: identity['slack_id'],
          verification_status: identity['verification_status']
        }.compact
      end

      extra do
        {
          raw_info: raw_info,
          scopes: raw_info['scopes']
        }
      end

      def raw_info
        @raw_info ||= access_token.get('/api/v1/me').parsed
      end

      def identity
        raw_info['identity'] || {}
      end

      def callback_url
        full_host + callback_path
      end
    end
  end
end
