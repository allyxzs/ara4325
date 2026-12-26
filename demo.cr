# Command-line demo for ARA 4325 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4325"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4325.summary(lang)
puts Ara4325.privacy_note(lang)
puts
puts "== Ideas =="
Ara4325::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4325.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4325.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4325.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4325::Task.new("venue", true), Ara4325::Task.new("cake")]
guests = [Ara4325::Guest.new("Ana", 1, true), Ara4325::Guest.new("Bob", 1)]
moments = [Ara4325::Moment.new("19:00", "arrival"), Ara4325::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4325.tasks_done(tasks)}/#{tasks.size} (#{Ara4325.progress(Ara4325.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4325.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4325.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4325.budget_share(195.5, guests.size)}"
puts Ara4325.retrospective(moments, lang)
puts Ara4325.welcome("Allyson", lang)
