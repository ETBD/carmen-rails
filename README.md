# carmen-rails

carmen-rails adds country and subregion (state, province and so on) select
helpers to Rails forms. It uses [Carmen](https://github.com/carmen-ruby/carmen)
as its source of geographic data.

## Requirements

- Ruby 3.3 or later
- Rails 7.0 or later

## Installation

The latest carmen-rails release on RubyGems is 1.0.1, from 2014, which was
written for Rails 3 and 4. Install this version from git instead:

```ruby
gem "carmen-rails", git: 'https://github.com/ETBD/carmen-rails.git'
```

## Usage

### Countries

```erb
<%= form_with(model: @order) do |f| %>
  <%= f.label :country_code %>
  <%= f.country_select :country_code, { priority: %w(US CA), prompt: "Please select a country" } %>
<% end %>
```

The select uses Carmen's country codes as option values and pre-selects the
attribute's current value. It works the same way with `form_for` and
`fields_for`.

These options go in the first hash:

- `priority`: codes of regions to list first, above a divider.
- `prompt`: text for a blank first option, shown when no value is selected.
- `selected`: a code to select instead of the attribute's current value.

HTML attributes go in a second hash:

```erb
<%= f.country_select :country_code, { priority: %w(US CA) }, { class: "form-select" } %>
```

### Subregions

```erb
<%= f.subregion_select :state_code, "US" %>
```

The second argument is the parent region whose subregions are listed. It can be
a country code, a `Carmen::Region`, or an array of codes that starts with a
country and walks down through its subregions. For example, `%w(GB ENG)` lists
the subregions of England. `subregion_select` takes the same options as
`country_select`.

### Without a form builder

`country_select_tag` and `subregion_select_tag` take a field name and the
selected value:

```erb
<%= country_select_tag :country_code, @country_code, priority: %w(US CA) %>
<%= subregion_select_tag :state_code, @state_code, "US" %>
```

### SimpleForm

Call the helper inside an input block:

```erb
<%= simple_form_for @user do |f| %>
  <%= f.input :country_code do %>
    <%= f.country_select :country_code, { prompt: "Country" } %>
  <% end %>
<% end %>
```

### Showing only some countries or regions

Write a helper that returns the regions you want:

```ruby
def us_and_canada
  Carmen::Country.all.select { |c| %w(US CA).include?(c.code) }
end
```

Then build the options with `region_options_for_select`:

```erb
<%= f.select :country_code, region_options_for_select(us_and_canada, f.object.country_code) %>
```

Pass the current value as the second argument; otherwise the saved value isn't
selected. `region_options_for_select` also takes the `priority` and `prompt`
options.

Every helper is documented in
[form_helper.rb](lib/carmen/rails/action_view/form_helper.rb).

## Configuration

When Rails loads carmen-rails, it changes two things about your app's
[I18n](https://guides.rubyonrails.org/i18n.html) setup:

- Carmen looks up names through Rails' I18n instead of its own, so names follow
  `I18n.locale`. Carmen's locale files are added to `config.i18n.load_path`.
- I18n fallbacks are turned on for the whole app (`config.i18n.fallbacks = true`),
  so any missing translation, including your own, falls back to the default
  locale.

Because Carmen uses Rails' I18n, configure translations through Rails rather
than Carmen. For example, to add your own locale files, add their paths in
`config/application.rb`:

```ruby
config.i18n.load_path += Dir[Rails.root.join("my", "locales", "*.{rb,yml}").to_s]
```

## Running the tests

The tests run against every Rails version listed in `Appraisals`. They use
[Appraisal](https://github.com/thoughtbot/appraisal), which keeps one gemfile
per Rails version in `gemfiles/`. Use Ruby 3.3, which runs all of them.

Install the dependencies:

```sh
bundle install
bundle exec appraisal install
```

Then run the tests:

```sh
bundle exec appraisal rake test             # every Rails version
bundle exec appraisal rails-8.1 rake test   # one Rails version
bundle exec rake test                       # newest Rails only
```

To run a single test, add `TESTOPTS="-n test_basic_country_select"`.

To add or drop a Rails version, edit `Appraisals`, then regenerate the
gemfiles. `appraisal install` doesn't delete gemfiles for versions you've
removed, so run `clean` first:

```sh
bundle exec appraisal clean
bundle exec appraisal install
```

The tests use fixture data from Carmen's own test suite, in
`test/fixtures/carmen`. It describes the fictional countries Eastasia, Eurasia
and Oceania, so write expected values in terms of those rather than real
countries.
