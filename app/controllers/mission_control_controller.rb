class MissionControlController < ApplicationController
  # Disable CSRF so HTTP requests can be made from scheduled-job-trigger
  skip_before_action :verify_authenticity_token
end
