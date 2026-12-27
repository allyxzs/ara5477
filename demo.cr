# Command-line demo for ARA 5477 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5477"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5477.summary(lang)
puts Ara5477.privacy_note(lang)
puts
puts "== Ideas =="
Ara5477::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5477.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5477.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5477.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5477::Task.new("venue", true), Ara5477::Task.new("cake")]
guests = [Ara5477::Guest.new("Ana", 1, true), Ara5477::Guest.new("Bob", 1)]
moments = [Ara5477::Moment.new("19:00", "arrival"), Ara5477::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5477.tasks_done(tasks)}/#{tasks.size} (#{Ara5477.progress(Ara5477.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5477.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5477.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5477.budget_share(195.5, guests.size)}"
puts Ara5477.retrospective(moments, lang)
puts Ara5477.welcome("Allyson", lang)
