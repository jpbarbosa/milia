require 'milia'
require 'rails'

module Milia
  class Railtie < Rails::Railtie
    initializer :milia_extend_base do
        ActiveRecord::Base.send(:include, Milia::Base)
        ActionController::Base.send(:include, Milia::Control)
    end

    # These controllers subclass Devise::* and live in the gem's app/controllers,
    # which is NOT on an autoload path (milia is a plain Railtie, not an Engine),
    # so they are required by hand. Defer to config.after_initialize: on Rails 7+
    # the framework/Devise autoload paths that resolve `Devise::RegistrationsController`
    # are only fully set up once every initializer has run.
    config.after_initialize do
        require File.dirname(__FILE__) + '/../../app/controllers/registrations_controller'
        require File.dirname(__FILE__) + '/../../app/controllers/sessions_controller'
        require File.dirname(__FILE__) + '/../../app/controllers/passwords_controller'
        require File.dirname(__FILE__) + '/../../app/controllers/confirmations_controller'
    end

    rake_tasks do
      load 'milia/tasks.rb'
    end
  end
end
