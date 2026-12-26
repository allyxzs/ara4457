# Command-line demo for ARA 4457 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4457"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4457.summary(lang)
puts Ara4457.privacy_note(lang)
puts
puts "== Ideas =="
Ara4457::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4457.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4457.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4457.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4457::Task.new("venue", true), Ara4457::Task.new("cake")]
guests = [Ara4457::Guest.new("Ana", 1, true), Ara4457::Guest.new("Bob", 1)]
moments = [Ara4457::Moment.new("19:00", "arrival"), Ara4457::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4457.tasks_done(tasks)}/#{tasks.size} (#{Ara4457.progress(Ara4457.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4457.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4457.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4457.budget_share(195.5, guests.size)}"
puts Ara4457.retrospective(moments, lang)
puts Ara4457.welcome("Allyson", lang)
