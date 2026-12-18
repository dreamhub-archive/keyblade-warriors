var
	list
		hudList = new //where we store attack number and possibly other lil crap.

obj
	lockOnFogTop
		icon='lockOnFog.dmi'
		layer=97
		New(mob/User/U)
			..()
			if(U)
				src.screen_loc="WEST,NORTH to EAST,19"
				src.pixel_y= 70
				U.client.screen+=src
				animate(src, transform= null, pixel_x=0, pixel_y=0, time = 10, loop=1)


	lockOnFogBottom
		icon='lockOnFog.dmi'
		layer=97
		New(mob/User/U)
			..()
			if(U)
				src.screen_loc="WEST,SOUTH to EAST,2"
				src.pixel_y = -70
				U.client.screen += src
				animate(src, transform = null, pixel_x = 0, pixel_y = 0, time = 10, loop = 1)

	attackNumber
		layer = MOB_LAYER+1
		maptext_width = 100
		maptext_width = 100
		New()
			..()
			src.X= src.x
			src.Y= src.y
			src.Z= src.z
			hudList += src

		proc
			activate(obj/O, mob/User/U, var/damage)
				hudList -= O
				O.loc = U.loc
				O.pixel_x = 0
				O.pixel_y = 10
				if(damage > 1)
					O.maptext= "<font face='Bubble' size= 4 color= red><b>[damage]"
				else
					O.maptext= "<font face='Bubble' size= 4 color= yellow><b>[damage]"

				animate(O, transform = null, alpha= 0, pixel_x = rand(-50, 50), pixel_y = rand(30, 40), time = 15, loop = 1, )
				spawn(15)
					if(O && U)
						O.alpha = 255
						U.client.screen -= O
						hudList += O
						O.loc= locate(O.X, O.Y, O.Z)
mob
	var
		targetOverlay// the target image
		lockedOn = 0 // to check if the user has the lock on triggered
		//weaponReach = 40 // this is not used as the writing of this but it can be added in any time
		tmp
			pvpOn=0 // to check if a player has pvp on or not

