class Video < Material
    validates :duration, presence: true, numericality: {only_integer:true ,greater_than:0}
end