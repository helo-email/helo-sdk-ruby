# frozen_string_literal: true

module Helo
  class TemplateMode
    LIQUID = "liquid"
    SIMPLE = "simple"
    NONE = "none"

    def self.all
      [LIQUID, SIMPLE, NONE].freeze
    end
  end
end
