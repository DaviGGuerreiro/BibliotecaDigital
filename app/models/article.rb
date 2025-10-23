class Article < Material
    validates :doi, presence:true, uniqueness: true, format: {with: /\A10\..+\/.+\z/}
end