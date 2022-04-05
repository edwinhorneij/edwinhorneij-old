class ContactMailer < ApplicationMailer

  default from: 'do-not-reply@edwinhorneij.com'
  default to: 'edwinhorneij@outlook.com'

  def new_email
    @contact = params[:contact]
    mail(subject: 'New contact message')
  end
end
