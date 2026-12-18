
mob
	Enemy
		Move()
			if(src.frozen == 1)return

			..()
mob
	Enemy
		proc
			activatelowLevelHeartLess(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(6,E))
							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=1)
							if(E && E.currentTarget) // a double check, just in case shit
								spawn()
									flick("goDown", E)
									E.icon_state="move"
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,0,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget) >= 200)
							E.icon_state=""
							spawn()
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) < E.rangeOfAttack)
							walk(E,0)
							E.icon_state=""

							shadowEngageTarget(E,E.currentTarget)

					sleep(rand(E.attackSpeed))




			shadowEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,MTarget) < E.rangeOfAttack)
					E.icon_state=""
					//var/check
					if(E && MTarget) // another check, just in case shit shit
						/*check=pick(prob(40);1,0)
						if(check == 1)
							E.frozen=1
							E.blocking=1
							E.icon_state="block"
							sleep(20)
							E.icon_state=""
							E.frozen=0
							E.blocking=0
							return*/
						E.attacking=1
						flick(pick("attack1","attack2"),E)
						spawn(5)
							if(MTarget)
								if(MTarget.blocking==1)
									E.frozen=1
									E.icon_state="stunned"
									spawn(25)
										E.frozen=0
										E.icon_state=""

								else
									if(bounds_dist(E,MTarget) < E.rangeOfAttack)
										damageCalc(MTarget, E,  max(E.attack - (MTarget.defense + MTarget.weaponResistance), rand(1,2)))

							E.attacking=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+10))


			activatelowRedNocturne(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(10,E))

							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=10)

							if(E && E.currentTarget) // a double check, just in case
								spawn()
									E.icon_state="move"
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,2,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget)<10)
							spawn()
								walk_away(E,E.currentTarget, 2,2,12)

						else if(bounds_dist(E,E.currentTarget) >= 200)
							spawn()
								E.icon_state=""
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
							walk(E,0)
							E.icon_state=""
							nocturneEngageTarget(E,E.currentTarget)

					sleep(rand(E.attackSpeed))




			nocturneEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
					if(E && MTarget) // another check, just in case shit shit
						if(MTarget.attacking == 1)
							walk_away(E,E.currentTarget, 2,2,12)

							return
						E.attacking=1
						E.lockedOn=0
						flick("attack",E)
						spawn(5)
							if(MTarget)
								E.dir= get_dir(E,MTarget)
								if(E.level < 5)
									E.activateFire()
								else if(E.level < 10)
									E.activateFira()
								else
									E.activateFiraga()

							E.attacking=0
							E.lockedOn=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+10))

			activatelowBigBody(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(6,E))

							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)



						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=1)

							if(E && E.currentTarget) // a double check, just in case shit
								spawn()
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,0,2,12)// regulates persuing speed


						else if(bounds_dist(E,E.currentTarget) >= 200)
							E.icon_state=""
							spawn()
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) < E.rangeOfAttack)
							walk(E,0)
							E.icon_state=""

							bigBodyEngageTarget(E,E.currentTarget)

					sleep(rand(E.attackSpeed))




			bigBodyEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,MTarget) < E.rangeOfAttack)
					E.icon_state=""
					if(E && MTarget) // another check, just in case shit shit
						E.attacking=1
						var/attack
						attack = pick("attack", "attack2")
						flick(attack,E)
						var/count = 0
						if(attack == "attack")

							animate(E, pixel_y = 20, time = 5)

							spawn(5)
								if(E)
									animate(E, pixel_y = 0, time = 3)
							spawn(8)
								for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
									if(P)
										P.activate(E.x, E.y, E.z, 16, 5)
										count++
										if(count == 30)break
								if(MTarget)
									if(MTarget.blocking==1)
										E.frozen=1
										E.icon_state="stunned"
										spawn(25)
											E.frozen=0
											E.icon_state=""
									else
										for(var/mob/User/U in view(E))
											if(bounds_dist(E,U) < E.rangeOfAttack)
												damageCalc(U, E,  max(E.attack - (U.defense + U.weaponResistance), rand(1,2)))
												pushBack(U, E.dir, 10)
						else
							spawn(4)
								if(MTarget)
									if(MTarget.blocking==1)
										E.frozen=1
										E.icon_state="stunned"
										spawn(25)
											E.frozen=0
											E.icon_state=""

									else
										if(bounds_dist(E,MTarget) < E.rangeOfAttack)
											damageCalc(MTarget, E,  max(E.attack - (MTarget.defense + MTarget.weaponResistance), rand(1,2)))
											pushBack(MTarget, E.dir, 5)
						E.attacking=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+10))


			activateBlueRhapsody(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(10,E))

							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=10)

							if(E && E.currentTarget) // a double check, just in case
								spawn()
									E.icon_state="move"
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,2,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget)<10)
							spawn()
								walk_away(E,E.currentTarget, 2,2,12)

						else if(bounds_dist(E,E.currentTarget) >= 200)
							spawn()
								E.icon_state=""
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
							walk(E,0)
							E.icon_state=""
							rhapsodyEngageTarget(E,E.currentTarget)

					sleep(rand(E.attackSpeed))




			rhapsodyEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
					if(E && MTarget) // another check, just in case shit shit
						if(MTarget.attacking == 1)
							walk_away(E,E.currentTarget, 2,2,12)

							return
						E.attacking=1
						E.lockedOn=0
						flick("attack",E)
						spawn(5)
							if(MTarget)
								E.dir= get_dir(E,MTarget)
								if(E.level < 10)
									E.activateBlizzard()
								else if(E.level < 15)
									E.activateBlizzara()
								else
									E.activateBlizzaga()

							E.attacking=0
							E.lockedOn=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+10))


			activateYellowOpera(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(10,E))
							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=10)
							if(E && E.currentTarget) // a double check, just in case
								spawn()
									E.icon_state="move"
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,2,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget)<10)
							spawn()
								walk_away(E,E.currentTarget, 2,2,12)

						else if(bounds_dist(E,E.currentTarget) >= 200)
							spawn()
								E.icon_state=""
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
							walk(E,0)
							E.icon_state=""
							operaEngageTarget(E,E.currentTarget)
					sleep(rand(E.attackSpeed))


			operaEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
					if(E && MTarget) // another check, just in case shit shit
						if(MTarget.attacking == 1)
							walk_away(E,E.currentTarget, 2,2,12)

							return
						E.attacking=1
						E.lockedOn=0
						flick("attack",E)
						spawn(5)
							if(MTarget)
								E.dir= get_dir(E,MTarget)
								if(E.level < 10)
									E.activateThunder()
								else if(E.level < 15)
									E.activateThundara()
								else
									E.activateThundaga()
							E.attacking=0
							E.lockedOn=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+10))


			activateHarmony(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(10,E))
							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=10)
							if(E && E.currentTarget) // a double check, just in case
								spawn()
									E.icon_state="move"
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,2,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget)<10)
							spawn()
								walk_away(E,E.currentTarget, 2,2,12)

						else if(bounds_dist(E,E.currentTarget) >= 200)
							spawn()
								E.icon_state=""
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
							walk(E,0)
							E.icon_state=""
							harmonyraEngageTarget(E,E.currentTarget)
					sleep(rand(E.attackSpeed))


			harmonyraEngageTarget(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,E.currentTarget) <= E.rangeOfAttack && bounds_dist(E,E.currentTarget) >= E.rangeOfAttack-55)
					if(E && MTarget) // another check, just in case shit
						if(MTarget.attacking == 1)
							walk_away(E,E.currentTarget, 2,2,12)
							return
						E.attacking=1
						E.lockedOn=0
						flick("attack",E)
						spawn(5)
							if(MTarget)
								E.dir= get_dir(E,MTarget)
								var/pick = rand(1,3)
								if(pick == 1)
									E.activateThundara()
								else if(pick == 2)
									E.activateFira()
								else
									E.activateBlizzara()
							E.attacking=0
							E.lockedOn=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+5))





			activatelowDarkBalls(mob/Enemy/E)
				while(E && E.alive==1)
					if(E.frozen==0)
						var/distance=999
						for(var/mob/User/U in oview(6,E))
							if(bounds_dist(E,U) < distance)
								E.currentTarget= U
								distance=bounds_dist(E,U)

						if(bounds_dist(E,E.currentTarget) < 200 && bounds_dist(E,E.currentTarget) >=1)
							if(E && E.currentTarget) // a double check, just in case shit
								spawn()
									//walk_to(E,E.currentTarget,0,10,15) // this one is if it starts laggin shit down.
									walk_to(E,E.currentTarget,0,2,12)// regulates persuing speed

						else if(bounds_dist(E,E.currentTarget) >= 200)
							E.icon_state=""
							spawn()
								walk_rand(E,40,13)

						if(bounds_dist(E,E.currentTarget) < E.rangeOfAttack)
							walk(E,0)
							E.icon_state=""

							darkBallsEngage(E,E.currentTarget)

					sleep(rand(E.attackSpeed))




			darkBallsEngage(mob/Enemy/E, mob/MTarget)
				while(bounds_dist(E,MTarget) < E.rangeOfAttack)
					E.icon_state=""
					if(E && MTarget) // another check, just in case shit shit
						E.attacking=1
						flick(pick("attack"),E)
						spawn(5)
							if(MTarget)
								if(MTarget.blocking==1)
									E.frozen=1
									E.icon_state="stunned"
									spawn(25)
										E.frozen=0
										E.icon_state=""

								else
									if(bounds_dist(E,MTarget) < E.rangeOfAttack)
										damageCalc(MTarget, E,  max(E.attack - (MTarget.defense + MTarget.weaponResistance), rand(1,2)))

							E.attacking=0
					E.attackTimer()
					sleep(rand(E.attackSpeed, E.attackSpeed+5))