mob
	var
		tmp
			percentDamage = 100// the percent of damage,

			currentAttackCount =3
		totalAttackCount = 3 // the amount of attacks a user has in a row, starts with 3
	User
		var

			currentAttack
			list
				tmp
					attackList = new()
					//emptyAttackList = new


		proc

			attackAnimation()
				if(src.percentDamage >= 100)
					src.currentAttack = "spinAttk"
					var/count = 0
					for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
						if(P)

							if(src.firstDecision == "sword")
								P.activate(src, "orange")

							else if(src.firstDecision == "shield")
								P.activate(src, "green")
							else if(src.firstDecision == "staff")
								P.activate(src, "blue")
							count++
							if(count == 2)break

				else
					src.currentAttack = pick("jumpAttk", "attack","spinAttk")
				if(src.currentAttack == "jumpAttk")

					animate(src, pixel_y = 7, time = 2)

					spawn(2)
						if(src.client)
							animate(src, pixel_y = 0, time = 4)

				else if(src.currentAttack == "spinAttk")
					var/count = 0
					for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
						if(P)
							P.activate(src.x, src.y, src.z, 16, 5)
							count++
							if(count == 20)break

				//	check="jumpAttk"
				flick("[src.currentAttack]", src)
				//world<<"[src.currentAttack]"
				if(length(src.attackList) == 0)
					src.attackList+="attack"
					src.attackList+="jumpAttk"
					src.attackList+="spinAttk"

			attackAnimationWisdom()
				var/check = 1
				if(length(src.attackList) == 3)
					check=(rand(1,3))

				else if(length(src.attackList) == 2)
					check=(rand(1,2))


				//world<<"[length(src.attackList)]"
				src.currentAttack= src.attackList[check]
				src.attackList -= src.attackList[check]

				if(src.currentAttack == "jumpAttk")

					animate(src, pixel_y = 7, time = 2)

					spawn(2)
						if(src.client)
							animate(src, pixel_y = 0, time = 4)

				else if(src.currentAttack == "spinAttk")
					var/count = 0
					for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
						if(P)
							P.activate(src.x, src.y, src.z, 16, 5)
							count++
							if(count == 20)break

				//	check="jumpAttk"
				flick("[src.currentAttack]", src)
				//world<<"[src.currentAttack]"
				if(length(src.attackList) == 0)
					src.attackList+="attack"
					src.attackList+="jumpAttk"
					src.attackList+="spinAttk"

			warriorAttack() // the attack for the warrior class
				var/weaponEqp = 0
				for(var/obj/item/clothes/I in src.clothesEquipped)
					if(I.bodyPart == "keyblade")
						weaponEqp = 1
				if(weaponEqp == 0)
					src<<sound('errorButton.wav',volume=10)
					src.onscreenText(src.client,"<b><font color= red>No weapon equipped !","14,10", "#FF6666", "3")
					return

				if(src.attacking == 1 || src.frozen == 1)return
				src.attacking = 1
				//src.icon_state=pick("attack","jumpAttk","spinAttk")

				src.attackAnimation()


				view()<<sound('emptySlash.wav',0,0,2,10)
				if(src.currentTarget)
					if(bounds_dist(src, src.currentTarget) <= 100)// here we could replace the distance with a user variable like weapon reach
						src.dir = get_dir(src,src.currentTarget)
						walk_to(src,src.currentTarget,0,0,15)

						if(istype(src.currentTarget, /mob/Enemy/big/melee/bigBodyLvl10) || istype(src.currentTarget, /mob/Enemy/boss/bigBodyBoss))
							if(src.dir == turn(src.currentTarget.dir, 180))
								view()<<sound(pick('hitWood.wav'),0,0,2,30)
								pushBack(src, src.currentTarget.dir, 10)
								src.attacking = 0
								return

						for(var/mob/M in obounds(src, 30))// this is a better spot to replace the distance with weapon reach
							if(istype(M, /mob/Interactive))continue
							if(M != src )
								if(M.blocking == 1)
									src.frozen = 1
									view()<<sound(pick('hitWood.wav'),0,0,2,20)
									src.icon_state = "stunned"
									spawn(25)
										if(src.client)
											src.icon_state = ""
											src.frozen=0
											return
								else
									var/count=0
									for(var/obj/effects/particlesCombat/P in specialEffectsParticlesList)
										if(P)
											P.activate(M.x,M.y, M.z)
											count++
											if(count == 5)break

									var/count2=0
									for(var/obj/effects/particlesCombatClass/P in specialEffectsParticlesList)
										if(P)
											P.activate(M.x,M.y, M.z, src.firstDecision)
											count2++
											if(count2 == 3)break

									var/damage= max(round((src.attack * src.percentDamage/100)) - (M.defense + M.weaponResistance), 1)
									if(src.percentDamage >= 100)
										//world<<"hay2"
										damage = damage*2

									var/critChance = pick(prob(src.criticalPercent);1, 0)
									if(critChance)damage+=src.attack
									for(var/obj/attackNumber/A in hudList)
										A.activate(A, src, damage)
										break
									damageCalc(M, src, damage)
									view()<<sound(pick('hit1.wav', 'hit2.wav', 'hit3.wav'),volume= 15)
									if(src.currentAttack == "spinAttk")
										walk_away(M, src, 1,1,8)
										spawn(8)
											if(M)
												walk(M,0)
									else
										M.pushBack(M, src.dir, 5)
				src.percentDamage=0
				src.percentTimer(src)

				spawn(5)
					if(src.client)
						src.attacking=0


			wisdomAttack()
				//world<<"gaea"
				var/weaponEqp = 0
				for(var/obj/item/clothes/I in src.clothesEquipped)
					if(I.bodyPart == "keyblade")
						weaponEqp = 1
				if(weaponEqp == 0)
					src<<sound('errorButton.wav',volume=10)
					return

				if(src.attacking == 1 || src.frozen == 1)return
				src.attacking = 1
				//src.icon_state=pick("attack","jumpAttk","spinAttk")

				src.attackAnimationWisdom()

				for(var/obj/attackNumber/A in hudList)
					A.activate(A, src)
					break

				src.currentAttackCount--
				view()<<sound('emptySlash.wav',0,0,2,10)
				if(src.currentTarget)
					if(bounds_dist(src, src.currentTarget) <= 100)// here we could replace the distance with a user variable like weapon reach
						src.dir = get_dir(src,src.currentTarget)
						walk_to(src,src.currentTarget,0,0,12)

						if(istype(src.currentTarget, /mob/Enemy/big/melee/bigBodyLvl10) || istype(src.currentTarget, /mob/Enemy/boss/bigBodyBoss))
							if(src.dir == turn(src.currentTarget.dir, 180))
								view()<<sound(pick('hitWood.wav'),0,0,2,30)
								pushBack(src, src.currentTarget.dir, 10)

								if(src.currentAttackCount == 0)
									sleep(src.attackSpeed)
									if(src.client)
										src.currentAttackCount = src.totalAttackCount
										src.attacking=0
								else
									src.attacking=0
								return

						for(var/mob/M in obounds(src, 30))// this is a better spot to replace the distance with weapon reach
							if(M != src )
								if(M.blocking == 1)
									src.frozen = 1
									view()<<sound(pick('hitWood.wav'),0,0,2,20)
									src.icon_state = "stunned"
									spawn(25)
										if(src.client)
											src.icon_state = ""
											src.frozen=0
											return
								else

									var/count=0
									for(var/obj/effects/particlesCombat/P in specialEffectsParticlesList)
										if(P)
											P.activate(M.x,M.y, M.z)
											count++
											if(count == 5)break
									var/count2=0
									for(var/obj/effects/particlesCombatClass/P in specialEffectsParticlesList)
										if(P)
											P.activate(M.x,M.y, M.z, src.firstDecision)
											count2++
											if(count2 == 3)break

									var/damage = max(src.attack - (M.defense + M.weaponResistance), rand(1,2))
									damageCalc(M, src, damage)
									for(var/obj/attackNumber/A in hudList)
										A.activate(A, src, damage)
										break
									view()<<sound(pick('hit1.wav', 'hit2.wav', 'hit3.wav'),volume= 15)
									if(src.currentAttack == "spinAttk")
										walk_away(M, src, 1,1,8)
										spawn(8)
											if(M)
												walk(M,0)
									else
										M.pushBack(M, src.dir, 3)

				if(src.currentAttackCount == 0)
					src.attackTimer(src)
					spawn(src.attackSpeed)
						if(src.client)
							src.currentAttackCount = src.totalAttackCount
							src.attacking=0

				else
					spawn(5)
						if(src.client)
							src.attacking=0


		verb
			meleeAttack()
				if(src.firstDecision == "sword")
					src.warriorAttack()
				else if(src.firstDecision == "shield")
					src.wisdomAttack()
				else if(src.firstDecision == "staff")
					src.wisdomAttack()

			lockOn()
				if(src.lockedOn == 1 )
					del(src.targetOverlay)
					src.lockedOn = 0
					for(var/obj/lockOnFogTop/T in src.client.screen)
						animate(T, transform= null, pixel_x=0, pixel_y=100, time = 15, loop=1)
						spawn(15)
							if(src.client)
								src.client.screen-=T
								del(T)

					for(var/obj/lockOnFogBottom/T in src.client.screen)
						animate(T, transform= null, pixel_x=0, pixel_y=-100, time = 15, loop=1)
						spawn(15)
							if(src.client)
								src.client.screen-=T
								del(T)

				else
					if(src.currentTarget)
						if(src.currentTarget in view(src))
							del(src.targetOverlay)
							src.lockedOn = 1
							new/obj/lockOnFogTop(src)
							new/obj/lockOnFogBottom(src)
							src.targetOverlay= image('target2.dmi',src.currentTarget, "1")
							src<< src.targetOverlay


