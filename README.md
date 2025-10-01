# RubikoFooter

A Rails gem that provides a `rubiko_footer` helper method for your views.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'rubiko_footer', github: 'yourusername/rubiko_footer'
```

Then execute:

```bash
bundle install
```

## Usage

In your Rails views (ERB):

```erb
<%= rubiko_footer %>
```

You can also pass custom CSS classes:

```erb
<%= rubiko_footer(class: 'my-custom-class') %>
```

## Customization

The helper generates a footer with the following structure:

```html
<footer class="rubiko-footer">
  <div class="rubiko-footer-content">
    <p>© 2025 Rubiko. All rights reserved.</p>
  </div>
</footer>
```

You can style it by adding CSS for the `.rubiko-footer` and `.rubiko-footer-content` classes.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
