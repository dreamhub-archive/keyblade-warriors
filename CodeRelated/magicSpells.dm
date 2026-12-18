var
	list
		magicList = new// to store all the magic skills for use at runtime, so we
		emptyObjs = new// this is used in commandsGUI for objs that are created new

obj

	var
		fireDamage=1
		blizzardDamage=1
		thunderDamage=1
		spellPower// the spell power, this is used for cure spells for now
		waitTime// how long before the spell can be used again this goes with user magicActivated, not used anywhere yet
		MPconsumption // how much mp the skill takes
		var/tmp/mob/Owner
		X// the initial coordinates of the obj where it;s created. this is used in other objs that are used at runtime
		Y
		Z

		tmp
			active=0// to check when the skills is in use. This is used in while loops like in the fireRing, remember
	empty
		New()

			..()
			src.X=src.x
			src.Y=src.y
			src.Z=src.z
			emptyObjs.Add(src)

		proc
			use()


	magic

/*this is for handling the spells in the inventory*/
		magicCommands
			useButtonMagic
				layer=73
				alpha=223
				var/obj/magic/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="use1"
				New(obj/magic/I, mob/User/U)
					..()
					if(U)
						for(var/obj/magic/magicCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
						for(var/obj/item/itemCommands/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC
						src.tempI= I
						src.screen_loc= "14,7"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					usr<<sound('bbs confirm.wav',volume=20)
					src.icon_state="use12"
					spawn(1)
						src.icon_state="use1"
						src.tempI.use(usr, src.tempI)


				MouseEntered()

					..()
					//
					alpha=255

				MouseExited()

					..()
					src.icon_state="use1"
					alpha=220

			slotButtonMagic
				layer=73
				alpha=223
				var/obj/magic/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="slot1"
				New(obj/magic/I, mob/User/U)
					..()
					if(U)
						src.tempI= I
						src.screen_loc= "14,6:16"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)
				Click()
					src.icon_state="slot12"
					spawn(1)
						src.icon_state="slot1"
					..()
					usr<<sound('bbs confirm.wav',volume=20)

					for(var/i=1; i <= usr.magicSlots.len; i++)
						if(src.tempI == usr.magicSlots[i])
							usr.magicSlots[i] = null
							usr.onscreenText(usr.client,"Item successfully removed from slot \[[i]]\ !","8:-15,4:10", "red", "1")

							for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)
								if(N.itemNeeded == src.tempI ) N.maptext="<b><font size =1>[src.tempI.name]</b></font>"
							return

					for(var/i = 1; i <= usr.magicSlots.len; i++)
						if(usr.magicSlots[i] == null)
							usr.magicSlots[i] = src.tempI
							usr.onscreenText(usr.client,"Item successfully added in slot \[[i]]\  !","9:-20,4:10", "yellow", "1")
							for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)// this will update the obj text in the users screen to yellow
								if(N.itemNeeded == src.tempI )
									for(var/j=1; j<=usr.magicSlots.len; j++)
										if(N.itemNeeded == usr.magicSlots[j])
											N.maptext="<b><font color=yellow size =1>[N.itemNeeded]\[[j]\]</b></font>"
							return
					usr.onscreenText(usr.client,"All slots occupied, empty a slot !","9:-15,4:10", "Red", "1")
				MouseEntered()

					..()
					//
					alpha=255

				MouseExited()

					..()
					src.icon_state="slot1"
					alpha=220








