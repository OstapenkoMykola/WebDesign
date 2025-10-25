class CreateHooks < ActiveRecord::Migration[8.1]
  def change
    create_table :hooks do |t|
      t.timestamps
    end
  end
end
