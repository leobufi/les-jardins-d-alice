class CreateSiteSettings < ActiveRecord::Migration[7.0]
  def change
    create_table :site_settings do |t|
      t.boolean :paused, null: false, default: false
      t.text :message, default: "Les Jardins d'Alice font une pause. À très bientôt."

      t.timestamps
    end
  end
end
