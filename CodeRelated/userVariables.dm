
mob/var/list/userOpponentList// this is a list to put in users that will be able to be attacked. leave here for now. idk where it will go

mob
	var
		tmp

			allowSave =0 // to check if the mob can be saved or not, 0 means no it cannot
	User
		Click()
			..()

			if(src.client == usr.client)
				return
			else
				usr.dir = get_dir(usr,src)
				if(src.level - usr.level < 3)
					usr.onscreenText(usr.client,"<b><font color = green >[src.name] - Lvl [src.level]","15,10", "#FFFFFF", "4", 30)
				else if(src.level - usr.level < 10)
					usr.onscreenText(usr.client,"<b><font color = yellow >[src.name] - Lvl [src.level]","15,10", "#FFFFFF", "4", 30)
				else if(src.level - usr.level > 10)
					usr.onscreenText(usr.client,"<b><font color = red >[src.name] - Lvl [src.level]","15,10", "#FFFFFF", "4", 30)

		density=1
		//icon='UserMob.dmi'
		bound_x=16
		bound_y=0
		currentAp=2
		bound_height=47
		bound_width=31

		attackSpeed=2.0
		level=1
		/*
		under this is for testing, so delete or comment later
		*/
		maxHP=40
		currentHP=40
		attack=10
		defense  = 5
		//attack=50
		currentMana=3
		maxMana=3

		pixel_y=2

		respawnX= 8
		respawnY= 43
		respawnZ= 21
		munny= 10
	var
		firstDecision// sword, shield, or staff
		magicActivated=0
		sex = "male"// male or female
		rank ="?"// the rank in the academy the player is at
		criticalPercent = 1 // the percent chance of hitting a critical
		moveSpeed = 10
	verb
		interact()// when you press E, it looks for a sign or npc then calls their interact proc
			for(var/obj/signs/dirSign/S in view(2,src))
				if(S)
					usr<<sound('interact.wav',volume=20)
					S.interact(src)

			for(var/mob/Interactive/S in view(2,src))
				if(S)

					S.interactNPC(src)
mob
	var
		tmp
			footstepsSoundTrue = 0
			footstepSoundFile = 'Floor.wav'

client
//	control_freak = CONTROL_FREAK_MACROS
	Southeast()
		if(src.key == "Travylleb" || src.key == "Cubanbling")
			src.mob.dir=SOUTHEAST
			walk(src.mob,0)
		else
			return
	Southwest()
		if(src.key == "Travylleb" || src.key == "Cubanbling")
			src.mob.dir=SOUTHWEST
			walk(src.mob,0)
		else
			return
	Northeast()
		if(src.key == "Travylleb" || src.key == "Cubanbling")
			src.mob.dir=NORTHEAST
			walk(src.mob,0)


			src.Move()

		else
			return
	Northwest()
		if(src.key == "Travylleb" || src.key == "Cubanbling")
			src.mob.dir=NORTHWEST
			walk(src.mob,0)


			src.Move()
		else
			return
/*
	East()
		if(src.mob.frozen)return
		if(src.mob.rolling == 1)return
		if(src.mob.moving ==1)return
		if(src.mob.dir!= EAST)

			src.mob.dir=EAST
			walk(src.mob,0)

		else
			if(src.mob.footstepsSoundTrue == 0)
				src.mob.footstepsSoundTrue = 1
				src.mob<<sound(src.mob.footstepSoundFile, 0,0,2,20)//channel 2 is the sound effect
				spawn(4)
					if(src.mob)
						src.mob.footstepsSoundTrue = 0

			src.Move()
	West()
		if(src.mob.frozen)return
		if(src.mob.rolling == 1)return
		if(src.mob.moving==1)return
		if(src.mob.dir!= WEST)
			src.mob.dir=WEST
			walk(src.mob,0)
		else
			if(src.mob.footstepsSoundTrue == 0)
				src.mob.footstepsSoundTrue = 1
				src.mob<<sound(src.mob.footstepSoundFile, 0,0,2,20)//channel 2 is the sound effect
				spawn(4)
					if(src.mob)
						src.mob.footstepsSoundTrue = 0

			src.Move()

	North()
		if(src.mob.frozen)return
		if(src.mob.rolling == 1)return
		if(src.mob.moving==1)return
		if(src.mob.dir!= NORTH)
			src.mob.dir=NORTH
			walk(src.mob,0)



		else
			if(src.mob.footstepsSoundTrue == 0)
				src.mob.footstepsSoundTrue = 1
				src.mob<<sound(src.mob.footstepSoundFile, 0,0,2,20)//channel 2 is the sound effect
				spawn(4)
					if(src.mob)
						src.mob.footstepsSoundTrue = 0

			src.Move()
	South()
		if(src.mob.frozen)return
		if(src.mob.rolling == 1)return
		if(src.mob.moving==1)return
		if(src.mob.dir!= SOUTH)
			src.mob.dir=SOUTH
			walk(src.mob,0)

		else
			/*if(src.mob.footstepsSoundTrue == 0)
				src.mob.footstepsSoundTrue = 1
				src.mob<<sound(src.mob.footstepSoundFile, 0,0,2,20)//channel 2 is the sound effect
				spawn(4)
					if(src.mob)
						src.mob.footstepsSoundTrue = 0
*/
			src.Move()

*/

	var
		active=0


//shadow

obj
	shadow
		icon='shadow.dmi'
		layer= 3
		pixel_x=2
		New(mob/User/U)
			..()
			if(U)
				U.overlays+= src

