# Command-line demo for ARA 5409 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5409"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5409.summary(lang)
puts Ara5409.privacy_note(lang)
puts
puts "== Ideas =="
Ara5409::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5409.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5409.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5409.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5409::Task.new("venue", true), Ara5409::Task.new("cake")]
guests = [Ara5409::Guest.new("Ana", 1, true), Ara5409::Guest.new("Bob", 1)]
moments = [Ara5409::Moment.new("19:00", "arrival"), Ara5409::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5409.tasks_done(tasks)}/#{tasks.size} (#{Ara5409.progress(Ara5409.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5409.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5409.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5409.budget_share(195.5, guests.size)}"
puts Ara5409.retrospective(moments, lang)
puts Ara5409.welcome("Allyson", lang)
