turf
	grass
		icon = 'turf.dmi'
		icon_state = "grass"
turf
	closewater
		icon = 'turf.dmi'
		icon_state = "closewater"
turf
	deepwater
		icon = 'turf.dmi'
		icon_state = "deepwater"
		density = 1
turf
	desert
		icon = 'turf.dmi'
		icon_state = "desert"
turf
	shop
		Enter()
			usr.loc=locate(3,15,1)
			icon = 'turf.dmi'
			icon_state = "shop"
turf
	shop2
		icon = 'turf.dmi'
		icon_state = "shop2"
turf
	tilefloor
		icon = 'turf.dmi'
		icon_state = "tilefloor"
turf
	wall
		icon = 'turf.dmi'
		icon_state = "wall"
		density = 1
turf
	blank
		Enter()
			usr.loc=locate(97,87,1)
			icon = 'turf.dmi'
			icon_state = "blank"

turf
	City
		icon='turf.dmi'
		icon_state="City"
turf
	Path1
		icon='turf.dmi'
		icon_state="NorthSouthPath"
turf
	Path2
		icon='turf.dmi'
		icon_state="EastWestPath"
turf
	Shop
		icon='turf.dmi'
		icon_state="ShopSign"
turf
	Bones
		icon='turf.dmi'
		icon_state="Bones"
turf
	Counter
		icon='turf.dmi'
		icon_state="Counter"
		density = 1
turf
	Ad
		icon='turf.dmi'
		icon_state="AD1"
turf
	Movie
		icon='turf.dmi'
		icon_state="Movie1"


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
	proc
		Character_Login()
			src << "[usr], Welcome."
			src << "Welcome to Final Fantasy Shadows Of Darkness ."

