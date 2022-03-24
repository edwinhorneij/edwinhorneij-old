class User < ApplicationRecord

  rolify

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  after_create :assign_default_role

  def assign_default_role
    self.add_role(:new_user) if self.roles.blank?
  end

  def administrator
    self.has_role? :administrator
  end

  def administrator=(val)
    if val
      self.add_role :administrator
    else
      self.remove_role :administrator
    end
  end

end
