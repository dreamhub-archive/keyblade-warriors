
var/list/mob/inactiveEnemyList = new // list of inactive shadow enemies
var/list/mob/activeEnemyList = new// list of all active enemies, important in other procs



var/list/mob/spawnAnimationList = new// a list for the spawn animations, works much like the effects list
//var/list/shadowEnemyActiveTurf // the turf that is activated, not used anywhere
obj
	spawns
		proc
			activate()
		spawnAnimation
			icon='Spawn.dmi'
			alpha=0
			layer=MOB_LAYER+1
			New(loc, var/state)
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				spawnAnimationList+=src
			activate(var/location, var/state)
				src.icon_state=state
				animate(src, alpha=255, time=6)
				src.loc=location
				spawnAnimationList-=src
				spawn(6)
					animate(src, alpha=0, time=6)
					sleep(6)
					src.loc=locate(src.X, src.Y, src.Z)
					spawnAnimationList+=src
turf
	enemySpawns

		bigBodyBoss
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/bigBodyBoss/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(9000)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/boss/bigBodyBoss/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 1)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "medium")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowBigBody(E)
						count++
						spawn(9000)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)



		darkBallBossLvl15
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/darkBallBossLvl15/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(6000)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/boss/darkBallBoss/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 1)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "medium")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowDarkBalls(E)
						count++
						spawn(6000)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)
		darkBallLvl10
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/darkBallLvl10/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(1500)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/big/melee/darkBallLvl10/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 4)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "medium")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowDarkBalls(E)
						count++
						spawn(1500)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)
		darkBallLvl15
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/darkBallLvl15/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(1500)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/big/melee/darkBallLvl15/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 4)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "medium")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowDarkBalls(E)
						count++
						spawn(1500)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)




		harmonyBossLvl15
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/harmonyBossLvl15/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(6000)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/boss/harmonyBossLvl15/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 1)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activateHarmony(E)
						count++
						spawn(6000)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)
		operaLvl5
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/operaLvl5/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(1200)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/small/magic/yellowOperaLvl5/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 4)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activateYellowOpera(E)
						count++
						spawn(1800)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)

		rhapsodyLvl5
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/rhapsodyLvl5/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(1200)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/small/magic/blueRhapsodyLvl5/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 3)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activateBlueRhapsody(E)
						count++
						spawn(1800)
							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)
		shadowBoss
			var/activated=0
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						if(src.activated==1)return
						var/location
						var/turf/enemySpawns/shadowBoss/A
						for(A in oview(50,U))

							A.activated=1
							//world<<"[A.activated]"
							spawn(6000)
								A.activated=0
					//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
						var/count=0
						for(var/mob/Enemy/boss/shadowBoss/E in inactiveEnemyList)
							if(E.alive == 1)continue
							if(count == 1)break
							E.alive=1
							inactiveEnemyList.Remove(E)
							activeEnemyList.Add(E)
							location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)

							for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
								S.activate(location, "small")
								break
							spawn(12)
								E.icon_state="spawn"
								E.loc=location
								spawn(12)
									E.icon_state=""
									E.activatelowLevelHeartLess(E)
							count++
							spawn(6000)
								if(E.alive==1)

									E.alive=0
									E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
									E.currentHP=E.maxHP
									walk_to(E,0)
									E.currentTarget=null
									activeEnemyList.Remove(E)
									inactiveEnemyList.Add(E)



		bigBodylvl10
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/bigBodylvl10/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))
						A.activated=1
						spawn(2000)
							A.activated=0
					var/count=0
					for(var/mob/Enemy/big/melee/bigBodyLvl10/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 2)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)
						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "medium")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowBigBody(E)
						count++
						spawn(3000)

							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)



		nocturneLvl5
			var/activated=0
			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/nocturneLvl5/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))
						A.activated=1
						spawn(1200)
							A.activated=0

					var/count=0
					for(var/mob/Enemy/small/magic/redNocturneLvl5/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 3)break
						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)
						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)

						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location
							spawn(12)
								E.icon_state=""
								E.activatelowRedNocturne(E)
						count++
						spawn(1800)

							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)






		heartLesslvl5
			var/activated=0
			Entered(mob/User/U)
				..()

				if(ismob(U))
					if(U.client)
						var/location
						var/turf/enemySpawns/heartLesslvl5/A
						if(src.activated==1)return							//
						for(A in view(40,U))
							A.activated=1
							//world<<"[A.activated]"
							spawn(600)
								A.activated=0
					//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
						var/count=0
						for(var/mob/Enemy/small/melee/lvl5HeartLess/E in inactiveEnemyList)
							if(E.alive == 1)continue
							if(count == 6)break

							E.alive=1
							inactiveEnemyList.Remove(E)
							activeEnemyList.Add(E)

							location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
							for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
								S.activate(location, "small")
								break
							spawn(12)
								E.icon_state="spawn"
								E.loc=location

								spawn(12)
									E.icon_state=""

									E.activatelowLevelHeartLess(E)
							count++
							spawn(1200)
								if(E.alive==1)

									E.alive=0
									E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
									E.currentHP=E.maxHP
									walk_to(E,0)
									E.currentTarget=null
									activeEnemyList.Remove(E)
									inactiveEnemyList.Add(E)
		heartLesslvl1

			var/activated=0

			Entered(mob/User/U)

				..()

				if(ismob(U))
					if(U.client)
						var/location
						var/turf/enemySpawns/heartLesslvl1/A
						if(src.activated==1)return
						for(A in view(40,U))

							A.activated=1
							//world<<"[A.activated]"
							spawn(600)
								A.activated=0
					//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
						var/count=0
						for(var/mob/Enemy/small/melee/lvl1HeartLess/E in inactiveEnemyList)
							if(E.alive == 1)continue
							if(count == 10)break

							E.alive=1
							inactiveEnemyList.Remove(E)
							activeEnemyList.Add(E)

							location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
							for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
								S.activate(location, "small")
								break
							spawn(12)
								E.icon_state="spawn"
								E.loc=location

								spawn(12)
									E.icon_state=""

									E.activatelowLevelHeartLess(E)
							count++




							spawn(1000)
								if(E.alive==1)

									E.alive=0
									E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
									E.currentHP=E.maxHP
									walk_to(E,0)
									E.currentTarget=null
									activeEnemyList.Remove(E)
									inactiveEnemyList.Add(E)
		nocturneLvl1

			var/activated=0

			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/nocturneLvl1/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)

					for(A in view(U))

						A.activated=1
						spawn(600)
							A.activated=0

					var/count=0
					for(var/mob/Enemy/small/magic/redNocturne/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 6)break

						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""

								E.activatelowRedNocturne(E)
						count++


						spawn(1000)

							if(E.alive==1)
								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)

		heartLess5lvl1

			var/activated=0

			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/heartLess5lvl1/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50, wait=0,channel=1)
					for(A in view(U))

						A.activated=1
						spawn(600)
							A.activated=0

					var/count=0
					for(var/mob/Enemy/small/melee/lvl1HeartLess/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 5)break

						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)

						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""

								E.activatelowLevelHeartLess(E)
						count++

						spawn(1000)
							if(E.alive==1)

								E.alive=0
								E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
								E.currentHP=E.maxHP
								walk_to(E,0)
								E.currentTarget=null
								activeEnemyList.Remove(E)
								inactiveEnemyList.Add(E)

		nocturne3Lvl1
			var/activated=0

			Entered(mob/User/U)
				..()
				var/location
				var/turf/enemySpawns/nocturne3Lvl1/A
				if(src.activated==1)return
				else
				//	view(U)<<sound('heartlessBattle.ogg',volume=50,channel=1, wait=0)
					for(A in view(U))

						A.activated=1
						spawn(600)
							A.activated=0

					var/count=0
					for(var/mob/Enemy/small/magic/redNocturne/E in inactiveEnemyList)
						if(E.alive == 1)continue
						if(count == 3)break

						E.alive=1
						inactiveEnemyList.Remove(E)
						activeEnemyList.Add(E)
						location=locate(rand(U.x,U.x+5),rand(U.y, U.y+5),U.z)
						for(var/obj/spawns/spawnAnimation/S in spawnAnimationList)
							S.activate(location, "small")
							break
						spawn(12)
							E.icon_state="spawn"
							E.loc=location

							spawn(12)
								E.icon_state=""
								E.activatelowRedNocturne(E)
						count++


						spawn(1000)


							E.alive=0
							E.loc=locate(E.respawnX, E.respawnY, E.respawnZ)
							E.currentHP=E.maxHP
							walk_to(E,0)
							E.currentTarget=null
							activeEnemyList.Remove(E)
							inactiveEnemyList.Add(E)
