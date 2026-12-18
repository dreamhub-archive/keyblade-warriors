mob
	density=1

	mouse_over_pointer = 'mouseQuestion.dmi'

	Click()
		..()

		usr.onscreenText(usr.client,"[src.name] lvl: [src.level]","15,10", "#FFFFFF", "4", 30)

	var
	/*these are all defaults for the mobs mainly used for lvling up*/

		level=1
		maxHP=18
		currentHP=18
		expNeeded=10
		currentExp=0
		currentAp=2

		munny=0

	/* end*/

	/*these are for combat calculations(most)*/
		mob/currentTarget
		maxMana=3
		currentMana=3
		attack=6
		defense=1
		fireResistance=1
		blizzardResistance=1
		thunderResistance=1
		weaponResistance=1

		respawnX=55
		respawnY=66
		respawnZ=1// location where all mobs will be located after they "die" this will vary upon creation

		tmp
			blocking=0
			attacking=0
			running=0
			frozen=0

		rangeOfAttack=0
		attackSpeed=10.0// the delay sleep() between attack, the lower the faster they can attack again



		/*end */

		alive=0// this is(for now) to check if an ENEMY mob is alive or not, it comes in handy in several procs

		/*miscellaneous*/




mob/var/tmp/moving=0












client
	Move()
		if(src.mob.frozen == 1)
			return
		if(src.mob.footstepsSoundTrue == 0)
			src.mob.footstepsSoundTrue = 1
			src.mob<<sound(src.mob.footstepSoundFile, 0,0,2,50)//channel 2 is the sound effect
			spawn(4)
				if(src.mob)
					src.mob.footstepsSoundTrue = 0

		..()



	/*	if(src.mob.moving==0)
			src.mob.moving=1
			src.mob.icon_state="moving"
			walk(src.mob,src.mob.dir,0,src.mob.moveSpeed)

			spawn(0.6)

				walk(src.mob,0)

				src.mob.moving=0
				spawn(1)
					if(src.mob.moving==0)
						src.mob.icon_state=""
*/

mob

	Bump()
		walk(src,0)
		src<<sound(null,0,0,2,10)
		..()
