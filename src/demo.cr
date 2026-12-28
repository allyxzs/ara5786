# Command-line demo for ARA 5786 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5786"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5786.summary(lang)
puts Ara5786.privacy_note(lang)
puts
puts "== Ideas =="
Ara5786::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5786.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5786.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5786.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5786::Task.new("venue", true), Ara5786::Task.new("cake")]
guests = [Ara5786::Guest.new("Ana", 1, true), Ara5786::Guest.new("Bob", 1)]
moments = [Ara5786::Moment.new("19:00", "arrival"), Ara5786::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5786.tasks_done(tasks)}/#{tasks.size} (#{Ara5786.progress(Ara5786.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5786.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5786.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5786.budget_share(195.5, guests.size)}"
puts Ara5786.retrospective(moments, lang)
puts Ara5786.welcome("Allyson", lang)
