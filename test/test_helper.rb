lib_path = File.expand_path('../../lib', __FILE__)
$LOAD_PATH.unshift(lib_path)

# Rails 6.x/7.0 reference ::Logger without requiring it, which breaks with concurrent-ruby >= 1.3.5.
require 'logger'

require 'minitest/autorun'
require 'minitest/spec'

require 'action_view/test_case'

require 'rails'
require 'carmen-rails'

Minitest::Spec.register_spec_type(/.*/, ActionView::TestCase)

# Fixture data (the fictional countries of Eastasia, Eurasia and Oceania) is copied from
# the spec_data directory of carmen 1.1.3: https://github.com/carmen-ruby/carmen
fixtures_path = File.expand_path('../fixtures/carmen', __FILE__)

Carmen.clear_data_paths
Carmen.append_data_path(fixtures_path + '/data')
Carmen.i18n_backend = Carmen::I18n::Simple.new(fixtures_path + '/locale')

class Minitest::Test
  def assert_equal_markup(expected, actual, message=nil)
    assert_equal(clean_markup(expected), clean_markup(actual), message)
  end

  private

  def clean_markup(markup)
    clean_whitespace(markup).gsub(/( [a-zA-Z_]*="[^"]*")+/) do |match|
      ' ' + match.strip!.split(' ').sort.join(' ')
    end
  end

  def clean_whitespace(markup)
    markup.
      gsub(/\s+/, ' ').    # cleanup whitespace
      gsub(/>\s/, '>').    # kill space after tags
      gsub(/\s</, '<').    # space before tags
      gsub(/\s\/>/, '/>'). # space inside self-closing tags
      strip
  end
end
