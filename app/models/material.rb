class Material < ApplicationRecord
  VALID_STATUS = %w[rascunho publicado arquivado]
  validates :status, presence:true
  validates :status, inclusion: {in: VALID_STATUS}
  validates :title, presence:true, length: {minimum: 3, maximum: 100}
  validates :description, length: {maximum:1000}, allow_blank:true
  belongs_to :author
  belongs_to :user
end
