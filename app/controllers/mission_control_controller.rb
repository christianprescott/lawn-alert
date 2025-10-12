class MissionControlController < ApplicationController
  # Disable CSRF so requests can be made from curl
  skip_before_action :verify_authenticity_token
end
