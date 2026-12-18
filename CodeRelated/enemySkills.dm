mob
	Enemy
		proc
			activateThunder()
				var/count=0
				for(var/obj/magic/thunderNew/F in magicList)
					if(count == 3)break
					count++
					F.use(src, 4, 1)
			activateThundara()
				var/count=0
				for(var/obj/magic/thunderNew/F in magicList)
					if(count == 3)break
					count++
					F.use(src, 6, 2)
			activateThundaga()
				var/count=0
				for(var/obj/magic/thunderNew/F in magicList)
					if(count == 3)break
					count++
					F.use(src, 10, 3)

			activateBlizzard()
				for(var/obj/enemySkills/blizzardRhapsody/F in magicList)
					//world<<"hey"
					if(F)
						F.use(src)
						break
			activateBlizzara()
				for(var/obj/enemySkills/blizzaraRhapsody/F in magicList)
					//world<<"hey"
					if(F)
						F.use(src)
						break
			activateBlizzaga()
				for(var/obj/enemySkills/blizzagaRhapsody/F in magicList)
					//world<<"hey"
					if(F)
						F.use(src)
						break

			activateFire()
				for(var/obj/enemySkills/fireNocturne/F in magicList)
						//world<<"hey"
					if(F)
						F.use(src)
						break

			activateFira()
				for(var/obj/enemySkills/firaNocturne/F in magicList)
						//world<<"hey"
					if(F)
						F.use(src)
						break

			activateFiraga()
				for(var/obj/enemySkills/firagaNocturne/F in magicList)
						//world<<"hey"
					if(F)
						F.use(src)
						break

obj
	enemySkills
		proc
			use()

		fireNocturne
			density=1
			name="Fire"
			icon='fireSpell.dmi'
			fireDamage=4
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

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateFire(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z)
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z)
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return
		firaNocturne
			density=1
			name="Fire"
			icon='firaSpell.dmi'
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

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateFire(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"6","fira2")
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z,"6","fira2")
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return

		firagaNocturne
			density=1
			name="Fire"
			icon='firagaSpell.dmi'
			fireDamage=16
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

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateFire(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z,"4","fira2")
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z,"4","fira2")
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return


		proc // the procs for each of the magic skills
			activateFire(mob/Owner, obj/F)


				switch(Owner.dir)
					if(NORTH)
						F.loc = locate(Owner.x, Owner.y+1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
									//world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F

									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(SOUTH)
						F.loc = locate(Owner.x, Owner.y-1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(WEST)
						F.loc = locate(Owner.x-1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(EAST)
						F.loc = locate(Owner.x+1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.fireDamage) - (M.defense + M.fireResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



				if(Owner.lockedOn)
					walk_towards(F,Owner.currentTarget,0,6)

					spawn(20)
						if(F)
							walk(F,0)
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F

				else
					F.dir = Owner.dir
					walk(F,F.dir,0,6)

					spawn(20)
						if(F)
							walk(F,0)
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F



		blizzardRhapsody
			density=1
			name="Blizzard"
			icon='blizzard.dmi'
			blizzardDamage=5
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=35
			bound_width=35
			waitTime=4
			MPconsumption=0
			New()
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateBlizzardRap(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z, "5","snowFlake")
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z, "5","snowFlake")
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return

		blizzaraRhapsody
			density=1
			name="Blizzard"
			icon='blizzara.dmi'
			blizzardDamage=10
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=35
			bound_width=35
			waitTime=4
			MPconsumption=0
			New()
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateBlizzardRap(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z, "5","snowFlake")
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z, "5","snowFlake")
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return
		blizzagaRhapsody
			density=1
			name="Blizzard"
			icon='blizzara.dmi'
			blizzardDamage=15
			bound_x=0
			bound_y=0
			step_x=10
			step_y=20
			bound_height=35
			bound_width=35
			waitTime=4
			MPconsumption=0
			New()
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				magicList.Add(src)

			use(mob/Own)
				if(Own)
					src.Owner=Own
					magicList-=src
					activateBlizzardRap(Own, src)
				else
					return

			Bump(mob/M)
				..()
				if(ismob(M))
					if(istype(M, /mob/Enemy))
						//world<<"adasda"
						walk(src,0)
						src.loc=locate(src.X, src.Y, src.Z)
						magicList+=src
						return
					else
						//world<<"[M.name]"
						//world<<"[src.Owner.name]"
						if(src)
							for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
								if(P)
									P.activate(src.x,src.y,src.z, "5","snowFlake")
									break
							M.damageCalc(M, src.Owner, max((Owner.maxMana + src.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
				else
					if(src)
						for(var/obj/effects/explosionSmall/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y,src.z, "5","snowFlake")
								break

							walk(src,0)
							src.loc=locate(src.X, src.Y, src.Z)
							magicList+=src
						return
		proc // the procs for each of the magic skills
			activateBlizzardRap(mob/Owner, obj/F)
				switch(Owner.dir)
					if(NORTH)
						F.loc = locate(Owner.x, Owner.y+1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
									//world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F

									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(SOUTH)
						F.loc = locate(Owner.x, Owner.y-1, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(WEST)
						F.loc = locate(Owner.x-1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



					if(EAST)
						F.loc = locate(Owner.x+1, Owner.y, Owner.z)
						for(var/mob/M in F.loc)
							if(ismob(M))
								if(istype(M, /mob/Enemy))
								//	world<<"adasda"
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F
									return
								else if(M != Owner)
									M.damageCalc(M, Owner, max((Owner.maxMana + F.blizzardDamage) - (M.defense + M.blizzardResistance), rand(1,2)))
									walk(F,0)
									F.loc=locate(F.X, F.Y, F.Z)
									magicList+=F



				if(Owner.lockedOn)
					walk_towards(F,Owner.currentTarget,0,6)

					spawn(20)
						if(F)
							walk(F,0)
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F

				else
					F.dir = Owner.dir
					walk(F,F.dir,0,6)

					spawn(20)
						if(F)
							walk(F,0)
							F.loc=locate(F.X, F.Y, F.Z)
							magicList+=F


		enemyThunderNew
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
									if(istype(M, /mob/Enemy))continue
									else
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