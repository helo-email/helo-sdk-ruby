# frozen_string_literal: true

module Helo
  class ActivityEvent
    include Helo::Core::Model

    api_attribute :event_id, :string, key: "eventId"
    api_attribute :message_id, :string, key: "messageId"
    api_attribute :channel_id, :string, key: "channelId"
    api_attribute :mail_type, :string, key: "mailType"
    api_attribute :mail_source, :string, key: "mailSource"
    api_attribute :event_type, :string, key: "eventType"
    api_attribute :timestamp, :datetime, key: "timestamp"
    api_attribute :subject, :string, key: "subject"
    api_attribute :recipients, key: "recipients"
    api_attribute :tags, key: "tags"
    api_attribute :metadata, key: "metadata"
    api_attribute :details, key: "details"
  end
end
