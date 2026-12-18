obj
	enemyHUD
		enemyName
			layer=6
			pixel_x=-70
			pixel_y=52
			maptext_width= 200
			New(mob/U)
				..()
				if(U)
					maptext="<b><font face=\"Verdana\" align=center size=1  color=red>[U]</font></b>"
					U.overlays += src

mob
	Enemy
		New()
			..()
			//activatelowLevelHeartLess(src)
			src.respawnX=src.x
			src.respawnY=src.y
			src.respawnZ=src.z

		mouse_opacity = 2
		Click()
			..()
			if(src.client == usr.client)
				return
			else
				if(src.level - usr.level < 3)
					usr.onscreenText(usr.client,"<b><font color = green >[src.name] ","15,10", "#FFFFFF", "4", 30)
				else if(src.level - usr.level < 10)
					usr.onscreenText(usr.client,"<b><font color = yellow >[src.name]","15,10", "#FFFFFF", "4", 30)
				else if(src.level - usr.level >10)
					usr.onscreenText(usr.client,"<b><font color = red >[src.name]","15,10", "#FFFFFF", "4", 30)
		boss
			shadowBoss
				level =5
				icon='HeartlessShadowBoss.dmi'
				name="Shadow Boss: 5"
				maxHP=200
				currentHP=200
				attack=4
				defense=1
				currentMana=0
				currentExp=5// the experience that is awarded to the player when this enemy is killed
				frozen=0
				rangeOfAttack=5//pixel size of the distance between the mobs
				attackSpeed=30
				alive=0
				bound_x=12
				bound_y=4
				bound_height=32
				bound_width=23
				New()
					..()
					new/obj/enemyHUD/enemyName(src)
					inactiveEnemyList.Add(src)
			harmonyBossLvl15
				level = 10
				icon='HarmonyBoss.dmi'
				name="Harmony Boss: 15"
				maxHP=1000
				currentHP=1000
				attack=9
				defense=10
				currentMana=99999
				maxMana= 3
				currentExp=30// the experience that is awarded to the player when this enemy is killed
				frozen=0
				rangeOfAttack=80//pixel size of the distance between the mobs
				attackSpeed=20
				alive=0
				bound_x=25
				bound_y=10
				bound_height=30
				bound_width=20
				thunderResistance=2
				thunderResistance=2
				thunderResistance=2
				New()
					..()
					new/obj/enemyHUD/enemyName(src)
					inactiveEnemyList.Add(src)

			darkBallBoss
				level =15
				icon='Darkballb.dmi'
				name="Dark Boss: 15"
				maxHP=2000
				currentHP=2000
				attack=13
				defense=2
				currentMana=0
				currentExp=40// the experience that is awarded to the player when this enemy is killed
				frozen=0
				rangeOfAttack=20//pixel size of the distance between the mobs
				attackSpeed=20
				alive=0
				bound_x=23
				bound_y=23
				bound_height=25
				bound_width=20
				New()
					..()
					new/obj/enemyHUD/enemyName(src)
					inactiveEnemyList.Add(src)

			bigBodyBoss
				level =20
				icon='large bodyB.dmi'
				name="Large Body Boss"
				maxHP=5000
				currentHP=5000
				attack=10
				defense=10
				currentMana=0
				currentExp=500// the experience that is awarded to the player when this enemy is killed
				frozen=0
				rangeOfAttack=20//pixel size of the distance between the mobs
				attackSpeed=50
				alive=0
				bound_x=30
				bound_y=23
				bound_height=81
				bound_width=63
				New()

					..()
					new/obj/enemyHUD/enemyName(src)
					inactiveEnemyList.Add(src)



		big
			melee
				bigBodyLvl10
					level =10
					icon='large body.dmi'
					name="Large Body: 10"
					maxHP=200
					currentHP=200
					attack=10
					defense=2
					currentMana=0
					currentExp=5// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=20//pixel size of the distance between the mobs
					attackSpeed=50
					alive=0
					bound_x=30
					bound_y=23
					bound_height=81
					bound_width=63
					New()

						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)

				darkBallLvl10
					level =10
					icon='Darkball.dmi'
					name="Dark Ball: 10"
					maxHP=150
					currentHP=150
					attack=10
					defense=2
					currentMana=0
					currentExp=5// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=20//pixel size of the distance between the mobs
					attackSpeed=20
					alive=0
					bound_x=23
					bound_y=23
					bound_height=25
					bound_width=20
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)


				darkBallLvl15
					level =15
					icon='Darkball.dmi'
					name="Dark Ball: 15"
					maxHP=220
					currentHP=220
					attack=15
					defense=2
					currentMana=0
					currentExp=7// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=20//pixel size of the distance between the mobs
					attackSpeed=20
					alive=0
					bound_x=23
					bound_y=23
					bound_height=25
					bound_width=20
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
		small

			New()

				..()
				//activatelowLevelHeartLess(src)
				src.respawnX=src.x
				src.respawnY=src.y
				src.respawnZ=src.z

			melee
				dummyHeartless
					name = "Dummy Shadow"
					icon='HeartlessShadow.dmi'
					currentHP=1000000000000
					defense=2

				lvl1HeartLess
					level =1
					icon='HeartlessShadow.dmi'
					name="Shadow: 1"
					maxHP=10
					currentHP=10
					attack=3
					defense=1
					currentMana=0
					currentExp=1// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=5//pixel size of the distance between the mobs
					attackSpeed=40
					alive=0
					bound_x=12
					bound_y=4
					bound_height=32
					bound_width=23
					New()

						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)

				lvl5HeartLess
					level =5
					icon='HeartlessShadow.dmi'
					name="Shadow: 5"
					maxHP=50
					currentHP=50
					attack=8
					defense=1
					currentMana=0
					currentExp=2// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=5//pixel size of the distance between the mobs
					attackSpeed=40
					alive=0
					bound_x=12
					bound_y=4
					bound_height=32
					bound_width=23
					New()

						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)

			magic
				firstDecision = "staff"
				redNocturne
					level = 1
					icon='Red Nocturne.dmi'
					name="Red Nocturne: 1"
					maxHP=15
					currentHP=20
					attack=3
					defense=2
					currentMana=99999
					maxMana= 3
					currentExp=2// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=100
					blizzardResistance=-10
					New()

						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)

				redNocturneLvl5
					level = 5
					icon='Red Nocturne.dmi'
					name="Red Nocturne: 5"
					maxHP=30
					currentHP=30
					attack=3
					defense=2
					currentMana=99999
					maxMana= 3
					currentExp=3// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=100
					blizzardResistance=-10
					New()

						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
				redNocturneLvl10
					level = 10
					icon='Red Nocturne.dmi'
					name="Red Nocturne: 5"
					maxHP=200
					currentHP=200
					attack=6
					defense=4
					currentMana=99999
					maxMana= 3
					currentExp=4// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=100
					blizzardResistance=-10
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
				blueRhapsodyLvl5
					level = 1
					icon='BlueNocturne.dmi'
					name="Blue Rhapsody: 5"
					maxHP=80
					currentHP=80
					attack=5
					defense=3
					currentMana=99999
					maxMana= 3
					currentExp=3// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=-10
					blizzardResistance=100
					New()

						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
				blueRhapsodyLvl10
					level = 10
					icon='BlueNocturne.dmi'
					name="Blue Rhapsody: 10"
					maxHP=200
					currentHP=200
					attack=8
					defense=3
					currentMana=99999
					maxMana= 3
					currentExp=4// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=-10
					blizzardResistance=100
					New()
						..()
						//new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
				blueRhapsodyLvl20
					level = 20
					icon='BlueNocturne.dmi'
					name="Blue Rhapsody: 20"
					maxHP=600
					currentHP=600
					attack=8
					defense=3
					currentMana=99999
					maxMana= 3
					currentExp=6// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=60//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					fireResistance=-10
					blizzardResistance=100
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)


				yellowOperaLvl5
					level = 5
					icon='YellowNocturne.dmi'
					name="Yellow Opera: 5"
					maxHP=100
					currentHP=100
					attack=5
					defense=3
					currentMana=99999
					maxMana= 3
					currentExp=3// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=70//pixel size of the distance between the mobs
					attackSpeed=25
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					thunderResistance=100
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)


				yellowOperaLvl10
					level = 10
					icon='YellowNocturne.dmi'
					name="Yellow Opera: 10"
					maxHP=200
					currentHP=200
					attack=5
					defense=3
					currentMana=99999
					maxMana= 3
					currentExp=4// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=70//pixel size of the distance between the mobs
					attackSpeed=20
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					thunderResistance=100
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)


				yellowOperaLvl20
					level = 20
					icon='YellowNocturne.dmi'
					name="Yellow Opera: 20"
					maxHP=500
					currentHP=500
					attack=9
					defense=8
					currentMana=99999
					maxMana= 3
					currentExp=6// the experience that is awarded to the player when this enemy is killed
					frozen=0
					rangeOfAttack=70//pixel size of the distance between the mobs
					attackSpeed=20
					alive=0
					bound_x=25
					bound_y=10
					bound_height=30
					bound_width=20
					thunderResistance=100
					New()
						..()
					//	new/obj/enemyHUD/enemyName(src)
						inactiveEnemyList.Add(src)
