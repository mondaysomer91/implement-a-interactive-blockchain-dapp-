#!/usr/bin/env ruby

# Project: Interactive Blockchain dApp Notifier
# Description: A Ruby script that integrates with a blockchain to notify users of events and updates.

# Dependencies
require 'rubygems'
require 'httparty'
require 'json'
require 'pushover'

# Configuration
BLOCKCHAIN_NODE_URL = 'https://example.com/blockchain/node'
PUSHOVER_API_TOKEN = 'your-pushover-api-token'
PUSHOVER_USER_KEY = 'your-pushover-user-key'

# Blockchain Node API class
class BlockchainNode
  def self.get_latest_block
    response = HTTParty.get(BLOCKCHAIN_NODE_URL + '/latest-block')
    JSON.parse(response.body)
  end

  def self.get_block_by_hash(hash)
    response = HTTParty.get(BLOCKCHAIN_NODE_URL + "/block/#{hash}")
    JSON.parse(response.body)
  end
end

# Pushover API class
class Pushover
  def self.send_notification(title, message)
    Pushover.notification(
      message: message,
      title: title,
      user: PUSHOVER_USER_KEY,
      token: PUSHOVER_API_TOKEN
    )
  end
end

# Main logic
class Notifier
  def self.run
    # Get the latest block from the blockchain node
    latest_block = BlockchainNode.get_latest_block

    # Check if the block has new transactions
    if latest_block['transactions'].any?
      # Iterate over the transactions and send notifications
      latest_block['transactions'].each do |tx|
        Pushover.send_notification(
          "New Transaction: #{tx['hash']}",
          "Transaction #{tx['hash']} has been confirmed."
        )
      end
    end
  end
end

# Run the notifier every 10 seconds
loop do
  Notifier.run
  sleep 10
end