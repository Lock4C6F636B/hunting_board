# Hunting Board

Guild management system for tracking hunters, monsters, and hunts between them.

## Stack

- Ruby 3.4
- Rails 8.1
- MariaDB / mysql2
- Active Storage — file uploads
- MiniMagick — image validation via magic bytes
- Importmap, Hotwire/Turbo — no webpack, no npm
- Propshaft — asset pipeline
- Puma — web server

## Setup
```bash
bundle install #tho i already included vendor
```

Edit `config/database.yml` — set your MariaDB credentials.
```bash
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

## What it does

Three tables: Hunters, Monsters, Hunts. Hunters hunt Monsters. Hunts record the encounter.

- Full CRUD for all three
- Portrait upload with image validation
- Hunters and Monsters share a template controller via inheritance
- Four layer validation: HTML, model, controller, database constraints
- Hunt index filterable by hunter or monster
- Deleting hunter or monsters, deletes associated picture, so does updating... yay

## Design decisions

Hunter and Monster are intentionally similar.
Difference being one element, for Hunters it is profession, for Monsters it is race.
Rather than two identical controllers, CharacterController provides shared CRUD. 
Models do not share a base class, because i wont make another table needlesly.

Monster name is nullable — tho if you ask me, people dont deserve names by default either.

## Known issues / deliberate omissions

- No authentication. Anyone can delete everything. if you want more look under section 11. Adding Authentication [https://guides.rubyonrails.org/getting_started.html#adding-authentication].
- Database password is in config/database.yml in plaintext. Yes I know.
- vendor/bundle is committed. I decided to ignore git ignore.
- Images in db/seed_images are copyrighted. Used for demonstration only.
- No rate limiting. Someone could script 10,000 hunts. Good for them...im actually curious if stack overflow is possible in stateless web
- Active Storage files are not encrypted at rest. The whole database isn't either. I think it would be fair to encrypt both with AES with signature bytes and salt. no need to store passwords either
- Im also not limiting size of uploaded portraits... i think it will be funnier that way
- also i do not agree with active storage, i have solemly seen such disturbing thing... but i did want to try it
- I think i got most bugs, but i dont dare to assume i caught all of them.
- also css is prolly odd on screen... I have adjusted it roughly to 16x9

## Credits

Images sourced from Google. Belong to their respective owners.
Characters borrowed from various games and mythology.
No copyright infringement intended.


## After word
to be honest I'm actually not sure what I'm doing