// magic START HERE, im making it so there are two objs for every skill, it makes things easier at least from what i can tell right now

		proc
			use(mob/User/Own)

				if(Own.attacking == 1 )return 0

				else
					if(Own.currentMana >= src.MPconsumption )
						Own.currentMana -= src.MPconsumption
						for(var/obj/attackNumber/A in hudList)
							A.activate(A, usr)
							break
						/*Own.currentAttackCount-- // this is for the old combat

						if(Own.currentAttackCount == 0)
							Own.attacking = 1
							Own.attackTimer(Own)
							spawn(Own.attackSpeed)
								if(Own.client)
									Own.currentAttackCount = Own.totalAttackCount
									Own.attacking=0*/
						Own.attacking = 1
						spawn(5)
							if(Own)
								Own.attacking = 0
						return 1


					else
						return 0


		fire
			name="Fire"
			icon='magicHud.dmi'
			icon_state= "fire"
			layer=74
			description = "<b><font color=#FBFF77 > Fire: </b> A fireball that follows a straight path, does not execute sharp turns. Can only hit one target."
			use(mob/User/U)
				for(var/obj/magic/fireNew/F in magicList)
					if(F && U)
						F.use(U)
						break


		fireNew
			density=1
			name="Fire"
			icon='fireSpell.dmi'
			fireDamage=8
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=35
			bound_width=35
			waitTime=4
			MPconsumption=1





			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own)
				var/check=..(Own)
				if(check == 1)
					if(Own)
						src.Owner=Own
						flick("magic", Own )
						magicList-=src
						for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
							if(P)
								P.activate(Own, "orange")
								break
						spawn(2)
							if(Own)
								activateFire(Own, src)
								var/count=0
								for(var/obj/effects/particles/P in specialEffectsParticlesList)
									if(P)
										if(src)
											P.activate(src.x,src.y, src.z)
											count++
											if(count==15)break
											sleep(1)

			Bump(mob/M)


				..()
				spawn()
					if(ismob(M))
						if(M != src.Owner)
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z)
										break
								M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

						else
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z)
										break


								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

					else

						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z)
									break


							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
							walk(src,0)
		fira
			name="Fira"
			icon='magicHud.dmi'
			icon_state= "fire"
			layer=74
			description = "<b><font color=#FBFF77 > Fira: </b> A fireball that follows a straight path, does not execute sharp turns. Can only hit one target."
			use(mob/User/U)
				for(var/obj/magic/firaNew/F in magicList)
					if(F && U)
						F.use(U)
						break


		firaNew
			density=1
			name="Fira"
			icon='firaSpell.dmi'
			fireDamage=10
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=40
			bound_width=40
			waitTime=4
			MPconsumption=2





			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own)
				var/check=..(Own)
				if(check == 1)

					if(Own)
						src.Owner=Own
						flick("magic", Own )
						magicList-=src
						for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
							if(P)
								P.activate(Own, "orange")
								break
						spawn(2)
							if(Own)
								activateFire(Own, src)
								var/count=0
								for(var/obj/effects/particles/P in specialEffectsParticlesList)
									if(P)
										if(src)
											P.activate(src.x,src.y, src.z,"fira")
											count++
											if(count==15)break
											sleep(1)
					else
						return
			Bump(mob/M)


				..()
				spawn()
					if(ismob(M))
						if(M != src.Owner)
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z,"6","fira2")
										break
								M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

						else
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z,"6","fira2")
										break


								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

					else

						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"6","fira2")
									break


							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
							walk(src,0)

		firaga
			name="Firaga"
			icon='magicHud.dmi'
			icon_state= "fire"
			layer=74
			description = "<b><font color=#FBFF77 > Firaga: </b> A fireball that follows a straight path, does not execute sharp turns. Can only hit one target."
			use(mob/User/U)
				for(var/obj/magic/firagaNew/F in magicList)
					if(F && U)
						F.use(U)
						break


		firagaNew
			density=1
			name="Firaga"
			icon='firagaSpell.dmi'
			fireDamage=20
			bound_x=0
			bound_y=0
			pixel_x=-10
			pixel_y=-10
			bound_height=50
			bound_width=50
			waitTime=4
			MPconsumption=3





			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own)
				var/check=..(Own)
				if(check == 1)
					if(Own)
						src.Owner=Own
						flick("magic", Own )
						magicList-=src
						for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
							if(P)
								P.activate(Own, "orange")
								break
						spawn(2)
							if(Own)
								activateFire(Own, src)
								var/count=0
								for(var/obj/effects/particles/P in specialEffectsParticlesList)
									if(P)
										if(src)
											P.activate(src.x,src.y, src.z,"fira2")
											count++
											if(count==15)break
											sleep(1)
					else
						return
			Bump(mob/M)


				..()
				spawn()
					if(ismob(M))
						if(M != src.Owner)
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z,"4","fira2")
										break
								M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

						else
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z,"4","fira2")
										break


								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

					else

						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"4","fira2")
									break


							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
							walk(src,0)



		ifrit

			name="Ifrit"
			icon='magicHud.dmi'
			icon_state= "ifrit"
			layer=74
			description = "<b><font color=#FBFF77 > Ifrit: </b> Summon a powerful fire monster."
			use(mob/User/U)
				if(src.active)
					U.onscreenTextFadeIn(U.client,"You must wait a while before summoning [src.name] again.","8,11", "red", "2")
					return
				else
					src.active=1
					spawn()
						for(var/obj/magic/ifritNew/F in magicList)
							if(F && U)
								F.use(U)
								break

					spawn(300)
						src.active=0

		ifritNew
			density=1
			name="Firaga"
			icon='ifritAnimation.dmi'
			fireDamage=10
			bound_x=0
			bound_y=0
			pixel_x=-10
			pixel_y=-10
			bound_height=100
			bound_width=317
			waitTime=4
			MPconsumption=30
			layer=MOB_LAYER+1
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own)
				src.MPconsumption = Own.maxMana
				var/check=..(Own)
				if(check == 1)
					if(Own)
						src.Owner=Own
						flick("heal2", Own )
						magicList-=src
						for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
							if(P)
								P.activate(Own, "orange")
								break
						spawn(2)
							if(Own)
								src.loc= locate(Own.x-3, Own.y-5, Own.z)
								src.icon_state="animate"
								activateIfrit(Own, src)


								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z,"6","fira2")
										break
					else
						return

		hellFire
			density=0
			name="Hell Fire"
			icon='fireRock.dmi'
			fireDamage=10
			bound_x=0
			bound_y=0
			pixel_x=-10
			pixel_y=-10
			bound_height=50
			bound_width=50
			waitTime=4
			MPconsumption=4
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(var/mob/O)
				spawn(rand(1,15))
					magicList -= src
					src.pixel_y=500
					if(O.currentTarget)
						src.loc=locate(rand(O.currentTarget.x-5,O.currentTarget.x+5),rand(O.currentTarget.y-4,O.currentTarget.y+4),O.currentTarget.z)
						animate(src, pixel_y=0, time=10, loop=1)
						spawn(10)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"big","fira2")
									break


							for(var/mob/M in obounds(src,5))
								if(M != O)
									M.damageCalc(M, O, max((O.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							src.loc= locate(src.X, src.Y, src.Z)
							magicList += src
					else
						src.loc=locate(rand(O.x-10,O.x+10),rand(O.y-10,O.y+7),O.z)
						animate(src, pixel_y=0, time=10, loop=1)
						spawn(10)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"big","fira2")
									break


							for(var/mob/M in src.loc)
								M.damageCalc(M, O, max((O.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							src.loc= locate(src.X, src.Y, src.Z)
							magicList += src

		fireRing
			name="Fire Ring"
			icon='magicHud.dmi'
			icon_state= "fireRing"
			layer=74
			description = "<b><font color=#FBFF77 > Fire Ring: </b>Creates a burning ring that spirals around the user, inflicting nearby enemies with Fire damage. Can also be used as a Combo Finisher"
			use(mob/User/U)
				for(var/obj/magic/fireRingNew/F in magicList)
					if(F && U)
						F.use(U)
						break
		fireRingNew
			density=1
			name="Fire Ring"
			icon='fireRing.dmi'
			pixel_x=-22
			pixel_y=-23
			waitTime=10
			fireDamage=1
			description = "<b><font color=#FBFF77 > Fire Ring: </b> A fire ring that wraps around the user. Does small, continuous damage for 60s."
			MPconsumption=2



			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own)
				var/check=..(Own)
				if(check == 1)
					if(Own)
						magicList-=src
						src.active=1
						spawn()
							for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
								if(P)
									P.activate(Own, "orange")
									break
							flick("heal2", Own )
							activateFireRing(Own, src)
							var/count=0
							for(var/obj/effects/particles/P in specialEffectsParticlesList)
								if(P)
									if(src)
										P.activate(src.x,src.y, src.z)
										count++
										if(count==15)break
										sleep(1)


		blizzard
			name="Blizzard"
			icon='magicHud.dmi'
			icon_state= "blizzard"
			layer=74
			description = "<b><font color=#FBFF77 > Blizzard: </b> Short-range attack that flings 3 ice crystals, covering a conical area. Increased power widens the cone. Attack can be parried by blocking."
			MPconsumption=1
			use(mob/User/U)
				var/check=..(U)
				if(check == 1)
					var/tmp/count=0
					if(U.dir == NORTH)
						for(var/obj/magic/blizzardNew/F in magicList)
							if(F && U)
							//	world<<"[count]"
								if(count == 0)
									magicList-=F
									F.use(U, NORTH)

								else if(count == 1)
									magicList-=F
									F.use(U, NORTHWEST)
								else if(count == 2)
									magicList-=F
									F.use(U, NORTHEAST)
								else if(count == 3)
									count=0
									break
								count++
					else if(U.dir == SOUTH)
						for(var/obj/magic/blizzardNew/F in magicList)
							if(F && U)
								if(count == 0)
									magicList-=F
									F.use(U, SOUTH)
								else if(count == 1)
									magicList-=F
									F.use(U, SOUTHWEST)
								else if(count == 2)
									magicList-=F
									F.use(U, SOUTHEAST)
								else if(count == 3)
									count=0
									break
								count++
					else if(U.dir == WEST)
						for(var/obj/magic/blizzardNew/F in magicList)
							if(F && U)
								if(count == 0)
									magicList-=F
									F.use(U, WEST)
								else if(count == 1)
									magicList-=F
									F.use(U, SOUTHWEST)
								else if(count == 2)
									magicList-=F
									F.use(U, NORTHWEST)
								else if(count == 3)
									count=0
									break
								count++
					else if(U.dir == EAST)
						for(var/obj/magic/blizzardNew/F in magicList)
							if(F && U)
								if(count == 0)
									magicList-=F
									F.use(U, EAST)
								else if(count == 1)
									magicList-=F
									F.use(U, SOUTHEAST)
								else if(count == 2)
									magicList-=F
									F.use(U, NORTHEAST)
								else if(count == 3)
									count=0
									break
								count++

		blizzardNew
			density=1
			name="Blizzard"
			icon='blizzard.dmi'
			blizzardDamage=2
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=35
			bound_width=35
			waitTime=4






			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/User/Own, var/direction)
				if(Own)
					src.Owner=Own
					for(var/obj/effects/magicGlow/P in specialEffectsParticlesList)
						if(P)
							P.activate(Own, "lightBlue")
							break
					flick("magic", Own )


					spawn(2)
						if(Own)
							var/count=0
							activateBlizzard(Own, src, direction)
							for(var/obj/effects/particles/P in specialEffectsParticlesList)
								if(P)
									if(src)
										P.activate(src.x,src.y, src.z, "snowFlake")
										count++
										if(count==15)break
										sleep(1)

			Bump(mob/M)


				..()
				spawn()
					if(ismob(M))
						if(M != src.Owner)
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z, "5","snowFlake")
										break
								if(M.blocking==1)
									walk_away(src,M,1000,0,13)
									src.Owner=M

								else
									M.damageCalc(M, src.Owner, max((Owner.maxMana + src.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))

									src.loc=locate(src.X, src.Y, src.Z)
									magicList+=src
									walk(src,0)

						else
							if(src)
								for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
									if(P)
										P.activate(src.x,src.y,src.z, "5","snowFlake")
										break


								src.loc=locate(src.X, src.Y, src.Z)
								magicList+=src
								walk(src,0)

					else

						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z, "5","snowFlake")
									break


							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
							walk(src,0)









		proc // the procs for each of the magic skills
			activateFire(mob/Owner, obj/magic/F)

				var/count=0
				for(var/obj/effects/particles/P in specialEffectsParticlesList)
					if(P)
						P.activate(Owner.x,Owner.y, Owner.z)
						count++
						if(count==20)break





				switch(Owner.dir)
					if(NORTH)
						F.loc = locate(Owner.x, Owner.y+1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)



					if(SOUTH)
						F.loc = locate(Owner.x, Owner.y-1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)



					if(WEST)
						F.loc = locate(Owner.x-1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)




					if(EAST)
						F.loc = locate(Owner.x+1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)



				if(Owner.lockedOn)
					var/direct=get_dir(Owner,Owner.currentTarget)
					Owner.dir= direct
					walk(F,direct,0,13)
					spawn(20)
						if(F)
							if(F in magicList)return
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F
							walk(F,0)

				else
					F.dir = Owner.dir
					walk(F,F.dir,0,13)

					spawn(20)
						if(F)
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F
							walk(F,0)


			activateIfrit(mob/M, obj/magic/F)
				var/list/tmp/eyeList=new
				var/count=0
				var/mob/User/U
				F.active=1
				spawn(1)
					while(F.active==1)
						for(U in view(M))
							eyeList+=U
							U.client.eye =locate(rand(U.x, U.x+1), rand(U.y-1, U.y+1), U.z)
						sleep(1)

					for(U in eyeList)
						eyeList-=U
						U.client.eye=U

				spawn(50)
					for(var/obj/magic/hellFire/H in magicList)

						H.use(M)
						count++
						if(count==100)break
				spawn(100)
					F.active=0
					F.loc=locate(F.X, F.Y, F.Z)
					magicList+=F
					F.icon_state=""

			activateFireRing(mob/User/Owner, obj/magic/F)
				Owner.overlays += F
				spawn(60)
					if(F && Owner)
						Owner.overlays -= F
						F.loc=locate(F.X, F.Y, F.Z)
						magicList+=F
						F.active=0
				while(F.active == 1)

					for(var/mob/M in obounds(Owner, 20))
						if(M != Owner)
							M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							if(istype(M, /mob/Enemy/small))
								step_away(M,Owner,2,0)

					sleep(8)



			activateBlizzard(mob/Owner, obj/magic/F, var/direction)

				var/count=0
				for(var/obj/effects/particles/P in specialEffectsParticlesList)
					if(P)
						P.activate(Owner.x,Owner.y, Owner.z, "snowFlake")
						count++
						if(count==20)break





				switch(Owner.dir)
					if(NORTH)
						F.loc = locate(Owner.x, Owner.y+1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)



					if(SOUTH)
						F.loc = locate(Owner.x, Owner.y-1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)



					if(WEST)
						F.loc = locate(Owner.x-1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)




					if(EAST)
						F.loc = locate(Owner.x+1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))

									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									walk(F,0)




				F.dir = direction
				walk(F,F.dir,0,10)

				spawn(30)
					if(F)
						if(F in magicList)return
						F.loc=locate(F.X, F.Y, F.Z)
						magicList+=F
						walk(F,0)



		thunder
			name="Thunder"
			icon='magicHud.dmi'
			icon_state= "thunder"
			layer=74
			MPconsumption = 2
			thunderDamage=6
			description = "<b><font color=#FBFF77 > Thunder: </b> Creates flashes of lightening around the user or the locked-on target. Increased power improves the range. This spell can damage several targets."
			use(mob/User/U)
				var/check=..(U)
				if(check == 1)

					spawn()
						var/count=0
						for(var/obj/magic/thunderNew/F in magicList)
							if(count == 5)break
							count++
							F.use(U, src.thunderDamage, 1)
		thundara
			name="Thundara"
			icon='magicHud.dmi'
			icon_state= "thunder"
			layer=74
			MPconsumption = 4
			thunderDamage=10
			description = "<b><font color=#FBFF77 > Thundara: </b> Creates flashes of lightening around the user or the locked-on target. Increased power improves the range. This spell can damage several targets."
			use(mob/User/U)
				var/check=..(U)
				if(check == 1)

					spawn()
						var/count=0
						for(var/obj/magic/thunderNew/F in magicList)
							if(count == 5)break
							count++
							F.use(U, src.thunderDamage, 2)
		thundaga
			name="Thundagra"
			icon='magicHud.dmi'
			icon_state= "thunder"
			layer=74
			MPconsumption = 6
			thunderDamage=15
			description = "<b><font color=#FBFF77 > Thundaga: </b> Creates flashes of lightening around the user or the locked-on target. Increased power improves the range. This spell can damage several targets."
			use(mob/User/U)
				var/check=..(U)
				if(check == 1)
					spawn()
						var/count=0
						for(var/obj/magic/thunderNew/F in magicList)
							if(count == 5)break
							count++
							F.use(U, src.thunderDamage, 3)
		thunderNew
			density=0
			name="Thunder"
			icon='thunder.dmi'
			bound_x=0
			bound_y=0
			pixel_x=-10
			pixel_y=-10
			bound_height=50
			bound_width=50
			waitTime=4
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)
			use(var/mob/O, var/damage, var/newIcon)
				src.thunderDamage = damage
				flick("heal2", O )
				if(newIcon == 1)
					src.icon = 'thunder.dmi'
				else if(newIcon == 2)
					src.icon = 'thundara.dmi'
				else if(newIcon == 3)
					src.icon = 'thundaga.dmi'
				spawn(rand(1,15))
					magicList -= src
					if(O.currentTarget)
						src.loc=locate(rand(O.currentTarget.x-1,O.currentTarget.x+1),rand(O.currentTarget.y-1,O.currentTarget.y+1),O.currentTarget.z)
						spawn(10)
							/*for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"big","fira2")
									break*/
							for(var/mob/M in obounds(src,6))
								if(M != O)
									M.damageCalc(M, O, max((O.maxMana + src.thunderDamage) - (M.defense + M.thunderResistance), rand(1,2)))
							src.loc= locate(src.X, src.Y, src.Z)
							magicList += src
					else
						src.loc=locate(rand(O.x-2,O.x+2),rand(O.y-2,O.y+2),O.z)
						animate(src, pixel_y=0, time=10, loop=1)
						spawn(10)
						/*	for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"big","fira2")
									break*/

							for(var/mob/M in obounds(src,6))
								if(M != O)
									M.damageCalc(M, O, max((O.maxMana + src.thunderDamage) - (M.defense + M.thunderResistance), rand(1,2)))
							src.loc= locate(src.X, src.Y, src.Z)
							magicList += src

		cure
			name="Cure"
			icon='magicHud.dmi'
			icon_state= "cure"
			layer=74
			spellPower = 5
			MPconsumption = 1
			description = "<b><font color=#FBFF77 > Cure: </b> Restores a character’s and his allies' HP . Best used at a distance from the battle action, as it has a short preparatory stage."
			use(mob/User/U)
				var/check=..(U)
				if(check == 1)

					spawn()
						for(var/obj/effects/healingGlow/P in specialEffectsParticlesList)
							if(P)
								P.activate(U, src)
								break
						U.icon_state = "heal2"
						U.frozen=1
						var/count = 0
						for(var/obj/effects/healingParticles/P in specialEffectsParticlesList)
							if(P)
								P.activate(U.x, U.y, U.z,src,"cure")
								count++
								if(count == 15)break
						spawn(5)
							if(U.client)
								U.icon_state = ""
								U.frozen=0


						var/amount = (src.spellPower + U.maxMana)
						U.currentHP += amount
						if(U.currentHP > U.maxHP)
							U.currentHP = U.maxHP

						for(var/mob/A in U.allyList)
							A.currentHP += (amount/2)
							if(A.currentHP > A.maxHP)
								A.currentHP = A.maxHP
							for(var/obj/effects/healingParticles/P in specialEffectsParticlesList)
								if(P)
									P.activate(A.x, A.y, A.z,src,"cure")
									count++
									if(count == 15)break

		goofyTornado
			name="Tornado"
			icon='magicHud.dmi'
			icon_state= "tornado"
			layer=74
			MPconsumption = 1
			spellPower = 2
			var/tmp/activated = 0
			description = "<b><font color=#FBFF77> Goofy Tornado: </b> Whirl after an enemy, using your Keyblade to attack."
			use(mob/User/U)
				if(src.activated)return
				var/check=..(U)
				if(check == 1)
					spawn()

						src.activated = 1
						var/obj/overlay = new
						overlay.layer = MOB_LAYER+1
						overlay.icon = 'goofyTornado.dmi'
						U.overlays += overlay
						U.icon_state= "spinAttk"
						U.step_size=15
						spawn(60)
							if(U)
								U.overlays -= overlay
								U.icon_state= ""
								U.step_size=U.moveSpeed
								src.activated = 0
						while(src.activated)
							for(var/mob/Enemy/E in oview(U))
								if(bounds_dist(U, E) <=10)
									view(U)<<sound(pick('hit1.wav', 'hit2.wav', 'hit3.wav'),volume= 15)
									var/damage= (U.attack+spellPower)/2 - (E.defense + E.weaponResistance)
									U.damageCalc(E, U, damage)
									U.pushBack(E, U.dir, 15)
							sleep(5)



