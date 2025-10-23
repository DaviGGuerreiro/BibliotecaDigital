class Person < Author
    validates :birth_date, presence: true
    validates :birth_date, comparison: {less_than_or_equal_to: -> {Date.today}}, 
                                allow_nil: true
    validates :name, length: { minimum:3, maximum: 80}
end
