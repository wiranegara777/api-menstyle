class CustomerCreateValidator
    include ActiveModel::Validations

    attr_accessor :name,
                  :email,
                  :phone,
                  :password

    validates :name,
      presence: true,
      length: { minimum: 3 }
    
    # Phone number (format: 0821xxxx9393)
    validates :phone,
      presence: true,
      format: { with: /\A0\d{11,12}\z/, message: "must be 12-13 digits starting with 0" }

    validates :email,
      presence: true,
      format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email" }

    validates :password,
      presence: true,
      length: { minimum: 8, maximum: 128 }

    validate :email_unique, if: -> { email.present? }
    validate :phone_unique, if: -> { phone.present? }

    def initialize(attributes)
        @name  = attributes[:name]
        @email = attributes[:email]
        @phone = attributes[:phone]
        @password = attributes[:password]
    end

    private

    def email_unique
      customer = Customer.find_by(email: email)

      errors.add(:email, 'email already used') if customer.present?
    end

    def phone_unique
      customer = Customer.find_by(phone: phone)

      errors.add(:phone, 'phone already used') if customer.present?
    end
end
