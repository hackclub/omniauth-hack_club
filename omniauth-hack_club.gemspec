# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'omniauth-hack_club/version'

Gem::Specification.new do |spec|
  spec.name = 'omniauth-hack_club'
  spec.version = OmniAuth::HackClub::VERSION
  spec.authors = ['Nora']
  spec.email = ['auth@hackclub.com']

  spec.summary = 'OmniAuth strategy for Hack Club Auth'
  spec.description = 'An OmniAuth strategy for authenticating with Hack Club Auth using OAuth2.'
  spec.homepage = 'https://github.com/24c02/omniauth-hack_club'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 2.7.0'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.glob('lib/**/*') + %w[LICENSE.md README.md CHANGELOG.md]
  spec.require_paths = ['lib']

  spec.add_dependency 'omniauth-oauth2', '~> 1.8'
end
