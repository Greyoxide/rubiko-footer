module RubikoFooter
  class Railtie < ::Rails::Railtie
    initializer "rubiko_footer.view_helpers" do
      ActiveSupport.on_load(:action_view) do
        include RubikoFooter::ViewHelpers
      end
    end
  end
end
