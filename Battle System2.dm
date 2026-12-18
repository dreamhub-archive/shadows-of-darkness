/**********************************************************************\
/   			   **	   RandomCombat		 **						   \
/ 	    		   **	    by Ghaleon		 **						   \
/		    	   ****************************						   \
/ This Library is yours to alter and change in any way.  I don't advise\
\ altering it, as most of you out there downloading this want it just  /
\ so you can make a good game.  There are those that like to look at   /
\ someone elses work just to see how they did something, however.  Well/
\ here is my version of RandomCombat, and I guarantee you it'll beat   /
\ all other competition.											   /
\**********************************************************************/

// *********************************************************************
// The code below is the random battle sequence.  Call this whenever you
// wish to start a "random" battle.
mob/proc/StartRandomBattle(var/mob/Mons1, var/mob/Mons2, var/mob/Mons3)
	var/turf/Location
	for (var/turf/BattleLocation/BatLoc in world)
		var/NotAvailable = 0
		for (var/atom/A in BatLoc)
			if (A.density == 1)
				NotAvailable = 1
		if (!NotAvailable)
			Location = BatLoc
	if (!Location)
		return
	// This variable is the BIN of our battle.  Without it, we don't
	// know what battle we're currently in!
	var/global/BattleCount
	BattleCount ++
	usr.Escape = 0
	// Set the player's BIN to BattleCount
	usr.XLoc = usr.x
	usr.YLoc = usr.y
	usr.ZLoc = usr.z
	usr.BattleNumber = BattleCount
	usr.Move(locate(Location.x - 1, Location.y, Location.z))
	usr.client.lazy_eye = 5
	usr.icon_state = "Battle Stance"
	step(usr, EAST)
	usr.dir = WEST
	if (Mons1)
		Mons1.BattleNumber = BattleCount
		Mons1.Move(locate(usr.x - 4, usr.y, usr.z))
	if (Mons2)
		Mons2.BattleNumber = BattleCount
		Mons2.Move(locate(usr.x - 4, usr.y + 1, usr.z))
	if (Mons3)
		Mons3.BattleNumber = BattleCount
		Mons3.Move(locate(usr.x - 4, usr.y - 1, usr.z))

	// This little beauty takes care of the turn based ordering.  It
	// creates a list of players in order that they attack, based on
	// their agility.
	var/PlayerCount
	var/list/TurnOrder = new()
	var/list/Players = new()
	for(var/mob/M in world)
		if (M.BattleNumber == BattleCount)
			Players += M
	var/NextPlayer
	var/Agi
	do
		for (var/A = 0;A <= length(Players);A++)
			Agi = 0
			for(var/mob/M in Players)
				if (M.Agility > Agi)
					NextPlayer = M
					Agi = M.Agility
				else if (M.Agility == Agi)
					if (rand(0,1))
						NextPlayer = M
			TurnOrder += NextPlayer
			Players -= NextPlayer
			PlayerCount ++
	while (length(Players) > 0)

	// Ok, the rest of this starts the battle.  I'll give you a rundown
	// on just what exactly it is doing for those of you who can't read
	// my code very well.  This script runs through the TurnOrder list
	// mob by mob.  If it's a player they get to select what they wanna
	// do.  If it's a monster it just merely attacks for now.
	do
		for(var/mob/Attacker in TurnOrder)
			if (Attacker.Hp > 0)
				if (Attacker.BattleNumber == BattleCount)
					if (Attacker.client && !usr.Escape)
						Attacker << "It is now your turn!"
						Attacker.IsMyTurn = 1
						while (Attacker.IsMyTurn)
							sleep(5)
					else
						Attacker.NPCAttack()
				else
					TurnOrder -= Attacker
					PlayerCount -= 1
			// Here we check for any dead mobs.
			for(var/mob/Dead in world)
				if (usr.Escape)
					PlayerCount -= 1
					TurnOrder -= Dead
					Dead.icon_state = null
					Dead.BattleNumber = 0
					Dead.Move(locate(Dead.XLoc, Dead.YLoc, Dead.ZLoc))
				else if (Dead.BattleNumber == BattleCount && Dead.Hp < 1)
					Dead.icon_state = "Dead"
					TurnOrder -= Dead
					PlayerCount -= 1
					if (!Dead.client)
						Dead.BattleNumber = -1
	while (PlayerCount > 1)
	for (var/mob/M in view())
		if (!M.client)
			del (M)
		else
			M.icon_state = null
			M.client.lazy_eye = 0
			M.Move(locate(M.XLoc, M.YLoc, M.ZLoc))
			M.BattleNumber = 0
