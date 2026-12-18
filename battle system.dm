// Set our mob equal to the StickGuy
world
	name = "Random Combat"
	mob = /mob/StickGuy
	hub = "Ghaleon.RandomCombatWithPvP"
// Define our mob vars.  These vars are accessable by player and monster
// alike.  You will need to use these exact vars in your game to use
// this library, as it doesn't know your variables.
/mob
	var/Hp
	var/MaxHp
	var/Mp
	var/MaxMp
	var/Strength
	var/Defense
	var/MagicPower
	var/MagicDefense
	var/Agility
	var XLoc, YLoc, ZLoc

	// This variable is our Battle Identification Number (BIN).  The BIN
	// helps us determine the battle the mob is in with a basic integer.
	// If you want to find out just how this works, and are a fair coder
	// with Byond, then check out RandomCombat and take a peek at it.
	var/tmp/BattleNumber = 0
	// The variable below defines whether it is the players turn or not.
	// Nuff said.
	var/tmp/IsMyTurn
	var/tmp/Escape

// This is our mob.  He's just a lonely stick figure with no friends.
/mob/StickGuy
	icon = 'stickguy.dmi'
	Hp = 20
	MaxHp = 20
	Mp = 10
	MaxMp = 10
	Strength = 7
	Defense = 5
	MagicPower = 7
	MagicDefense = 5
	Agility = 6

	Stat()
		stat("Hp", "[Hp]/[MaxHp]")
		stat("Mp", "[Mp]/[MaxMp]")
		stat("Strength", "[Strength]")
		stat("Defense", "[Defense]")
		stat("Magic Power", "[MagicPower]")
		stat("Magic Defense", "[MagicDefense]")
		stat("-------Testing-------", "")
		stat("Battle Number", "[BattleNumber]")

	verb/Challenge()
		set src in oview(1)
		if (!client)
			usr << "Cannot challenge NPCs!"
			return
		if (BattleNumber)
			usr << "You're in a battle!"
			return
		if(alert("You've challenged [src]!  Are you sure you want to fight?", "Challenge", "Yes", "No") == "No")
			return
		var/Choice = alert(src, "[usr] has challenged you!  Are you sure you want to fight?", "Challenge", "Yes", "No")
		if (Choice == "Yes")
			StartPVPBattle(src)

// This is the mob we're going to fight.  It's just a simple slime.
/mob/Monster
	name = "Slime"
	icon = 'monster.dmi'
	Hp = 12
	MaxHp = 12
	Mp = 0
	MaxMp = 0
	Strength = 4
	Defense = 2
	MagicPower = 2
	MagicDefense = 2
	Agility = 4

mob/Monster2
	name = "Blue Slime"
	icon = 'monster.dmi'
	Hp = 15
	MaxHp = 15
	Mp = 0
	MaxMp = 0
	Strength = 8
	Defense = 2
	MagicPower = 2
	MagicDefense = 2
	Agility = 4
	New()
		icon += rgb(0,0,200)

//This is a RandomCombat turf.  It gives an example of how to set up your
//random battles.  Just use this template below and alter it as needed
//in your game in order to create the random battles.
/turf/GrassBattle
	icon = 'grass.dmi'
	Enter()
		if (!usr.BattleNumber && !rand(0,4))
			var/Slime1 = new/mob/Monster
			var/Slime2 = new/mob/Monster2
			var/Slime3 = new/mob/Monster
			usr.StartRandomBattle(Slime1, Slime2, Slime3)
		return 1

//The turf below helps us find an open battle field.
/turf/BattleLocation
	icon = 'battleloc.dmi'
/turf/Grass
	icon = 'grass.dmi'
/turf/Void
	name = "Void"
	icon = 'void.dmi'
	density = 1
	opacity = 1
//This stuff just keeps the user from moving when he isn't supposed to.
client
	Move()
		if (usr.BattleNumber != 0)
			return
		..()

client/New()
	new/obj/AttackButton(src)
	new/obj/SkillButton(src)
	new/obj/RunButton(src)
	..()
