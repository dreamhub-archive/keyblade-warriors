

area
	darknessLayer
		icon='darknessLayer.dmi'
		layer= MOB_LAYER+1
		density=0

obj

	academyArea
		density= 1
		fancyBushs
			icon='Sexbush.dmi'
			bound_x= 27
			bound_y = 34
			bound_width = 45
			bound_height = 28
		coolDoor
			icon ='teleport.dmi'

		birds
			density = 0
			icon='birdistheword.dmi'
			bound_x= 1
			bound_y = 1
			bound_width = 17
			bound_height = 17
			var/inAction = 0
			layer = 6
			New()
				..()
				src.dir = pick(NORTH, SOUTH, EAST, WEST)
			Crossed()
				..()
				if(inAction == 0)
					inAction = 1
					src.icon_state = "fly"
					var/pixelX = rand(-1000,1000)
					var/pixelY =  rand(-1000,1000)
					var/matrix/M = matrix()
					M.Scale(rand(2, 3))
					animate(src, transform = M, pixel_x = pixelX , pixel_y = pixelY ,time = 40, loop =1)
					if(pixelX < 0)src.dir = WEST
					else
						src.dir = EAST
					if(pixelY >200)src.dir = NORTH
					else if(pixelY < -200)src.dir = SOUTH
					sleep(45)
					if(src)
						src.dir = turn(src.dir, 180)
						animate(src, transform = null, pixel_x = 0, pixel_y = 0 ,time = 50, loop =1)
						sleep(50)
						inAction = 0
						src.icon_state = ""

