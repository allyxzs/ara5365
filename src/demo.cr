# Command-line demo for ARA 5365 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5365"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5365.summary(lang)
puts Ara5365.privacy_note(lang)
puts
puts "== Ideas =="
Ara5365::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5365.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5365.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5365.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5365::Task.new("venue", true), Ara5365::Task.new("cake")]
guests = [Ara5365::Guest.new("Ana", 1, true), Ara5365::Guest.new("Bob", 1)]
moments = [Ara5365::Moment.new("19:00", "arrival"), Ara5365::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5365.tasks_done(tasks)}/#{tasks.size} (#{Ara5365.progress(Ara5365.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5365.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5365.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5365.budget_share(195.5, guests.size)}"
puts Ara5365.retrospective(moments, lang)
puts Ara5365.welcome("Allyson", lang)
