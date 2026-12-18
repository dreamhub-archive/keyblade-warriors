mob
	proc
		displayNewItem(mob/User/U, obj/I)
			for(var/obj/questHud/N in U.client.screen)
				U.client.screen -= N

			var/tmp/obj/questHud/newItem/N = new
			var/tmp/obj/questHud/itemsReceived/N4 = new
			N4.screen_loc= "1,15"

			if(I)
				N4.maptext= "<b><font valign= right  size=3 face='Bubble' color=yellow >· [I.name]!"

			U.client.screen += N
			U<<sound('buySound.wav',volume=20)
			N.pixel_x=-100
			animate(N, alpha = 255, pixel_x=0, time = 5)
			spawn(2)
				if(U.client)
					U.client.screen += N4
					U<<sound('buySound.wav',volume=20)
					N4.pixel_x=-100
					animate(N4, alpha = 255, pixel_x=0, time = 5)

			spawn(50)
				if(U.client && N &&  N4)
					animate(N, pixel_x=-300, time = 10)
					animate(N4,  pixel_x=-300, time = 10)

					spawn(10)
						if(U.client)
							for(var/obj/questHud/H in U.client.screen)
								U.client.screen -= H
								del(N)
obj
	orbs
		var
			HP=0
			munny=0
			MP=0


		smallOrbHP
			icon='Orbs.dmi'
			icon_state="smallH"
			HP=2
		largeOrbHP
			HP=10
			icon='Orbs.dmi'
			icon_state="bigH"

		smallOrbMunny
			icon='Orbs.dmi'
			icon_state="smallMunny"
			munny=2
		largeOrbMunny
			icon='Orbs.dmi'
			icon_state="smallMunny"
			munny=10
		smallOrbMP
			icon='Orbs.dmi'
			icon_state="Bble1"
			MP=1
		largeOrbMP
			icon='Orbs.dmi'
			icon_state="Bble1"
			MP=5
		itemOrb
			icon='Orbs.dmi'
			icon_state="chest1"
			var
				obj
					actualItem

			New(mob/E)
				..()
				if(istype(E, /mob/Enemy/boss))
					var/pick
					pick= pick(1,0)
					if(pick == 1)
						for(var/obj/item/clothes/R in hugeClothesStorage)
							if(E.level >= 20)
								if(R.itemClass == "Legendary")
									src.actualItem = R
									hugeClothesStorage -= R

							else if(abs(R.level-E.level) <= 5)
								src.actualItem = R
								hugeClothesStorage -= R
					else

						for(var/obj/abilities/rings/R in hugeRingStorage)
							if(E.level >= 20)
								if(R.ringColor == "Legendary")
									src.actualItem = R
									hugeRingStorage -= R

							else if(abs(R.level-E.level) <= 5)
								src.actualItem = R
								hugeRingStorage -= R
				else
					for(var/obj/item/I in hugeItemStorage)
						src.actualItem = I
						hugeItemStorage -= I
						break

