class Institution < Author
    validates :city, presence: true,
                       length: { minimum:2, maximum: 80}
    validates :name, length: { minimum:3, maximum: 120}
end
