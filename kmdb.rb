# In this assignment, you'll be using the domain model from hw1 (found in the hw1-solution.sql file)
# to create the database structure for "KMDB" (the Kellogg Movie Database).
# The end product will be a report that prints the movies and the top-billed
# cast for each movie in the database.

# To run this file, run the following command at your terminal prompt:
# `rails runner kmdb.rb`

# Requirements/assumptions
#
# - There will only be three movies in the database – the three films
#   that make up Christopher Nolan's Batman trilogy.
# - Movie data includes the movie title, year released, MPAA rating,
#   and studio.
# - There are many studios, and each studio produces many movies, but
#   a movie belongs to a single studio.
# - An actor can be in multiple movies.
# - Everything you need to do in this assignment is marked with TODO!
# - Note rubric explanation for appropriate use of external resources.

# Rubric
#
# There are three deliverables for this assignment, all delivered within
# this repository and submitted via GitHub and Canvas:
# - Generate the models and migration files to match the domain model from hw1.
#   Table and columns should match the domain model. Execute the migration
#   files to create the tables in the database. (5 points)
# - Insert the "Batman" sample data using ruby code. Do not use hard-coded ids.
#   Delete any existing data beforehand so that each run of this script does not
#   create duplicate data. (5 points)
# - Query the data and loop through the results to display output similar to the
#   sample "report" below. (10 points)
# - You are welcome to use external resources for help with the assignment (including
#   colleagues, AI, internet search, etc). However, the solution you submit must
#   utilize the skills and strategies covered in class. Alternate solutions which
#   do not demonstrate an understanding of the approaches used in class will receive
#   significant deductions. Any concern should be raised with faculty prior to the due date.

# Submission
#
# - "Use this template" to create a brand-new "hw2" repository in your
#   personal GitHub account, e.g. https://github.com/<USERNAME>/hw2
# - Do the assignment, committing and syncing often
# - When done, commit and sync a final time before submitting the GitHub
#   URL for the finished "hw2" repository as the "Website URL" for the
#   Homework 2 assignment in Canvas

# Successful sample output is as shown:

# Movies
# ======
# Batman Begins          2005           PG-13  Warner Bros.
# The Dark Knight        2008           PG-13  Warner Bros.
# The Dark Knight Rises  2012           PG-13  Warner Bros.

# Top Cast
# ========
# Batman Begins          Christian Bale        Bruce Wayne
# Batman Begins          Michael Caine         Alfred
# Batman Begins          Liam Neeson           Ra's Al Ghul
# Batman Begins          Katie Holmes          Rachel Dawes
# Batman Begins          Gary Oldman           Commissioner Gordon
# The Dark Knight        Christian Bale        Bruce Wayne
# The Dark Knight        Heath Ledger          Joker
# The Dark Knight        Aaron Eckhart         Harvey Dent
# The Dark Knight        Michael Caine         Alfred
# The Dark Knight        Maggie Gyllenhaal     Rachel Dawes
# The Dark Knight Rises  Christian Bale        Bruce Wayne
# The Dark Knight Rises  Gary Oldman           Commissioner Gordon
# The Dark Knight Rises  Tom Hardy             Bane
# The Dark Knight Rises  Joseph Gordon-Levitt  John Blake
# The Dark Knight Rises  Anne Hathaway         Selina Kyle

# Represented by agent
# ====================
# Christian Bale

# Delete existing data, so you'll start fresh each time this script is run.
# Use `Model.destroy_all` code.
Role.destroy_all
Actor.destroy_all
Movie.destroy_all
Agent.destroy_all
Studio.destroy_all


# Generate models and tables, according to the domain model.
# Models and tables were generated using rails generate model and rails db:migrate.

# Insert data into the database that reflects the sample data shown above.
# Do not use hard-coded foreign key IDs.
warner = Studio.new
warner["name"] = "Warner Bros."
warner.save

caa = Agent.new
caa["name"] = "Creative Artists Agency"
caa.save

wme = Agent.new
wme["name"] = "William Morris Endeavor"
wme.save

uta = Agent.new
uta["name"] = "United Talent Agency"
uta.save

