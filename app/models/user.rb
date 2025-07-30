class User < ApplicationRecord
  validates :username, 
            presence: true,
            uniqueness: {case_sensitive: false}, 
            length: {minimum: 3, maximum: 25}
  validates :email, 
            presence: true, 
            uniqueness: {case_sensitive: false}, 
            format: { with: URI::MailTo::EMAIL_REGEXP }

  has_many :articles
  before_save {self.email = email.downcase}       
end