mob
	proc
		cycleTargets(mob/User/U)
			var/distance=999
			if(U.lockedOn == 0)
				if(U.currentTarget)
					for(var/mob/M in obounds(U, 100) )
						if(istype(M, /mob/Interactive))continue
						if(M && M != U  )
							if(bounds_dist(U,M) < bounds_dist(U,U.currentTarget))
								if(M.client)
									if(M.pvpOn)
										U.currentTarget = M

								else
									U.currentTarget = M

				else

					for(var/mob/M in obounds(U, 100) )
						if(istype(M, /mob/Interactive))continue
						if(bounds_dist(U,M)< distance)
							if(M && M!= U )
								if(M.client)
									if(M.pvpOn)
										U.currentTarget = M
										distance = bounds_dist(U,M)

								else
									U.currentTarget = M
									distance = bounds_dist(U,M)


				del(U.targetOverlay)

				U.targetOverlay= image('target2.dmi',U.currentTarget, "2")
				U<< U.targetOverlay
			else
				if(U.currentTarget in oview(U))
					//world<<"ok"
				else
					U.currentTarget= null
					U.lockedOn=0
					if(U.targetOverlay)
						del(U.targetOverlay)
					for(var/obj/lockOnFogTop/T in src.client.screen)
						animate(T, transform= null, pixel_x=0, pixel_y=100, time = 15, loop=1)
						spawn(15)
							src.client.screen-=T
							del(T)

					for(var/obj/lockOnFogBottom/T in src.client.screen)
						animate(T, transform= null, pixel_x=0, pixel_y=-100, time = 15, loop=1)
						spawn(15)
							src.client.screen-=T
							del(T)
			spawn(5)
				cycleTargets(U)



		togglePvp()
			if(src.pvpOn)
				src.pvpOn = 0
				src.onscreenText(src.client,"<b> PVP turned OFF !</b>","15,10", "yellow", "2")
				for(var/obj/hudMeters/userName/Wb in src.uselessOverlays)
					src.overlays -= Wb
					Wb.maptext="<b><font face=\"Verdana\" align=center size=2  color=white>[src]</font></b>"
					src.overlays += Wb
					break
				for(var/obj/hudMeters/pvpToggleButton/Wb in src.client.screen)
					Wb.icon_state= "4"

			else
				src.pvpOn = 1
				src.onscreenText(src.client,"<b> PVP turned ON !</b>","15,10", "yellow", "2")
				for(var/obj/hudMeters/userName/Wb in src.uselessOverlays)
					src.overlays -= Wb
					Wb.maptext="<b><font face=\"Verdana\" align=center size=2  color=red>[src]</font></b>"
					src.overlays += Wb
					break
				for(var/obj/hudMeters/pvpToggleButton/Wb in src.client.screen)
					Wb.icon_state= "41"