# frozen_string_literal: true

# Use Sidekiq for background jobs
Rails.application.config.active_job.queue_adapter = :sidekiq
