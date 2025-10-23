class Instituicao < Autor
    validates: cidade, presence: true,
                       length: { minimum:2, maximum: 80}
    validates: nome, length: { minimum:3, maximum: 120}
end
