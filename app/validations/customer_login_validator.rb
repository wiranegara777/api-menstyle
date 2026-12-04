class CustomerLoginValidator
    include ActiveModel::Validations

    attr_accessor :email,
                  :password

    validates :email, :password, presence: true
    validates :email, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email" }

    validate :email_password_valid, if: -> { email.present? && password.present? }

    def initialize(attributes)
        @email = attributes[:email]
        @password = attributes[:password]
    end

    private

    def email_password_valid
      customer = Customer.find_by(email: email)

      errors.add(:email, "There is no customer registered with email #{email}") if customer.nil?
      
      errors.add(:password, 'Wrong password') unless customer&.authenticate(password)
    end
end