batman_begins = Movie.new
batman_begins["title"] = "Batman Begins"
batman_begins["year_released"] = 2005
batman_begins["mpaa_rating"] = "PG-13"
batman_begins["studio_id"] = warner["id"]

batman_begins.save

dark_knight = Movie.new
dark_knight["title"] = "The Dark Knight"
dark_knight["year_released"] = 2008
dark_knight["mpaa_rating"] = "PG-13"
dark_knight["studio_id"] = warner["id"]

dark_knight.save

dark_knight_rises = Movie.new
dark_knight_rises["title"] = "The Dark Knight Rises"
dark_knight_rises["year_released"] = 2012
dark_knight_rises["mpaa_rating"] = "PG-13"
dark_knight_rises["studio_id"] = warner["id"]

dark_knight_rises.save

christian_bale = Actor.new
christian_bale["first_name"] = "Christian"
christian_bale["last_name"] = "Bale"
christian_bale["agent_id"] = caa["id"]

christian_bale.save

michael_caine = Actor.new
michael_caine["first_name"] = "Michael"
michael_caine["last_name"] = "Caine"
michael_caine["agent_id"] = wme["id"]
michael_caine.save

liam_neeson = Actor.new
liam_neeson["first_name"] = "Liam"
liam_neeson["last_name"] = "Neeson"
liam_neeson["agent_id"] = uta["id"]
liam_neeson.save

katie_holmes = Actor.new
katie_holmes["first_name"] = "Katie"
katie_holmes["last_name"] = "Holmes"
katie_holmes["agent_id"] = caa["id"]
katie_holmes.save

gary_oldman = Actor.new
gary_oldman["first_name"] = "Gary"
gary_oldman["last_name"] = "Oldman"
gary_oldman["agent_id"] = wme["id"]
gary_oldman.save

heath_ledger = Actor.new
heath_ledger["first_name"] = "Heath"
heath_ledger["last_name"] = "Ledger"
heath_ledger["agent_id"] = uta["id"]
heath_ledger.save

aaron_eckhart = Actor.new
aaron_eckhart["first_name"] = "Aaron"
aaron_eckhart["last_name"] = "Eckhart"
aaron_eckhart["agent_id"] = caa["id"]
aaron_eckhart.save

maggie_gyllenhaal = Actor.new
maggie_gyllenhaal["first_name"] = "Maggie"
maggie_gyllenhaal["last_name"] = "Gyllenhaal"
maggie_gyllenhaal["agent_id"] = wme["id"]
maggie_gyllenhaal.save

tom_hardy = Actor.new
tom_hardy["first_name"] = "Tom"
tom_hardy["last_name"] = "Hardy"
tom_hardy["agent_id"] = uta["id"]
tom_hardy.save

joseph_gordon_levitt = Actor.new
joseph_gordon_levitt["first_name"] = "Joseph Gordon"
joseph_gordon_levitt["last_name"] = "Levitt"
joseph_gordon_levitt["agent_id"] = caa["id"]
joseph_gordon_levitt.save

anne_hathaway = Actor.new
anne_hathaway["first_name"] = "Anne"
anne_hathaway["last_name"] = "Hathaway"
anne_hathaway["agent_id"] = wme["id"]
anne_hathaway.save

anne_hathaway["agent_id"] = uta["id"]
anne_hathaway.save

bruce_wayne_begins = Role.new
bruce_wayne_begins["movie_id"] = batman_begins["id"]
bruce_wayne_begins["actor_id"] = christian_bale["id"]
bruce_wayne_begins["role_name"] = "Bruce Wayne"
bruce_wayne_begins.save

alfred_begins = Role.new
alfred_begins["movie_id"] = batman_begins["id"]
alfred_begins["actor_id"] = michael_caine["id"]
alfred_begins["role_name"] = "Alfred"
alfred_begins.save

ras_begins = Role.new
ras_begins["movie_id"] = batman_begins["id"]
ras_begins["actor_id"] = liam_neeson["id"]
ras_begins["role_name"] = "Ra's Al Ghul"
ras_begins.save

