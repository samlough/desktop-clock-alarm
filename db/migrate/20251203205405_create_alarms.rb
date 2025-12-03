class CreateAlarms < ActiveRecord::Migration[8.0]
  def change
    create_table :alarms do |t|
      t.time :time
      t.string :label
      t.boolean :enabled

      t.timestamps
    end
  end
end