turf
	Entered(mob/User/U)
		..()
		if(ismob(U))
			if(U.client)
				if(src.icon_state == "Grassy" || src.icon_state == "Grassydark" || src.icon_state == "GrassyC7" || src.icon_state == "GrassyC6" || src.icon_state == "GrassyC5")
					usr.footstepSoundFile = 'NewGrass.wav'
				else
					usr.footstepSoundFile = 'Floor.wav'
		else
			return

	save // the save circle thing
		icon='Save.dmi'
		Entered(mob/User/U)
			..()
			//world<<"gey"
			if(ismob(U))
				if(U.client)
					//U<<sound('save.wav', 0,0,2,5)//channel 2 is the sound effect
					src.icon_state = "1"
					U.respawnX = U.x
					U.respawnY = U.y
					U.respawnZ = U.z
					U.currentHP = U.maxHP
					U.currentMana = U.maxMana
					spawn(1)
						U.client.SaveMob()
					while(get_dist(U,src) < 3)
						sleep(2)

					if(src)
						src.icon_state = ""

			else
				return

	academyArea
		academy
			icon = 'Schoolio.dmi'
		flowers
			icon ='flowers.dmi'

	demoArea

		tile1
			icon='Turf.dmi'
		glowTile
			var/entered=0
			icon='turf1.dmi'


		decorateObjs
			icon='lamp.dmi'
		doubleDoorsIcon
			icon='Door.dmi'

		doubleDoorsEntrance

			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						//if(usr.firstDecision != null)
						usr.FadeScreen()
						if(usr)
							usr.loc=locate(30,6,21)
							usr.UnFadeScreen()

		doubleDoorsCheck
			Entered()
				..()
				if(usr.client)
					for(var/turf/demoArea/doubleDoorsIcon/D in view(usr))
						if(get_dist(D, usr) < 4)
							if(D)
								D.icon_state="open"
								sleep(100)
								D.icon_state=""

		doubleDoorsCheck1
			Entered()
				..()
				if(usr.client)
					for(var/obj/item/potions/academyKey/A in usr.itemInventory)
						if(A)
							for(var/turf/demoArea/doubleDoorsIcon/D in view(usr))
								if(D)
									D.icon_state="open"
									sleep(100)
									D.icon_state=""





		firstRoomExit
			Entered(mob/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U<<sound('characterBeginning.ogg',1,0,1,30)
						U.dir=WEST
						U.loc=locate(53,21,21)
						U.onscreenTextFadeIn(U.client,"Academy","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
				else
					return
		secondRoomExit
			Enter(mob/U)
				..()
				if(ismob(U))
					if(U.client)
						if(usr.enemyKilled>=12)
							usr.onscreenTextFadeIn(usr.client,"\"Aw, phooey.\" - Donald  ","7,16","white",3,30)
							return 1

						else
							usr.onscreenTextFadeIn(usr.client,"\"You must finish off all enemies. [usr.enemyKilled-8]/4\"  ","7,13","white",2,20)
				else
					return

		thirdRoomExit
			Entered(mob/U)
				..()
				if(ismob(U))
					if(U.client)
						if(U.enemyKilled>=20)
							U.frozen=1
							U.newFadeInProc(U)


							for(var/obj/timerCounter/T in  U.client.screen)
								U.client.screen-= T
							U.beginYensidPart(U)

						else
							U.onscreenTextFadeIn(U.client,"\"You must finish off all enemies. [U.enemyKilled-12]/8\"  ","7,13","white",2,20)
				else
					return
	twilightTown
		density=0

		floor
			density=0
			icon='TT-Turf.dmi'

			overWalls
				layer=MOB_LAYER+1
				icon_state="TT-WallUnder"


		smallBuildings
			icon='Sbuilding1.dmi'
		smallBuildingsOver
			icon='Sbuilding1.dmi'
			layer=MOB_LAYER+1
		floorOverBuildings
			icon='TT-Turf.dmi'
			layer=3
		largerBuildings
			icon='TTlargeBuildings.dmi'


		largestBuildings
			icon='clothesshop.dmi'


		objects
			icon='TT obj.dmi'



		centralStation
			icon='TwilightStation.dmi'


		lowerSky
			icon='lowerSky.dmi'
			layer=1
			icon_state="2"
		sun
			icon='twilightSun.dmi'
		sky
			icon='TTsky.dmi'

		smallerBuildings
			icon='Sbuilding1.dmi'


		garage
			icon='Autoshop.dmi'



		candyShop
			icon='candyshop.dmi'
			top
				layer=MOB_LAYER+1
				icon_state="top"
			bottom
				icon_state="bottom"
		mansion
			icon='Mansion.dmi'

	eDisplay
	//	layer=8
		Entered(mob/User/U)
			..()
			if(ismob(U))
				if(U.client)
					var/tmp/image/I = image('interactionE.dmi', U)
					for(var/mob/Interactive/quest/Q in oview(U))
						if(get_dist(U,Q) < 6 )
							I.icon_state = "!"

					I.pixel_y = 62
					I.layer= 71
					I.pixel_x = 13


				//	U.uselessOverlays += I
					U<<I
					while(get_dist(U,src) < 3)
						sleep(2)

					if(U)
						U.overlays -=I
						del(I)



obj

	academyDemo
		lamp
			density=1
			icon='lamp.dmi'
			icon_state="lampBottom"
			bound_x=8
			bound_y=25
			pixel_y=4
			bound_height=1
			bound_width=16
			pixel_x=5
		lampTop

			icon='lamp.dmi'
			icon_state="lampTop"
			bound_x=10
			bound_y=25
			pixel_y=4
			bound_height=1
			bound_width=13
			layer=MOB_LAYER+1
			pixel_x=5



	signs
		dirSign
			density=1
			icon='DirectionSign.dmi'
			bound_x=3
			bound_y=19

			bound_height=3
			bound_width=13
			proc
				interact(mob/User/U)
					for(var/turf/teleporters/T in view(5,U))
						if(T)
							U.onscreenText(U.client,"[T.name]","15,10", "#FFFFFF", "4", 30)



		exam
			icon='sign.dmi'
			step_x=17


		dirSignTop

			icon='DirectionSign.dmi'
			bound_x=3
			bound_y=20

			bound_height=1
			bound_width=13
			layer=MOB_LAYER+1
	twilightTown

		lantern
			density=1
			icon='lantern.dmi'
			icon_state="bottom"
			bound_x=8
			bound_y=21
			pixel_y=4
			bound_height=1
			bound_width=16
			pixel_x=10
		lanternTop

			icon='lantern.dmi'
			icon_state="top"
			bound_x=10
			bound_y=25
			pixel_y=4
			bound_height=1
			bound_width=13
			layer=MOB_LAYER+1
			pixel_x=10


		hydrant
			density=1
			icon='hydrant.dmi'
			icon_state="bottom"
			bound_x=0
			bound_y=13

			bound_height=1
			bound_width=16

		hydrantTop
			icon='hydrant.dmi'
			icon_state="top"
			bound_x=0
			bound_y=13

			bound_height=1
			bound_width=16
			layer=MOB_LAYER+1

		lightPost
			density=1
			icon='TT obj.dmi'
			icon_state="lightPoleBottom"
			bound_x=34
			bound_y=23

			bound_height=10
			bound_width=7
			//layer=MOB_LAYER+1
		lightTop
			density=0
			icon='TT obj.dmi'
			icon_state="lightPoleTop"
			bound_x=37
			bound_y=20

			bound_height=10
			bound_width=7
			layer=MOB_LAYER+2
		treeTop

			density=0
			icon='nature.dmi'
			icon_state="top"
			layer=MOB_LAYER+1

		treeBottom
			density=1
			icon='nature.dmi'
			icon_state="bottom"
			bound_x=36
			bound_y=29
			bound_height=1
			bound_width=32

		floorDense
			density=1
			icon='TT-Turf.dmi'

			leftWall
				icon_state="TT-WallL"
				bound_x=24
				bound_y=0

				bound_height=32
				bound_width=8

			leftWallBiggerBound
				bound_x=20
				bound_y=0

				bound_height=32
				bound_width=15

			rightWall
				icon_state="TT-WallR"
				bound_x=0
				bound_y=0

				bound_height=32
				bound_width=8

			rightWallBiggerBound
				bound_x=0
				bound_y=0

				bound_height=32
				bound_width=15

			underWall
				layer=MOB_LAYER-1
				icon_state="TT-WallUnder"
				bound_x=0
				bound_y=35
				bound_height=16
				bound_width=32

			floorWall
				layer=MOB_LAYER-1
				bound_x=0
				bound_y=20

				bound_height=32
				bound_width=34
			lowerbound

				bound_x=0
				bound_y=25

				bound_height=7
				bound_width=34




		hangingLamp
			layer=MOB_LAYER+2
			icon='HangingLamp.dmi'
			icon_state="2"
			pixel_x= 20


//* Travylle's mapping tools

turf
	twilightTown


		mansion
			icon='mansion.dmi'

		backg
			density=1
			icon='test.dmi'


		cliff
			density=1
			icon='TT-Turf.dmi'
			icon_state="clif"

		cliff2
			density=1
			icon='TT-Turf.dmi'
			icon_state="clif2"


		over
			density=1
			icon='TT-Turf.dmi'
			icon_state="over"

		next
			density=0
			icon='TT-Turf.dmi'
			layer=3
			icon_state="Next"


		TT_tile5
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile5"

		TT_tile3
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile3"


		TT_tile4
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile4"

		TT_tile6
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile6"


		TT_tile7
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile7"

		TT_tile8
			density=0
			icon='TT-Turf.dmi'
			icon_state="TT_Tile8"

		Merchant
			density=1
			icon='Merchant.dmi'
			icon_state="Moogle"

		SLB
			density=1
			icon='SLB.dmi'

		TLTW
			density=1
			icon='TLTW.dmi'

		Sandlot
			density=1
			icon='TTlargeBuildings.dmi'
			icon_state="SLB1"


		BookcaseTop
			density=0
			icon='BOOKCASE.dmi'
			icon_state="B1top"
			layer=MOB_LAYER+1

		BookcaseBottom
			density=0
			icon='BOOKCASE.dmi'
			icon_state="B1bottom"

		Bookcase2top
			density=0
			icon='BOOKCASE.dmi'
			icon_state="B2top"
			layer=MOB_LAYER+1

		Bookcase2bottom
			density=0
			icon='BOOKCASE.dmi'
			icon_state="B2bottom"
		Table1
			density=1
			icon='Mobj.dmi'


		basement
			density=0
			icon='PC.dmi'
		PC
			density=0
			icon='PC.dmi'
			icon_state="KKK"

area
	basementComp
		layer= MOB_LAYER+2
		Entered(mob/User/U)
			..()
			if(U.client)
				U.onscreenText(U.client,"<b> Not available yet !</b>","8,10", "red", "4")
				return
				U.onscreenText(U.client,"<b> System Malfunction !</b>","8,10", "red", "4")
				for(var/turf/twilightTown/PC/P in view(U))
					if(P)
						if(P.icon_state == "KKK")
							P.icon_state = "KK1"
							if(U.client)
								U.frozen=1

								U.onscreenText(U.client,"Problem Detected.","8,10", "red", "3")
								sleep(20)


								for(var/i=0; i<5; i++)

									pick(U.onscreenText(U.client,"<b> System Malfunction !</b>","[rand(5,15)],[rand(5,15)]", "red", "[rand(1,4)]"), U.onscreenText(U.client,"<b>WARNING !</b>","[rand(5,15)],[rand(5,15)]", "red", "[rand(1,4)]"))

									sleep(i+3)
								sleep(20)
								U.onscreenText(U.client,"<b> System Malfunction !</b>","8,10", "red", "4")
								sleep(40)
								if(U.client)
									U.frozen=1
									U.newFadeInWhiteProc(U)
									//U<<sound('Tronage.ogg',1,0,1,20)
									U.dir=NORTH
									U.loc=locate(25,7,9)
									U.frozen=0
									//U.onscreenText(U.client," ","[rand(1,15)],[rand(1,15)]", "red", "3")
									spawn(20)
										if(U)
											U.onscreenTextFadeIn(U.client,"\"Where am I...?\"","15,10", "#FFFFFF", "3")
											sleep(40)
											var/obj/I = new
											I.icon='theGridTitle.png'
											I.layer=9

											I.screen_loc="7,17"
											I.alpha= 0
											U.client.screen+=I
											animate(I, alpha =255  ,time = 60, loop =1)
											sleep(80)
											animate(I, alpha =0  ,time = 50, loop =1)
											sleep(60)
											U.client.screen-=I
											del(I)
											return

								spawn(100)
									P.icon_state = "KKK"
									return
							else
								return
						else
							return

turf
	TheGrid
		density=0

		Tronfloors
			density=0
			icon='Tron-Turfs.dmi'




turf
	TheGrid
		density=0



		TronObj
			density=0
			icon='TronObj.dmi'

		TronExtra
			density=0
			icon='Tron Extras.dmi'

		TronWalls
			density=0
			icon='Tron walls.dmi'
			wallsOver
				layer=MOB_LAYER+1


		TronB1
			density=0
			icon='M-Building.dmi'

		TronB2
			density=0
			icon='M-Building2.dmi'
			layer=MOB_LAYER+1

		TronB3
			density=0
			icon='M-Building3.dmi'

		TronSS
			density=0
			icon='SkyS.dmi'
		recognizerRepeler
			Entered(obj/R)
				..()
				if(istype(R, /obj/TheGrid/recognizer ))
					walk(R,0)

					walk_away(R,src,10, 1 ,9)

obj
	TheGrid
		TronLights
			New()
				..()
				alpha=255



				spawn(rand(0,30))
					while(src)

						animate(src, alpha =15 ,time = 30, loop =1)

						sleep(30)
						animate(src, transform = null, , alpha =255 ,time =30, loop =1)

						sleep(30)

			density=0
			TronL1
				density=0
				icon='M-Building.dmi'
				layer=MOB_LAYER+1

			TronL2
				density=0
				icon='M-Building2.dmi'
				layer=MOB_LAYER+1

			TronL3
				density=0
				icon='M-Building3.dmi'
				layer=MOB_LAYER+1

		lightPostTronBottom1
			density=1
			icon='TronObj.dmi'
			bound_x=42
			bound_y=30

			bound_height=5
			bound_width=18
		lightPostTronTop

			density=0
			icon='TronObj.dmi'
			layer=MOB_LAYER+1
		recognizer
			icon= 'RecognizerNew.dmi'
			layer=6
			New()
				..()
				var/obj/TheGrid/recognizerShadow/R = new()
				src.overlays+= R

				spawn(rand(0,100))
					while(src)
						walk(src, pick(NORTH, SOUTH, WEST, EAST),1,9)

						sleep(40)
						walk(src,0)
						sleep(200)
		recognizerShadow
			icon= 'recognizerShadow.dmi'
			layer=2
			layer=8
			New()
				..()
				pixel_y=-200







turf
	Dungeon
		density=0

		Dungeon1
			density=0
			icon='tiles1.dmi'
		Dungeon1Over
			layer=MOB_LAYER+1
			density=0
			icon='tiles1.dmi'

turf
	Dungeon
		density=0

		Dungeon2
			density=0
			icon='tiles2.dmi'
		Dungeon2Over
			layer=MOB_LAYER+1
			density=0
			icon='tiles2.dmi'
turf
	Dungeon
		density=0

		Dungeon3
			density=0
			icon='tile 3.dmi'
		Dungeon3Over
			layer=MOB_LAYER+1
			density=0
			icon='tile 3.dmi'






turf
	Academy


		Chalkboard
			icon='chalkboard.dmi'

		ClassT
			density=0
			icon='Class table.dmi'


		classT2
			density=0
			icon='Class2.dmi'
			icon_state="clif"







turf
	Janitor


		janitor
			icon='Janitor.dmi'


turf
	Chandelier

		layer = MOB_LAYER+1
		Chandelier
			icon='Chandelier.dmi'




turf
	Desk


		janitor
			icon='Desk.dmi'


turf
	Janitor2


		janitor2
			icon='Janitor2.dmi'


turf
	castle


		Castle
			icon='Castle.PNG'

turf
	Yensid


		Yesid1
			icon='Yensid.dmi'


		Yesid2
			icon='Windows.dmi'

		YesidCC
			icon='YensidCC.dmi'