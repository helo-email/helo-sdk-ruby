# frozen_string_literal: true

module Helo
  class UnsubscribeMode
    HELO = "helo"
    DELEGATED = "delegated"
    EXTERNAL = "external"

    def self.all
      [HELO, DELEGATED, EXTERNAL].freeze
    end
  end
end
