# Command-line demo for ARA 4421 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4421"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4421.summary(lang)
puts Ara4421.privacy_note(lang)
puts
puts "== Ideas =="
Ara4421::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4421.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4421.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4421.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4421::Task.new("venue", true), Ara4421::Task.new("cake")]
guests = [Ara4421::Guest.new("Ana", 1, true), Ara4421::Guest.new("Bob", 1)]
moments = [Ara4421::Moment.new("19:00", "arrival"), Ara4421::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4421.tasks_done(tasks)}/#{tasks.size} (#{Ara4421.progress(Ara4421.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4421.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4421.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4421.budget_share(195.5, guests.size)}"
puts Ara4421.retrospective(moments, lang)
puts Ara4421.welcome("Allyson", lang)
