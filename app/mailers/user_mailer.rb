class UserMailer < ApplicationMailer
default to: -> { User.admins.pluck(:email) }, # або конкретний email адміністратора

  def import_report(user, import)
    @user = user
    @import = import
    mail(subject: "Звіт про імпорт #{import.created_at.strftime('%Y-%m-%d %H:%M')}")
  end
end
