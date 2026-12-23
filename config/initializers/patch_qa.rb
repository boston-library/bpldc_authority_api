# frozen_string_literal: true

# This patch is a stopgap to restore functionality for fetching labels for terms from Getty vocabs,
# in response to upstream changes in the data model returned by Getty APIs.
# It should be removed once https://github.com/samvera/questioning_authority/issues/426 is closed
require Qa::Engine.root.join(Rails.application.root, 'config', 'initializers', 'patch_qa')

class Qa::Authorities::Getty::AAT
  def find_url(id)
    "#{getty_vocab_url}/aat/#{id}.json"
  end
end

class Qa::Authorities::Getty::Ulan
  def find_url(id)
    "#{getty_vocab_url}/ulan/#{id}.json"
  end

  def getty_vocab_url
    @getty_vocab_url ||= (Qa.config.linked_data_authority_configs.dig(:GETTY_AAC, :search, :urls, :getty_vocab_url) || 'https://vocab.getty.edu')
  end
end
