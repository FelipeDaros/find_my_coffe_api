class Store < ApplicationRecord
  has_many :ratings
  
  validates :name, :google_place_id, :longlat, presence: true
  validates :google_place_id, uniqueness: true

  scope :within_bounds, ->(longitude, latitude, distance_in_km = 5) {
    where("ST_Distance(longlat, ST_GeomFromText('POINT(? ?)', 4326)) <= ?", 
          longitude, latitude, distance_in_km * 1000)
  }

  def ratings_average
    return 0 if ratings.empty?

    ratings.average(:value).to_f.round(2)
  end
end