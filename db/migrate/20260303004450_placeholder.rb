class Placeholder < ActiveRecord::Migration[8.0]
  def change
    # This migration was applied earlier but the original file was removed.
    # Keeping this placeholder prevents "NO FILE" in db:migrate:status.
  end
end
