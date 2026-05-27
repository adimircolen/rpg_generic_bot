class AuditLog < ApplicationRecord
  belongs_to :community
  belongs_to :actor_user, class_name: "User"

  validates :action, presence: true
  validates :entity_type, presence: true
  validates :entity_id, presence: true
end
