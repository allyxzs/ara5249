# Command-line demo for ARA 5249 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5249"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5249.summary(lang)
puts Ara5249.privacy_note(lang)
puts
puts "== Ideas =="
Ara5249::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5249.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5249.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5249.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5249::Task.new("venue", true), Ara5249::Task.new("cake")]
guests = [Ara5249::Guest.new("Ana", 1, true), Ara5249::Guest.new("Bob", 1)]
moments = [Ara5249::Moment.new("19:00", "arrival"), Ara5249::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5249.tasks_done(tasks)}/#{tasks.size} (#{Ara5249.progress(Ara5249.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5249.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5249.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5249.budget_share(195.5, guests.size)}"
puts Ara5249.retrospective(moments, lang)
puts Ara5249.welcome("Allyson", lang)
