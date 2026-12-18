mob
	materia1
		Materia1
			icon = 'mobs.dmi'
			icon_state = "materia1"
			verb
				Buy()
					set src in oview(3)
					set category = "Commands"
					switch(input("Hello this is the Materia shop plz buy what you like.", "MateriaSeller",text) in list ("Fire","Ice","Lightning","Shiva","Buster Sword","Ifrit",))
						if("Fire")
							if(usr.gil <= 49)
								usr << "<b>You need 50 gil!"
							if(usr.gil <= 50)
								usr << "<b>You got The Fire Materia!"
								usr.contents += new /obj/fire
								usr.gil -= 50
						if("Ice")
							if(usr.gil <= 49)
								usr << "<b>You need 50 gold!"
							if(usr.gil >= 50)
								usr << "<b>You Got the Ice Materia!"
								usr.contents += new /obj/ice
								usr.gil -= 50
						if("Lightning")
							if(usr.gil <= 49)
								usr << "<b>You need 50 gold!"
							if(usr.gil >= 50)
								usr << "<b>You get The Lightning Materia!"
								usr.contents += new /obj/lightning
								usr.gil -= 50
						if("Shiva")
							if(usr.gil <= 249)
								usr << "<b>You need 250 gold!"
							if(usr.gil >= 250)
								usr << "<b>You get The Shiva Summon!"
								usr.contents += new /obj/shiva
								usr.gil -= 250
						if("Ifrit")
							if(usr.gil <= 249)
								usr << "<b>You need 250 gold!"
							if(usr.gil >= 250)
								usr << "<b>You get The Ifrit Summon!"
								usr.contents += new /obj/ifrit
								usr.gil -= 250
						if("Buster Sword")
							if(usr.gil <= 99)
								usr << "<b>You need 100 gold!"
							if(usr.gil >= 100)
								usr << "<b>You get The Buster Sword!"
								usr.contents += new /obj/Bsword
								usr.gil -= 100