rachel_begins = Role.new
rachel_begins["movie_id"] = batman_begins["id"]
rachel_begins["actor_id"] = katie_holmes["id"]
rachel_begins["role_name"] = "Rachel Dawes"
rachel_begins.save

gordon_begins = Role.new
gordon_begins["movie_id"] = batman_begins["id"]
gordon_begins["actor_id"] = gary_oldman["id"]
gordon_begins["role_name"] = "Commissioner Gordon"
gordon_begins.save

bruce_wayne_dark_knight = Role.new
bruce_wayne_dark_knight["movie_id"] = dark_knight["id"]
bruce_wayne_dark_knight["actor_id"] = christian_bale["id"]
bruce_wayne_dark_knight["role_name"] = "Bruce Wayne"
bruce_wayne_dark_knight.save

joker = Role.new
joker["movie_id"] = dark_knight["id"]
joker["actor_id"] = heath_ledger["id"]
joker["role_name"] = "Joker"
joker.save

harvey_dent = Role.new
harvey_dent["movie_id"] = dark_knight["id"]
harvey_dent["actor_id"] = aaron_eckhart["id"]
harvey_dent["role_name"] = "Harvey Dent"
harvey_dent.save

alfred_dark_knight = Role.new
alfred_dark_knight["movie_id"] = dark_knight["id"]
alfred_dark_knight["actor_id"] = michael_caine["id"]
alfred_dark_knight["role_name"] = "Alfred"
alfred_dark_knight.save

rachel_dark_knight = Role.new
rachel_dark_knight["movie_id"] = dark_knight["id"]
rachel_dark_knight["actor_id"] = maggie_gyllenhaal["id"]
rachel_dark_knight["role_name"] = "Rachel Dawes"
rachel_dark_knight.save

bruce_wayne_rises = Role.new
bruce_wayne_rises["movie_id"] = dark_knight_rises["id"]
bruce_wayne_rises["actor_id"] = christian_bale["id"]
bruce_wayne_rises["role_name"] = "Bruce Wayne"
bruce_wayne_rises.save

gordon_rises = Role.new
gordon_rises["movie_id"] = dark_knight_rises["id"]
gordon_rises["actor_id"] = gary_oldman["id"]
gordon_rises["role_name"] = "Commissioner Gordon"
gordon_rises.save

bane = Role.new
bane["movie_id"] = dark_knight_rises["id"]
bane["actor_id"] = tom_hardy["id"]
bane["role_name"] = "Bane"
bane.save

john_blake = Role.new
john_blake["movie_id"] = dark_knight_rises["id"]
john_blake["actor_id"] = joseph_gordon_levitt["id"]
john_blake["role_name"] = "John Blake"
john_blake.save

selina_kyle = Role.new
selina_kyle["movie_id"] = dark_knight_rises["id"]
selina_kyle["actor_id"] = anne_hathaway["id"]
selina_kyle["role_name"] = "Selina Kyle"
selina_kyle.save


# Prints a header for the movies output
puts "Movies"
puts "======"
puts ""

# Query the movies data and loop through the results to display the movies output.
movies = Movie.all

for movie in movies
  studio = Studio.find_by({"id" => movie["studio_id"]})

  puts "#{movie["title"]} #{movie["year_released"]} #{movie["mpaa_rating"]} #{studio["name"]}"
end


# Prints a header for the cast output
puts ""
puts "Top Cast"
puts "========"
puts ""

# Query the cast data and loop through the results to display the cast output for each movie.
roles = Role.all

for role in roles
  movie = Movie.find_by({"id" => role["movie_id"]})
  actor = Actor.find_by({"id" => role["actor_id"]})

  puts "#{movie["title"]} #{actor["first_name"]} #{actor["last_name"]} #{role["role_name"]}"
end


# Prints a header for the agent's list of represented actors output
puts ""
puts "Represented by agent"
puts "===================="
puts ""

# Query the actor data and loop through the results to display the agent's list of represented actors output.
represented_actors = Actor.where({"agent_id" => uta["id"]})

for actor in represented_actors
  puts "#{actor["first_name"]} #{actor["last_name"]}"
end

