class User < ApplicationRecord
    has_secure_password
    validates :password, presence: true, length: { minimum: 6 }
    #senha criptografada com o bcrypt
    validates :email, presence: true,
                      uniqueness: {case_sensitive:false},
                      format: {with:URI::MailTo::EMAIL_REGEXP}
    #validando o Email obrigatorio, unico e no formato correto
    has_many :materials
end
