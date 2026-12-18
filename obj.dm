obj
	shiva
		icon = 'Materia2.dmi'
		icon_state = "red"
		verb
			summon()
				set name = "Shiva"
obj
	lightning
		icon = 'Materia2.dmi'
		icon_state = "green"
		verb
			magic()
				set name = "Lightning"
obj
	ice
		icon = 'Materia2.dmi'
		icon_state = "green"
		verb
			magic()
				set name = "Ice"

obj
	fire
		icon = 'Materia2.dmi'
		icon_state = "green"
		verb
			magic()
				set name = "Fire"

obj
	ifrit
		icon = 'Materia2.dmi'
		icon_state = "red"
		verb
			summon()
				set name = "Ifrit"
obj
	Bsword
		name = "Buster Sword"
		icon = 'Weopons.dmi'
		icon_state = "Clwep"
		var
			str = 18
			equipped = 0
			Slots = 2
		verb
			Equip()
				if (src.equipped == 1)
					usr << "You already have this equipped!" // make sure they aren't "DOUBLE" equipping.
				else
					src.name = "Buster Sword \[Equipped]" // Change the name so player knows it's equipped.
					usr << "You equiped the Buster Sword."
					usr.str += src.str  // add the weapon strength to players strength. That way, player does more damage.
					usr.Slots += src.Slots // add the weapons slots to players slots to make more slots to equip materia
					src.equipped = 1 // set the objects variable for equipped to 1 so that it can pass as being equipped.

			Unequip()
				if (src.equipped == 1)
					usr << "You remove the Buster Sword."
					src.name = "Buster Sword"
					usr.str -= src.str  // Take the weapons strength away from player, so they do less damage.
					usr.Slots -= src.Slots // Takes away the slots from player so they cant equip materia.
					src.equipped = 0
				else
					usr << "You don't have that equipped!"