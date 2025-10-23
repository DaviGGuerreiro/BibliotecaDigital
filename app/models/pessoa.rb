class Pessoa < Autor
    validates: data_nascimento, presence: true
    validates: data_nascimento, comparison: {less_than_or_equal_to: -> {Date.today}}, 
                                allow_nil: true
    validates: nome, length: { minimum:3, maximum: 80}
end