mob
	proc
		dropOrbs(mob/User/U, mob/Enemy/E)
			var/obj/orbs/largeOrbHP/bigHP
			var/obj/orbs/smallOrbHP/smallHP
			var/obj/orbs/smallOrbMunny/smallMunny
			var/obj/orbs/smallOrbMP/smallMP
			var/obj/orbs/largeOrbMP/largeMP
			var/obj/orbs/largeOrbMunny/largeMunny
			var/obj/orbs/itemOrb/itemOrb

			if(istype(E, /mob/Enemy/boss))
				itemOrb = new(E)
			else
				var/pick
				pick = pick(prob(90);0, prob(5);1)
				if(pick == 1)
					itemOrb = new(E)

			if(E.level <= 15)
				if(istype(E, /mob/Enemy/small/magic))
					smallMP	= new()
					smallMunny = new()
				//world<<"yesh"
				else if(istype(E, /mob/Enemy/boss))
					bigHP = new()
					smallHP	= new()
					smallMunny = new()
					largeMunny = new()
				else
					smallHP	= new()
					smallMunny = new()
			else
				if(istype(E, /mob/Enemy/small/magic))
					largeMP	= new()
					smallMunny = new()
				//world<<"yesh"
				else if(istype(E, /mob/Enemy/boss))
					bigHP = new()
					largeMP	= new()
					smallHP	= new()
					smallHP	= new()
					smallMunny = new()
					largeMunny = new()
					largeMunny = new()
				else
					bigHP	= new()
					smallMunny = new()

			if(bigHP)
				bigHP.loc=locate(E.x, E.y, E.z)
				walk_rand(bigHP,0,7)
			if(smallHP)
				smallHP.loc=locate(E.x, E.y, E.z)
				walk_rand(smallHP,0,7)
			if(smallMunny)
				smallMunny.loc=locate(E.x, E.y, E.z)
				walk_rand(smallMunny,0,7)
			if(largeMunny)
				largeMunny.loc=locate(E.x, E.y, E.z)
				walk_rand(largeMunny,0,7)

			if(smallMP)
				smallMP.loc=locate(E.x, E.y, E.z)
				walk_rand(smallMP,0,7)
			if(largeMP)
				largeMP.loc=locate(E.x, E.y, E.z)
				walk_rand(largeMP,0,7)
			if(itemOrb)
				itemOrb.loc=locate(E.x, E.y, E.z)
				walk_rand(itemOrb,0,7)

			spawn(3)
				walk(bigHP,0)
				walk(smallHP,0)
				walk(smallMunny,0)
				walk(largeMunny,0)
				walk(smallMP,0)
				walk(largeMP,0)
				walk(itemOrb,0)

			spawn(14)
				while(smallMP)
					if(bounds_dist(smallMP, U) < 46)
						if(smallMP && U)// a double check, just in case shit
							spawn()
								walk_to(smallMP,U,0,0,15)
							if(bounds_dist(smallMP,U) < 2)
								U.currentMana +=	smallMP.MP
								del(smallMP)
								if(U.currentMana > U.maxMana)
									U.currentMana = U.maxMana
					sleep(1)

			spawn(14)
				while(largeMP)
					if(bounds_dist(largeMP, U) < 46)
						if(largeMP && U)// a double check, just in case shit
							spawn()
								walk_to(largeMP,U,0,0,15)
							if(bounds_dist(largeMP,U) < 2)
								U.currentMana +=	largeMP.MP
								del(largeMP)
								if(U.currentMana > U.maxMana)
									U.currentMana = U.maxMana
					sleep(1)

			spawn(14)
				while(bigHP)
					//world<<"adasd"
					if(bounds_dist(bigHP, U) < 46)

						if(bigHP && U)// a double check, just in case shit
							spawn()
								walk_to(bigHP,U,0,0,15)
							if(bounds_dist(bigHP,U) < 2)
								U.currentHP +=	bigHP.HP
								del(bigHP)
								if(U.currentHP > U.maxHP)
									U.currentHP = U.maxHP
					sleep(1)
			spawn(14)
				while(smallHP)
					if(bounds_dist(smallHP, U) < 200 )

						if(smallHP && U)// a double check, just in case shit
							spawn()
								walk_to(smallHP,U,0,0,15)
							if(bounds_dist(smallHP,U) < 2)
								U.currentHP +=	smallHP.HP
								del(smallHP)
								if(U.currentHP > U.maxHP)
									U.currentHP = U.maxHP
					sleep(1)

			spawn(14)
				while(smallMunny)
					if(bounds_dist(smallMunny, U) < 200 )

						if(smallMunny && U)// a double check, just in case shit
							spawn()
								walk_to(smallMunny,U,0,0,15)
							if(bounds_dist(smallMunny,U) < 2)
								U.munny +=	smallMunny.munny
								del(smallMunny)
					sleep(1)
			spawn(14)
				while(largeMunny)
					if(bounds_dist(largeMunny, U) < 200 )

						if(largeMunny && U)// a double check, just in case shit
							spawn()
								walk_to(largeMunny,U,0,0,15)
							if(bounds_dist(largeMunny,U) < 2)
								U.munny +=	largeMunny.munny
								del(largeMunny)
					sleep(1)
			spawn(14)
				while(itemOrb)
					if(bounds_dist(itemOrb, U) < 200 )

						if(itemOrb && U)// a double check, just in case shit
							spawn()
								walk_to(itemOrb,U,0,0,15)
							if(bounds_dist(itemOrb,U) < 2)
								if(istype(itemOrb.actualItem, /obj/item/potions))
									U.itemInventory.Add(itemOrb.actualItem)
								else if(istype(itemOrb.actualItem, /obj/item/clothes))
									U.clothesInventory.Add(itemOrb.actualItem)
								else if(istype(itemOrb.actualItem, /obj/abilities/rings))
									U.ringsInventory.Add(itemOrb.actualItem)
								displayNewItem(U, itemOrb.actualItem)
								del(itemOrb)
					sleep(1)



			spawn(200)
				if(bigHP)
					del(bigHP)

				if(smallHP)
					del(smallHP)
				if(smallMunny)
					del(smallMunny)
				if(largeMunny)
					del(largeMunny)
				if(smallMP)
					del(smallMP)
				if(largeMP)
					del(largeMP)
				if(itemOrb)
					del(itemOrb)