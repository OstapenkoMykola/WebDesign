class AddCoverDataToBooks < ActiveRecord::Migration[8.1]
  def change
    add_column :books, :cover_data, :string
  end
end
