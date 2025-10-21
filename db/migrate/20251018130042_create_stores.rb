class CreateStores < ActiveRecord::Migration[8.0]
  def change
    enable_extension 'postgis' unless extension_enabled?('postgis')
    
    create_table :stores do |t|
      t.string :name
      t.string :address
      t.string :google_place_id
      t.st_point :longlat, geographic: true

      t.timestamps
    end

    add_index :stores, :longlat, using: :gist
  end
end
