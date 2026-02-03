class ChatsController < ApplicationController
  def index
    @chat = AI::Chat.new

    # Add a system message
    @chat.system("You are a helpful assistant. Keep responses brief.")

    # Add a user message
    @chat.user("What are the three primary colors? List them in a short sentence.")

    # Generate a response
    @chat.generate!

    # Add a follow-up to show conversation continuity
    @chat.user("Now name a famous painting that uses all three.")
    @chat.generate!
  end
end
