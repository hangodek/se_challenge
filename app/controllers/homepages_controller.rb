class HomepagesController < ApplicationController
    def index
        @exercises = Exercise.all
    end
end
