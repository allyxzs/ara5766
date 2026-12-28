# Command-line demo for ARA 5766 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5766"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5766.summary(lang)
puts Ara5766.privacy_note(lang)
puts
puts "== Ideas =="
Ara5766::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5766.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5766.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5766.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5766::Task.new("venue", true), Ara5766::Task.new("cake")]
guests = [Ara5766::Guest.new("Ana", 1, true), Ara5766::Guest.new("Bob", 1)]
moments = [Ara5766::Moment.new("19:00", "arrival"), Ara5766::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5766.tasks_done(tasks)}/#{tasks.size} (#{Ara5766.progress(Ara5766.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5766.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5766.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5766.budget_share(195.5, guests.size)}"
puts Ara5766.retrospective(moments, lang)
puts Ara5766.welcome("Allyson", lang)
