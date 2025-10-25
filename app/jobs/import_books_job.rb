class ImportBooksJob < ApplicationJob
  queue_as :inline

  def perform(file_path, user_id)
    start_time = Time.current

    created_count = 0
    skipped_count = 0

    user = User.find(user_id)

    require 'csv'
    CSV.foreach(file_path, headers: true) do |row|
      author = Author.find_by(name: row['author_name'])
      if author
        Book.create(
          title: row['title'],
          author: author,
          year: row['year'],
          description: row['description']
        )
        created_count += 1
      else
        skipped_count += 1
      end
    end

    duration = Time.current - start_time

    Import.create(
      user: user,
      created_at: start_time,
      duration: duration,
      created_records: created_count,
      skipped_records: skipped_count
    )
    
    UserMailer.import_report(user, import_record).deliver_now
  end
end