// *********************************************************************
// The code below is the PVP code.  Don't modify this code unless you
// want it to blow up in your face.
mob/proc/StartPVPBattle(var/mob/Defender)
	var/turf/Location
	for (var/turf/BattleLocation/BatLoc in world)
		var/NotAvailable = 0
		for (var/atom/A in BatLoc)
			if (A.density == 1)
				NotAvailable = 1
		if (!NotAvailable)
			Location = BatLoc
	if (!Location)
		return
	// This variable is the BIN of our battle.  Without it, we don't
	// know what battle we're currently in!
	var/global/BattleCount
	BattleCount ++
	// Set the player's BIN to BattleCount
	usr.XLoc = usr.x
	usr.YLoc = usr.y
	usr.ZLoc = usr.z
	usr.BattleNumber = BattleCount
	usr.Move(locate(Location.x - 1, Location.y, Location.z))
	usr.client.lazy_eye = 5
	usr.icon_state = "Battle Stance"
	step(usr, EAST)
	usr.dir = WEST
	if (Defender)
		Defender.icon_state = "Battle Stance"
		Defender.XLoc = Defender.x
		Defender.YLoc = Defender.y
		Defender.ZLoc = Defender.z
		Defender.BattleNumber = BattleCount
		Defender.Move(locate(usr.x - 4, usr.y, usr.z))
		Defender.dir = EAST

	// This little beauty takes care of the turn based ordering.  It
	// creates a list of players in order that they attack, based on
	// their agility.
	var/PlayerCount
	var/list/TurnOrder = new()
	var/list/Players = new()
	for(var/mob/M in world)
		if (M.BattleNumber == BattleCount)
			Players += M
	var/NextPlayer
	var/Agi
	do
		for (var/A = 0;A <= length(Players);A++)
			Agi = 0
			for(var/mob/M in Players)
				if (M.Agility > Agi)
					NextPlayer = M
					Agi = M.Agility
				else if (M.Agility == Agi)
					if (rand(0,1))
						NextPlayer = M
			TurnOrder += NextPlayer
			Players -= NextPlayer
			PlayerCount ++
	while (length(Players) > 0)

	// Ok, the rest of this starts the battle.  I'll give you a rundown
	// on just what exactly it is doing for those of you who can't read
	// my code very well.  This script runs through the TurnOrder list
	// mob by mob.  If it's a player they get to select what they wanna
	// do.  If it's a monster it just merely attacks for now.
	do
		for(var/mob/Attacker in TurnOrder)
			if (Attacker.Hp > 0)
				if (Attacker.client)
					Attacker << "It is now your turn!"
					Attacker.IsMyTurn = 1
					while (Attacker.IsMyTurn)
						sleep(5)
			// Here we check for any dead mobs.
			for(var/mob/Dead in world)
				if (Dead.BattleNumber == BattleCount && Dead.Hp < 1)
					Dead.icon_state = "Dead"
					TurnOrder -= Dead
					PlayerCount -= 1
					if (!Dead.client)
						Dead.BattleNumber = -1
	while (PlayerCount > 1)
	for (var/mob/M in view())
		if (!M.client)
			del (M)
		else
			M.icon_state = null
			M.client.lazy_eye = 0
			M.Move(locate(M.XLoc, M.YLoc, M.ZLoc))
			M.BattleNumber = 0
