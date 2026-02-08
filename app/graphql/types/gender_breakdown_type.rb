module Types
  class GenderBreakdownType < Types::BaseObject
    description "Gender distribution of users"

    field :male, Int, null: false
    field :female, Int, null: false
    field :other, Int, null: false
  end
end
