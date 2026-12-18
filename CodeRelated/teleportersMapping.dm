turf

	teleporters
		layer=3
		stationExit
			name="Station Heights"
			Entered(mob/User/U)
				..()

				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(50,78,2)
						U.mapAreaName(U.client,"Station Heights","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						//U.onscreenTextFadeIn(U.client,"<b>Heartless have been spotted in the Woods to the east.</b>","8,8")
						if(U)
							U.frozen=0
				else
					return


		stationLeftEntrance
			name="Station Plaza"
			Entered(mob/User/U)
				..()

				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(35,50,1)
						U.mapAreaName(U.client,"Station Plaza","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()

				else
					return


		plazaLeftEntrance
			name="Tram Common"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(16,48,3)
						U.mapAreaName(U.client,"Tram Common","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
					//	usr.onscreenText(usr.client,"<b>All we need is an animator. Someone to take part in this journey with us.</b>","8,8")


				else
					return
		plazaLeftExit
			name="Station Heights"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(63,30,2)
						U.mapAreaName(U.client,"Station Heights","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()

				else
					return

/*
		sandlotTopLeftEntrance
			Entered(mob/User/U)
				..()

				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(46,78,4)
						U.dir=EAST
						U.mapAreaName(U.client,"Sandlot","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
				else
					return
*/

		sandlotTopLeftExit
			name="Station Heights"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(48,27,2)
						U.dir=NORTH
						U.mapAreaName(U.client,"Station Heights","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()

						if(U)
							U.frozen=0
				else
					return

		sandlotTopRightEntrance
			name="Sandlot"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.loc=locate(74,70,4)
						U.dir=WEST
						U.mapAreaName(U.client,"Sandlot","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()

						if(U)
							U.frozen=0
				else
					return

		sandlotTopRightExit
			name="Tram Common"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(78,37,3)
						U.dir=NORTH
						U.mapAreaName(U.client,"Tram Common","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()

						if(U)
							U.frozen=0
				else
					return

		forestLeftEtrance
			name="Woods"
			Entered(mob/User/U)

				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(31,41,5)

						U.mapAreaName(U.client,"Woods","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
					//usr.onscreenText(usr.client,"<b>Will it be you?- KH team </b>","8,8")

						if(U)
							U.frozen=0

				else
					return
				..()


		forestLeftExit

			name="Tram Common"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U<<sound('twilightTown.ogg',0,0,1,20)
						U.loc=locate(97,68,3)
						U.mapAreaName(U.client,"Tram Common","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						if(U)
							U.frozen=0
				else
					return
		mansionEtrance
			name="Mansion"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)
						if(U.rank == "Keyblade Wielder")
							U.frozen=1
							U.FadeScreen()
							if(U)

								U<<sound('adventuremusic1.wav',0,0,1,15)
								U.loc=locate(50,41,6)
								U.dir=NORTH
								U.mapAreaName(U.client,"Mansion","15,19", "#FFFFFF", "4")
								if(U)
									U.frozen=0
								U.UnFadeScreen()
								U.frozen=0
						else
							U.onscreenNpcText(U,"\"Keyblade Wielders only.\"- Sign","10,1", 70)
				else
					return

		mansionExit
			name="Woods"

			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(53,59,5)
						U.mapAreaName(U.client,"Woods","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.dir = EAST
						U.UnFadeScreen()
						if(U)
							U.frozen=0
				else
					return

		insideMansionEtrance
			name="Fourier"

			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						if(U.rank != "student")

							U.frozen=1
							U.FadeScreen()
							U.loc=locate(53,10,7)
							U.mapAreaName(U.client,"Fourier","15,19", "#FFFFFF", "4")
							if(U)
								U.frozen=0
							U.UnFadeScreen()

							if(U)
								U.frozen=0
								U.dir=NORTH
						else
							U.onscreenText(U.client,"You don't have permission to enter.","8,10", "red", "2")
				else
					return
		insideMansionExit
			name="Mansion"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.loc=locate(50,59,6)
						U.mapAreaName(U.client,"Mansion","15,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.dir=SOUTH
						U.UnFadeScreen()
						if(U)
							U.frozen=0
				else
					return

		libraryEtrance
			name="Library"
			Entered(mob/User/U)
				..()
				if(ismob(U))

					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.dir=EAST
						U.loc=locate(57,98,7)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"Library","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()

						U.frozen=0
				else
					return
		libraryExit
			name="Fourier"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.dir=NORTH
						U.loc=locate(81,36,7)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"Fourier","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
				else
					return


		basementEtrance
			name="Basement"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreen()
						U.dir=WEST
						if(U)
							U.frozen=0
						U.loc=locate(20,71,7)
						U.mapAreaName(U.client,"Basement","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()

						U.frozen=0
				else
					return
		basementExit
			name="Library"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(75,81,7)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"Library","15,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
				else
					return

		void
			name="Your  Conscience: Jiminy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						var/mob/Interactive/chatNPC/jiminyCricket/J2 = new
						for(var/mob/Interactive/J in U.activeNPClist)
							if(	J.type == J2.type)
								U.frozen=1
								U.FadeScreen()
								U.dir=SOUTH
								U.loc=locate(45,82,22)
								U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
								U<<sound(null)
							//	U<<sound('tutSong.ogg',volume=30)
								if(U)
									U.frozen=0
								U.UnFadeScreen()
								U.frozen=0
								U.beginTutorial(U)
								return

						U.onscreenTextFadeIn(U.client,"There is someone you must to talk to first.","8,11", "#FFFFFF", "2")
						return
				else
					return


		academyCourtyard
			name="Academy Courtyard"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U<<sound('characterBeginning.ogg',0,0,1,15)
						U.dir=WEST
						U.loc=locate(94,19,13)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		academyCourtyardExit
			name="Station Heights"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U<<sound('twilightTown.ogg',0,0,1,20)
						U.dir=EAST
						U.loc=locate(37,44,2)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		academyExit
			name="Academy Courtyard"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(37,61,13)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return





		firstRoomEntrance
			Entered(mob/User/U)
				if(ismob(U))
					if(U.client)
						var/mob/Interactive/quest/jiminy/J2 = new
						for(var/mob/Interactive/J in U.activeNPClist)

							if(	J.type == J2.type)
								U.frozen=1
								U.FadeScreen()
								U<<sound('heartlessMusic.ogg',0,0,1,10)
								U.dir=EAST
								U.loc=locate(2,23,20)
								U.onscreenTextFadeIn(U.client,"Training Grounds","15,19", "#FFFFFF", "4")
								if(U)
									U.frozen=0
								U.UnFadeScreen()
								U.frozen=0

								return

						U.onscreenTextFadeIn(U.client,"There is someone you must to talk to first.","8,11", "#FFFFFF", "2")
						return
				else
					return
				..()


		dungeon1Loc

		dungeon1Entrance
			name="Lower Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=NORTH
						U.loc=locate(/turf/teleporters/dungeon1Loc)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		dungeon1ExitLoc
		dungeon1Exit
			name="Training Grounds"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(/turf/teleporters/dungeon1ExitLoc)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return




		dungeon2Loc
		dungeon2Entrance
			name="Middle Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=NORTH
						U.loc=locate(/turf/teleporters/dungeon2Loc)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		dungeon2exitLoc
		dungeon2exit
			name="Lower Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(/turf/teleporters/dungeon2exitLoc)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return



		dungeon3Loc
		dungeon3Entrance
			name="Deep Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=NORTH
						U.loc=locate(/turf/teleporters/dungeon3Loc)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		dungeon3exitLoc
		dungeon3exit
			name="Middle Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(/turf/teleporters/dungeon3exitLoc)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return



		realAcademyEntrance
			name="Real Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(52,31,17)
						U<<sound('Academy.ogg',0,0,1,10)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		realAcademyExit
			name="Essence Room"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(89,48,16)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		fakeAcademyRoomEntrance
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						for(var/obj/item/potions/academyKey/A in usr.itemInventory)
							if(A)
								U.frozen=1
								U.FadeScreen()
								if(U)
									U.loc=locate(89,21,16)
									U.dir=NORTH
									U<<sound('decisions.ogg',0,0,1,20)
									U.UnFadeScreen()
									U.frozen=0


		fakeAcademyRoomExit
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						if(U)
							U.loc=locate(30,28,21)
							U.dir=SOUTH
							U<<sound('characterBeginning.ogg',0,0,1,15)
							U.UnFadeScreen()
							U.frozen=0


		insideAcademy
			name="Academy Lounge"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(43,5,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		insideAcademyExit
			name="Courtyard"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(52,68,17)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return


		goofyEntrance
			name="Guardian Classroom"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(52,72,16)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return


		goofyExit
			name="Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(27,74,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return



		mickeyEntrance
			name="Valor Classroom"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(19,7,16)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		mickeyExit
			name="Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(43,74,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		donaldEntrance
			name="Wisdom Classroom"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(57,6,16)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		donaldExit
			name="Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(55,74,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return


		janitorEntrance
			name="Janitor Room"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=NORTH
						U.loc=locate(88,85,16)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return

		janitorExit
			name="Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(15,38,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return


		yensidEntrance
			name="Yensid's Room"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)
						for(var/obj/quests/Quest in U.completedQuests)
							if(Quest.npcAssigned.name == "Mickey")

								U.frozen=1
								U.FadeScreenWhite()
								U.dir=NORTH
								U.loc=locate(14,70,16)
								U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
								if(U)
									U.frozen=0
								U.UnFadeScreenWhite()
								U.frozen=0
								return

						U.onscreenNpcText(U,"\"Come back once you've passed all 3 tests.\"- Sign","10,1", 70)

				else
					return


		yensidExit
			name="Academy"
			Entered(mob/User/U)
				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreenWhite()
						U.dir=SOUTH
						U.loc=locate(72,94,14)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreenWhite()
						U.frozen=0
						return
				else
					return



		acadDungeonLoc
		acadDungeonEntrance
			name="Academy Dungeons"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=NORTH
						U.loc=locate(/turf/teleporters/acadDungeonLoc)
						if(U)
							U.frozen=0
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

		acadDungeonExitLoc
		acadDungeonExit
			name="Academy"
			Entered(mob/User/U)

				..()
				if(ismob(U))
					if(U.client)

						U.frozen=1
						U.FadeScreen()
						U.dir=SOUTH
						U.loc=locate(/turf/teleporters/acadDungeonExitLoc)
						U.mapAreaName(U.client,"[src.name]","11,19", "#FFFFFF", "4")
						if(U)
							U.frozen=0
						U.UnFadeScreen()
						U.frozen=0
						return
				else
					return