// *********************************************************************
// The following proc is just a simple attack proc.  If I were you I
// would modify it to fit your needs, as the damage is extremely simple.
mob/proc/Attack()
	var/list/AttackList = new()
	for (var/mob/M in view(usr))
		if (M.BattleNumber == usr.BattleNumber && M != usr)
			AttackList += M
	AttackList += "Cancel"
	var/mob/Defender = input("Who do you wish to attack?", "Attack", null) in AttackList
	if (Defender == "Cancel")
		return
	usr.icon_state = "Attack"
	Defender.icon += rgb(255,0,0)
	sleep(2)
	var/Damage = usr.Strength - Defender.Defense
	view() << "[usr] attacks [Defender] for [Damage] damage!"
	Defender.Hp -= Damage
	usr.IsMyTurn = 0
	Defender.icon -= rgb(255,0,0)
	usr.icon_state = "Battle Stance"
// *********************************************************************
// The proc below is just a simple monster attack proc, completely rand.
mob/proc/NPCAttack()
	var/HasAttacked
	var/ArePlayers = 0
	for (var/mob/Player in view(usr))
		if (Player.client && !Player.Escape && Player.Hp > 0 && Player.BattleNumber == usr.BattleNumber)
			ArePlayers = 1
	if (!ArePlayers)
		Hp = 0
	else
		do
			for (var/mob/Defender in view())
				if (Defender.BattleNumber == BattleNumber && Defender.client)
					if (rand(0,1))
						var/Damage = Strength - Defender.Defense
						icon_state = "Attack"
						Defender.icon += rgb(255,0,0)
						sleep(2)
						view() << "[src] attacks [Defender] for [Damage] damage!"
						Defender.Hp -= Damage
						HasAttacked = 1
						Defender.icon -= rgb(255,0,0)
						icon_state = "Battle Stance"
		while (!HasAttacked)
// *********************************************************************
// The two objects below are the buttons you see on the screen when it is
// your turn.  Once you click them they run the attack proc and continue
// on to the next player's turn.
obj/AttackButton
	icon = 'buttons.dmi'
	layer = 5
	New(client/C)
		screen_loc = "11, 3"
		C.screen += src
		Update(C)

	Click()
		if (usr.IsMyTurn)
			usr.Attack()

	proc/Update(client/C)
		var/mob/M
		for (M in world)
			if (!isnull(C) && !isnull(M))
				if (M.key == C.key)
					if (M.BattleNumber && M.IsMyTurn)
						icon_state = "Attack"
					else
						icon_state = null
		spawn (5) Update(C)

obj/SkillButton
	icon = 'buttons.dmi'
	layer = 5
	New(client/C)
		screen_loc = "11, 2"
		C.screen += src
		Update(C)

	Click()
		alert("I'm sorry, but skills are not in yet!", "Combat")

	proc/Update(client/C)
		var/mob/M
		for (M in world)
			if (!isnull(C) && !isnull(M))
				if (M.key == C.key)
					if (M.BattleNumber && M.IsMyTurn)
						icon_state = "Skill"
					else
						icon_state = null
		spawn (5) Update(C)

obj/RunButton
	icon = 'buttons.dmi'
	layer = 5
	New(client/C)
		screen_loc = "11, 1"
		C.screen += src
		Update(C)

	Click()
		if(usr.IsMyTurn)
			if (rand(0,1))
				view() << "[usr] ran!"
				usr.icon_state = null
				usr.client.lazy_eye = 0
				usr.Escape = 1
			else
				view() << "[usr] tried to run but failed!"
			usr.IsMyTurn = 0

	proc/Update(client/C)
		var/mob/M
		for (M in world)
			if (!isnull(C) && !isnull(M))
				if (M.key == C.key)
					if (M.BattleNumber && M.IsMyTurn)
						icon_state = "Run"
					else
						icon_state = null
		spawn (5) Update(C)
