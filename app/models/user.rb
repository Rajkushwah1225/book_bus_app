class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  # 👇 Replace enum with manual role management
  ROLES = { user: 0, admin: 1 }

  after_initialize :set_default_role, if: :new_record?

  def set_default_role
    self.role ||= ROLES[:user]
  end

  def admin?
    role == ROLES[:admin]
  end

  def user?
    role == ROLES[:user]
  end

  has_many :bookings, dependent: :destroy
end
