# frozen_string_literal: true
$LOAD_PATH.unshift File.dirname('./libraries')

require 'webmock/rspec'
require 'simplecov'
require 'codecov'

SimpleCov.start do
  add_filter '/spec/' # Ignore all testing files
end
# Codecov no longer accepts uploads without a token
SimpleCov.formatter = SimpleCov::Formatter::Codecov if ENV['CI'] == 'true' && ENV['CODECOV_TOKEN']
