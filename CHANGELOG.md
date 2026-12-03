### 2.0.0

Breaking Changes

* Requires Rails 7.0 or later. Support for Rails 3 through 6 has been removed.
* Requires Ruby 3.3 or later.
* Requires carmen 1.1 (previously 1.0).
* A required select (`required: true`) with `include_blank: false` now raises
  `ArgumentError`, as Rails' own `select` does.
* Passing `selected: nil` now selects nothing, as with Rails' own `select`.
  Previously it fell back to the attribute's current value.

Enhancements

* Supports Rails 7.0, 7.1, 7.2, 8.0 and 8.1.
* `country_select_tag` accepts an `html_options` hash as its fourth argument.

Bug Fixes

* `country_select` and `subregion_select` now pre-select the attribute's current
  value on Rails 5.2 and later.

Development

* The tests run against every supported Rails version using Appraisal, and no
  longer need a local copy of carmen. See "Running the tests" in the README.

### 1.0.1

* Rails 4 compatibility.

### 1.0.0

Updates

* Push from beta to 1.0.0 final.  

### 1.0.0.beta 3

Bug Fixes

* Removed some 1.9 syntax taht prevented the gem from running on Ruby 1.8

Enhancements

* Region select options are now sorted (lukast-akra)

API Changes

* region_options_for_select now takes priority region codes in an options hash
  under the key 'priority'.
* The API for region_options_for_select now expects a collection of Carmen::Regions
  as its second argument instead of a parent region. This makes it simple to provide
  a custom collection of regions to build a select from.
