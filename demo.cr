# Command-line demo for ARA 5594 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5594"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5594.summary(lang)
puts Ara5594.privacy_note(lang)
puts
puts "== Ideas =="
Ara5594::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5594.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5594.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5594.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5594::Task.new("venue", true), Ara5594::Task.new("cake")]
guests = [Ara5594::Guest.new("Ana", 1, true), Ara5594::Guest.new("Bob", 1)]
moments = [Ara5594::Moment.new("19:00", "arrival"), Ara5594::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5594.tasks_done(tasks)}/#{tasks.size} (#{Ara5594.progress(Ara5594.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5594.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5594.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5594.budget_share(195.5, guests.size)}"
puts Ara5594.retrospective(moments, lang)
puts Ara5594.welcome("Allyson", lang)
