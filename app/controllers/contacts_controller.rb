class ContactsController < BaseController

  def new
    @contact = Contact.new
  end

  def create

    captcha_validated, captcha_response = verify_hcaptcha

    if captcha_validated

      @contact = Contact.new(contact_params)
      if @contact.save
        ContactMailer.with(contact: @contact).new_email.deliver_later
        flash[:notice] = 'Message submitted. Thank you.'
        redirect_to new_contact_path
      else
        render :new, status: :unprocessable_entity
      end

    else

      render :new, status: :unprocessable_entity

    end

  end

  private

  def contact_params
    params.require(:contact).permit(:user_id, :name, :email, :subject, :message)
  end

end
