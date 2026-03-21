# frozen_string_literal: true

class CreateGalleryPhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :gallery_photos do |t|
      t.string :title
      t.text :caption

      t.timestamps
    end
  end
end
