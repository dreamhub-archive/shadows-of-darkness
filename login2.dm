#include <deadron/characterhandling> // Must Have Deadrons character handling im to lazy to code a whole login, but ill have one in the next version.
client/base_num_characters_allowed = 15
world
	mob = /mob/create_character
mob/create_character
	var/mob/character
	name = "Final Fantasy Shadows Of Darkness "
	Login()
		var/charactername = input("Hello, Pick a name for your charcater, somthing you wish for people to call you in the game.","Character Name?",src.key)
		switch(input("Below pick one of the following classes you wish for your character to be.","Character Class?") in list("Cloud","Tifa","Cid","Aeris","Barret","Caitsith","Vincent","Yufie","Zack","RedXIII","Sephiroth"))
			if("Cloud")
				character = new /mob/player/cloud/Cloud //Looking up the path "/mob/player/human"
			if("Tifa")
				character = new /mob/player/tifa/Tifa //Looking up the path "/mob/player/monkey"
			if("Cid")
				character = new /mob/player/cid/Cid
			if("Sephiroth")
				character = new /mob/player/sephiroth/Sephiroth
			if("Vincent")
				character = new /mob/player/vincent/Vincent
			if("Yufie")
				character = new /mob/player/yufie/Yufie
			if("Aeris")
				character = new /mob/player/aeris/Aeris
			if("RedXIII")
				character = new /mob/player/redxiii/RedXIII
			if("Barret")
				character = new /mob/player/barret/Barret
			if("Caitsith")
				character = new /mob/player/caitsith/Caitsith
			if("Zack")
				character = new /mob/player/zack/Zack
		character.name = charactername
		src.client.mob = character
		del(src)
		..()


mob/player //Here we make a special mob classed as a "player"
	cloud //Here we make a human species
		Cloud //Lets name the first human "guy"
			icon = 'Cloud.dmi' //This is the humans icon file that will have the humans icon in.
			icon_state = "" //This is what the humans icon is named in the icon file that was stated above. If there is only one icon in the icon file you don't really need to use the "icon_state" fuction.
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0

	tifa //Here we make a monkey species
		Tifa //We name this monkey "Monks"
			icon = 'Tifa.dmi' //Monkeys icon file
			icon_state = "" //Monkeys icon
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	cid //Here we make a monkey species
		Cid //We name this monkey "Monks"
			icon = 'Cid.dmi' //Monkeys icon file
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	sephiroth //Here we make a monkey species
		Sephiroth //We name this monkey "Monks"
			icon = 'Sephiroth.dmi' //Monkeys icon file
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	vincent
		Vincent
			icon = 'Vincent.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	yufie
		Yufie
			icon = 'Yufie.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	aeris
		Aeris
			icon = 'Aeris.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	redxiii
		RedXIII
			icon = 'Red13.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	barret
		Barret
			icon = 'Barret.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	caitsith
		Caitsith
			icon = 'Caitsith.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0
	zack
		Zack
			icon = 'Zack.dmi'
			icon_state = ""
			str = 5 // how much strength the person will have to begin with.
			HP = 250 // how much health
			maxHP = 250 // max health.
			MP = 9
			maxMP = 9
			defense = 5 // how much Defense
			gil = 200
			vit = 5
			Slots = 0


mob
	Login() // this is so when you login, it will save your last location when you logout, and warp you back when you start.
		..()
		Character_Login()
	Write(savefile/F)
		..()
		if (world.maxx)
			F["last_x"] << x
			F["last_y"] << y
			F["last_z"] << z
	Read(savefile/F)
		..()
		if (world.maxx)
			var/last_x
			var/last_y
			var/last_z
			F["last_x"] >> last_x
			F["last_y"] >> last_y
			F["last_z"] >> last_z
			loc = locate(last_x, last_y, last_z)

