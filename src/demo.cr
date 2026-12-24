# Command-line demo for ARA 4089 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4089"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4089.summary(lang)
puts Ara4089.privacy_note(lang)
puts
puts "== Ideas =="
Ara4089::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4089.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4089.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4089.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4089::Task.new("venue", true), Ara4089::Task.new("cake")]
guests = [Ara4089::Guest.new("Ana", 1, true), Ara4089::Guest.new("Bob", 1)]
moments = [Ara4089::Moment.new("19:00", "arrival"), Ara4089::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4089.tasks_done(tasks)}/#{tasks.size} (#{Ara4089.progress(Ara4089.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4089.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4089.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4089.budget_share(195.5, guests.size)}"
puts Ara4089.retrospective(moments, lang)
puts Ara4089.welcome("Allyson", lang)
