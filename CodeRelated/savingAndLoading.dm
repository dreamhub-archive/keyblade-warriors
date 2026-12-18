// THIS IS TEMPORARY, IM STILL NOT SURE HOW IMA HANDLE THIS

client/proc

	SaveMob()
		if(src)
			if(src.mob)
				if(mob.allowSave)
					var/savefile/s = new("Saves/[ckey].sav")
					s["x"]<< mob.x
					s["y"]<< mob.y
					s["z"]<< mob.z
					s["mob"]<< mob
					s["icon"] << null
					s["overlays"] << null
					s["underlays"] << null
					mob.onscreenTextFadeIn(src,"Game saved... ","27,17","yellow",2,20)

	LoadMob()
		if(fexists("Saves/[ckey].sav"))
			var/savefile/s = new("Saves/[ckey].sav")
			s["mob"] >> mob
			mob.overlays =  null
			mob.underlays =  null
			mob.loc = locate(mob.respawnX, mob.respawnY, mob.respawnZ)
			winset(mob,"default","macro=\"macro\";")

			mob.shirt.color = mob.shirt.newColor
			mob.eyes.color = mob.eyes.newColor
			mob.hair.color = mob.hair.newColor
			mob.shoes.color  = mob.shoes.newColor
			mob.shorts.color = mob.shorts.newColor
			mob.overlays += mob.shirt
			mob.overlays += mob.eyes
			mob.overlays += mob.hair
			mob.overlays += mob.shoes
			mob.overlays += mob.shorts
			mob.icon_state = ""
			mob.frozen = 0
			mob.allowSave = 1
			for(var/obj/item/clothes/I in mob.clothesEquipped)
				I.color = I.newColor
				mob.overlays += I

			mob.ApplyHUD(mob)
			mob.ApplyClose(mob)
			mob.updateHealthAndMagicBar(mob)
			//mob.updateEnemyHealthBar(mob)
			mob.cycleTargets(mob)
			mob.saveCycle()
			for(var/obj/abilities/scan/D in mob.activeAbilities)
				if(D)
					if(D.activated)D.updateEnemyHealthBar(mob)



mob
	verb
		Loadtest1()
			src.client.LoadMob()

		Savetest()
			src.client.SaveMob()
		IncreaseSpeed()
			src.step_size++
			world<<"[src] [src.step_size]"
		DecreaseSpeed()
			src.step_size--
			world<<"[src]:[src.step_size]"


	proc
		saveCycle()
			/*spawn(rand(600, 1200))
				if(src.client)
					if(src)
						src.client.SaveMob()
						*/