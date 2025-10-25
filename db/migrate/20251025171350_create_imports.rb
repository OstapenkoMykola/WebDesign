class CreateImports < ActiveRecord::Migration[8.1]
  def change
    create_table :imports do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :total_processed
      t.integer :total_created
      t.integer :total_skipped
      t.float :duration

      t.timestamps
    end
  end
end
