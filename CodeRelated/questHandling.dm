
obj
	questHud
		newQuest
			icon='newQuest.dmi'
			layer=9
			screen_loc= "1,16"
		questDescription // the obj with the quests description
			layer=9
			screen_loc= "1,14"
			maptext_width= 500
			maptext_height= 500

		newItem
			icon='newItem.dmi'
			layer=9
			screen_loc= "1,16"
		itemsReceived
			layer=9
			maptext_width= 500
			maptext_height= 500


	questLog
		HUD
			questLogBackGround
				icon = 'questLog.dmi'
				screen_loc= "20,5:-5"
				layer=7
				New(mob/User/U)
					..()
					if(U)
						U.client.screen += src
						pixel_y = -100
						animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)

			downArrow
				layer=73
				icon= 'inventoryScroll.dmi'
				icon_state="down1"
				New(mob/User/U, var/check=0 )
					..()
					if(U)
						for(var/obj/questLog/HUD/downArrow/A in U.client.screen)
							U.client.screen -=  A
						src.screen_loc = "24:-7, 6:19"
						U.client.screen += src


				Click()
					..()
					usr<<sound('bbs scroll.wav',volume=20)

					var/list/allItems = new()
					allItems.Add(usr.currentQuests)
					allItems.Add(usr.completedQuests)
					usr.questLogDown(usr, allItems)

				MouseEntered()
					icon_state="down2"
					..()

				MouseExited()
					icon_state="down1"
					..()
			upArrow
				layer=73
				icon= 'inventoryScroll.dmi'
				icon_state="up1"
				New(mob/User/U, var/check=0 )
					..()
					if(U)
						for(var/obj/questLog/HUD/upArrow/A in U.client.screen)
							U.client.screen -=  A

						src.screen_loc = "24:-7, 9:19"
						U.client.screen += src
						pixel_y = -100


				Click()
					..()
					usr<<sound('bbs scroll.wav',volume=20)

					var/list/allItems = new()
					allItems.Add(usr.currentQuests)
					allItems.Add(usr.completedQuests)
					usr.questLogUp(usr, allItems)

				MouseEntered()
					icon_state="up2"
					..()

				MouseExited()
					icon_state="up1"
					..()

			objDescription
				layer=9
				maptext_width=126
				maptext_height=200
				alpha=0
				New(client/C, Text as text, var/location, var/color="white", var/size=1)
					..()
					if(C.mob)
					//	world<<"yeah"
						maptext="<b><font valign= top face=\"Verdana\" size=[size] color=[color] >[Text]</font></b>"
						screen_loc= location
						C.screen+=src
						animate(src, alpha=255, time = 5, loop =1)

mob
	User
		var
			tmp
				questLogOpen =0
				questLogLastQuest = 0
		verb
			DisplayQuestLog()
				displayQuestLog(src)
		proc
			displayQuestLog(mob/User/U)

				//if(U.inShop) return
				U<<sound('BBs menu.wav',volume=20)
				if(U.questLogOpen == 0) // we check to see if the inventory is even open, just in case
					new/obj/questLog/HUD/questLogBackGround(src)

					U.onscreenText(U.client,"Mouse Required !","21,4:10", "yellow", "1", 50)
					U.questLogOpen=1
					var/screenY=9
					var/screenX=22
					var/count=0
					var/list/allItems = new()
					allItems += U.currentQuests
					allItems += U.completedQuests

					if(length(allItems)> 3)new/obj/questLog/HUD/downArrow(U) // if the inventory has more than 4 items we add the down arrow to the hud


					for(var/obj/quests/I in allItems) // creates and places the inventory
						var/obj/questLog/HUD/O= new()
						O.layer= 72
						O.icon='objDisplay.dmi'
						O.screen_loc="[screenX]:-44,[screenY]:9 "
						O.pixel_y = -100
						if(I in U.currentQuests ) // if the item is a clothe item we do it a lil differently
							I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
							O.icon_state= "currentQ"
						else if(I in U.completedQuests)
							I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
							O.icon_state= "completedQ"

						I.screen_loc="[screenX]:-18,[screenY]:10 "
					//	world<<"hello"
						U.client.screen += I
						U.client.screen += O
						I.pixel_y = -100
						animate(I, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)
						animate(O, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)
					//	new/obj/questLog/HUD/questNameDisplay(I, U, screenX, screenY) //  this will display the names of the objs accordingly
						screenY-- // next one is gonna be lower
						count++
						if(count==3)
							U.questLogLastQuest = 3
							return

						U.questLogLastQuest = count
				else

					U.questLogOpen=0
					U.questLogLastQuest = 0
					U.scrolling = 0
					for(var/obj/questLog/HUD/S in src.client.screen)
						src.client.screen -= S
					for(var/obj/quests/I in src.client.screen)
						src.client.screen -= I

mob
	proc
		questLogDown(mob/User/U, var/list/allItems, screenXN=22, screenYN=9)
			if(U.client)
				if( U.scrolling == 0 )// just in case
					U.scrolling=1
					var/screenY=screenYN
					var/screenX=screenXN

					var/number= U.questLogLastQuest+1

					for(var/obj/questLog/HUD/S in src.client.screen)
						if(istype(S, /obj/questLog/HUD/questLogBackGround))continue
						src.client.screen -= S
					for(var/obj/quests/I in src.client.screen)
						src.client.screen -= I

					new/obj/questLog/HUD/downArrow(U)
					new/obj/questLog/HUD/upArrow(U)

					if((number+3) > length(allItems))
						for(var/obj/questLog/HUD/downArrow/D in U.client.screen)
							U.client.screen -= D

					if((number-3) < 1 )
						for(var/obj/item/inventoryHUDs/upArrow/D in U.client.screen)
							U.client.screen -= D

					var/count=0
					//world<<"[length(allItems)]"
					for(var/i = U.questLogLastQuest+1; i <= length(allItems); i++)


						var/obj/quests/I = allItems[i]
						if(I)
							if(istype(I, /obj/quests ))
								var/obj/questLog/HUD/O= new()
								O.layer= 72
								O.icon='objDisplay.dmi'
								O.screen_loc="[screenX]:-44,[screenY]:9 "
								if(I in U.currentQuests )
									I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
									O.icon_state= "currentQ"
								else if(I in U.completedQuests)
									I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
									O.icon_state= "completedQ"

								I.screen_loc="[screenX]:-18,[screenY]:10 "
							//	world<<"hello"
								U.client.screen += I
								U.client.screen += O
								screenY-- // next one is gonna be lower
								count++
								if(count==3)
									U.scrolling=0
									U.questLogLastQuest = i
									//world<<"[U.questLogLastQuest ]"
									return
								U.questLogLastQuest = i
								//world<<"[U.questLogLastQuest ]"
					U.scrolling = 0
		questLogUp(mob/User/U, var/list/allItems)
			if(U.client)
				if(U.scrolling == 0)// just in case
					U.scrolling=1
					var/screenY=9
					var/screenX=22
					var/count=0
					var/count2=0
					var/number=0

					for(var/obj/questLog/HUD/S in src.client.screen)
						if(istype(S, /obj/questLog/HUD/questLogBackGround))continue
						src.client.screen -= S
					for(var/obj/quests/I in src.client.screen)
						src.client.screen -= I
					new/obj/questLog/HUD/downArrow(U)
					new/obj/questLog/HUD/upArrow(U)

					if((U.questLogLastQuest % 3) != 0)

						number=U.questLogLastQuest - (U.questLogLastQuest % 3)
						if(number==3)
							for(var/obj/quests/I in allItems) // creates and places the inventory
								var/obj/questLog/HUD/O= new()
								O.layer= 72
								O.icon='objDisplay.dmi'
								O.screen_loc="[screenX]:-44,[screenY]:9 "
								if(I in U.currentQuests ) // if the item is a clothe item we do it a lil differently
									I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
									O.icon_state= "currentQ"
								else if(I in U.completedQuests)
									I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
									O.icon_state= "completedQ"

								I.screen_loc="[screenX]:-18,[screenY]:10 "
							//	world<<"hello"
								U.client.screen += I
								U.client.screen += O
								screenY-- // next one is gonna be lower
								count++
								if(count==3)break
							U.questLogLastQuest = 3

							for(var/obj/questLog/HUD/upArrow/D in U.client.screen)
								U.client.screen -= D
							U.scrolling = 0
							return



						for(var/i = number-2; i <= length(allItems); i++)
							//world<<"i: [i]"
							var/obj/quests/I = allItems[i]
							if(I)
								if(istype(I,/obj/quests/ ))
									var/obj/questLog/HUD/O= new()
									O.layer= 72
									O.icon='objDisplay.dmi'
									O.screen_loc="[screenX]:-44,[screenY]:9 "
									if(I in U.currentQuests ) // if the item is a clothe item we do it a lil differently
										I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
										O.icon_state= "currentQ"
									else if(I in U.completedQuests)
										I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
										O.icon_state= "completedQ"

									I.screen_loc="[screenX]:-18,[screenY]:10 "
								//	world<<"hello"
									U.client.screen += I
									U.client.screen += O
								screenY-- // next one is gonna be lower

								count2++
								if(count2 == 3)

									U.scrolling=0
									U.questLogLastQuest = i
									//world<<"questLogLastQuest: [U.questLogLastQuest]"
									if(U.questLogLastQuest <= length(allItems))
										new/obj/questLog/HUD/downArrow(U, 1)
									if(U.questLogLastQuest == 3)
										for(var/obj/questLog/HUD/upArrow/A in U.client.screen)
											U.client.screen-= A
									return
							else
								continue

					else
						number = U.questLogLastQuest

						if(number==3)

							for(var/obj/quests/I in allItems) // creates and places the inventory
								if(istype(I,/obj ))
									var/obj/questLog/HUD/O= new()
									O.layer= 72
									O.icon='objDisplay.dmi'
									O.screen_loc="[screenX]:-44,[screenY]:9 "
									if(I in U.currentQuests ) // if the item is a clothe item we do it a lil differently
										I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
										O.icon_state= "currentQ"
									else if(I in U.completedQuests)
										I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
										O.icon_state= "completedQ"

									I.screen_loc="[screenX]:-18,[screenY]:10 "
								//	world<<"hello"
									U.client.screen += I
									U.client.screen += O
								screenY-- // next one is gonna be lower
								count++
								if(count==3)break
							U.questLogLastQuest = 3

							for(var/obj/questLog/HUD/upArrow/D in U.client.screen)
								U.client.screen -= D
							U.scrolling = 0
							new/obj/questLog/HUD/downArrow(U, 1)
							return

						for(var/i = number-5; i <= length(allItems), i++)
							var/obj/quests/I = allItems[i]
							if(I)
								if(istype(I,/obj))
									var/obj/questLog/HUD/O= new()
									O.layer= 72
									O.icon='objDisplay.dmi'
									O.screen_loc="[screenX]:-44,[screenY]:9 "
									if(I in U.currentQuests ) // if the item is a clothe item we do it a lil differently
										I.maptext= "<b><font color = yellow face= bubble>[I.npcAssigned.name]"
										O.icon_state= "currentQ"
									else if(I in U.completedQuests)
										I.maptext= "<b><font color = green face= bubble>[I.npcAssigned.name]"
										O.icon_state= "completedQ"

									I.screen_loc="[screenX]:-18,[screenY]:10 "
								//	world<<"hello"
									U.client.screen += I
									U.client.screen += O
								screenY-- // next one is gonna be lower

								count2++
								if(count2 == 3)
									U.scrolling=0
									U.questLogLastQuest = i
									if(U.questLogLastQuest < length(allItems))
										new/obj/questLog/HUD/downArrow(U, 1)
									if(U.questLogLastQuest == 3)
										for(var/obj/questLog/HUD/upArrow/A in U.client.screen)
											U.client.screen-= A
									return

								U.questLogLastQuest=i

					if(U.questLogLastQuest < length(allItems))
						new/obj/questLog/HUD/downArrow(U, 1)

					if(U.questLogLastQuest == 3)
						for(var/obj/questLog/HUD/upArrow/I in U.client.screen)
							U.client.screen-= I

					U.scrolling = 0


		displayNewQuest(mob/User/U, obj/quests/Q) // this just shows the new quest and description when user receives a quest
			for(var/obj/questHud/N in U.client.screen)
				U.client.screen -= N

			var/tmp/obj/questHud/newQuest/N = new
			var/tmp/obj/questHud/questDescription/D = new

			U.client.screen += N
			U<<sound('buySound.wav',volume=20)
			N.alpha = 100
			N.pixel_x=-100
			animate(N, alpha = 255, pixel_x=0, time = 5)


			D.maptext = Q.description
		//	world<<"[D.maptext]"
			D.alpha = 100
			D.pixel_x= -100
			spawn(20)
				if(U.client && D && N)
					U.client.screen += D
					U<<sound('questDescription.wav',volume=20)
					animate(D, alpha = 255, pixel_x=0, time = 10, easing = ELASTIC_EASING)
					spawn(50)
						if(U.client && D && N)
							animate(N, alpha = 100, pixel_x=-300, time = 10)
							animate(D, alpha = 100, pixel_x=-300, time = 10)
							spawn(10)
								if(U.client && D && N)
									U.client.screen-= D
									U.client.screen-= N





		updateQuest(mob/User/U, var/mob/E) // this one checks to see if a mob you killed  is part of a quest. then displays it.
			for(var/obj/quests/O in U.currentQuests)
				if(O.enemyTarget.name == E.name)
					O.enemyCurrentAmount++
					if(O.enemyCurrentAmount >= O.enemyTotalAmount)
						O.enemyCurrentAmount = O.enemyTotalAmount
						O.status = 1
					for(var/obj/questHud/N in U.client.screen)
						U.client.screen -= N

					var/tmp/obj/questHud/questDescription/D = new
					D.maptext = "<b><font valign= right  color=yellow >� [O.npcAssigned.name]<font valign= right  color=#FBFF77 >: [O.enemyCurrentAmount ]/[O.enemyTotalAmount]<b>"
				//	world<<"[O.enemyCurrentAmount ]"
					D.alpha = 100
					D.pixel_x= -100
					U.client.screen += D
					U<<sound('questDescription.wav',volume=20)
					animate(D, alpha = 255, pixel_x=0, time = 10, easing = ELASTIC_EASING)
					spawn(50)
						if(D && U.client)
							animate(D, alpha = 255, pixel_x=-300, time = 10)
							spawn(10)
								if(D && U.client)U.client.screen -= D

		displayCompletedQuest(mob/User/U, obj/quests/Q)
			for(var/obj/questHud/N in U.client.screen)
				U.client.screen -= N

			var/tmp/obj/questHud/newItem/N = new
			var/tmp/obj/questHud/itemsReceived/N2 = new
			var/tmp/obj/questHud/itemsReceived/N3 = new
			var/tmp/obj/questHud/itemsReceived/N4 = new
			N2.screen_loc= "1,15"
			N3.screen_loc= "1,14"
			N4.screen_loc= "1,13"

			N2.maptext= "<b><font valign= right  face='Bubble' color=yellow >� Munny + [Q.munnyReward] !"
			N3.maptext= "<b><font valign= right  face='Bubble' color=yellow >� Exp + [Q.expReward] !"

			//world<<"[Q.rewardObj]"
			U.currentExp += Q.expReward
			levelUpCheck(U)
			U.munny += Q.munnyReward
			if(Q.rewardObj)

				var/obj/Copy = Q.rewardObj
				var/obj/O = new Copy.type
				if(istype(O,/obj/item/potions))
					U.itemInventory.Add(O)

				else if(istype(O,/obj/item/clothes))
					if(O.type in U.keyBladeInventory)
						del O
					else
						U.clothesInventory.Add(O)

				else if(istype(O,/obj/abilities/actionAbilitites) )
					if(O.type in U.abilitiesInventory)
						del O
					else
						U.abilitiesInventory.Add(O)

				else if(istype(O,/obj/abilities/rings) )
					U.ringsInventory.Add(O)

				else if(istype(O,/obj/magic) )
					if(O.type in U.magicInventory)
						del O
					else
						U.magicInventory.Add(O)



				if(O)
					N4.maptext= "<b><font valign= right  face='Bubble' color=yellow >� New Item: [O.name]!"

			U.client.screen += N
			U<<sound('buySound.wav',volume=20)
			N.pixel_x=-100
			animate(N, alpha = 255, pixel_x=0, time = 5)
			spawn(2)
				if(U.client)
					U.client.screen += N2
					U<<sound('buySound.wav',volume=20)
					N2.pixel_x=-100
					animate(N2, alpha = 255, pixel_x=0, time = 5)
			spawn(4)
				if(U.client)
					U.client.screen += N3
					U<<sound('buySound.wav',volume=20)
					N3.pixel_x=-100
					animate(N3, alpha = 255, pixel_x=0, time = 5)
			spawn(6)
				if(U.client)
					U.client.screen += N4
					U<<sound('buySound.wav',volume=20)
					N4.pixel_x=-100
					animate(N4, alpha = 255, pixel_x=0, time = 5)
			spawn(50)
				if(U.client && N && N2 && N3 && N4)
					animate(N, pixel_x=-300, time = 10)
					animate(N2,  pixel_x=-300, time = 10)
					animate(N3,  pixel_x=-300, time = 10)
					animate(N4,  pixel_x=-300, time = 10)

					spawn(10)
						if(U.client && N && N2 && N3 && N4)
							for(var/obj/questHud/H in U.client.screen)
								U.client.screen -= H
								del(N)
obj
	quests
		maptext_width = 100
		layer = 72
		mouse_opacity=2
		var
			status =0 // 0 for incomplete, 1 for complete
			repeat = 0 // 1 if the quest can be repeated
			currentLine // the current line of the dialogue
			enemyTotalAmount// the amount in total required
			enemyCurrentAmount = 0// the current amount
			munnyReward // the munny reward
			expReward // the exp reward

			list
				dialogue = new// the dialogue of the quest.
			mob
				enemyTarget// the enemy needed to kill
				npcTarget// if the target is another npc
				npcAssigned// the npc that assigned the quest
			obj
				rewardObj

		MouseEntered()
			..()
			new/obj/questLog/HUD/objDescription(usr.client, src.description, "20:17,1:-23")
			src.maptext= "<b><font color = #FBFF77 face= bubble>[src.npcAssigned.name]"
		//	world<<"yeah2"

		MouseExited ()
			..()
			for(var/obj/questLog/HUD/objDescription/D in usr.client.screen)
				usr.client.screen-=D
				del(D)

			if(src in usr.currentQuests ) // if the item is a clothe item we do it a lil differently
				src.maptext= "<b><font color = yellow face= bubble>[src.npcAssigned.name]"
			else if(src in usr.completedQuests)
				src.maptext= "<b><font color = green face= bubble>[src.npcAssigned.name]"

		proc
			Copy()

		killEnemy
			name= "Kill Enemy"

			Copy()
				var/result = new src.type(src.npcAssigned, src.enemyTotalAmount, src.enemyTarget, src.rewardObj, src.expReward , src.munnyReward, src.description, src.repeat)
				return result
			New(mob/Interactive/A, var/TA, mob/E, obj/R, var/expRe, var/munnyRe, var/description, var/Repeat=1)
				..()
			//	world<<"aqui2"

				if(A && TA && E)
					src.repeat = Repeat
					src.npcAssigned = A
					src.enemyTotalAmount = TA
					src.enemyTarget = E
					src.rewardObj = R
					//world<<"[src.rewardObj]"
					src.expReward = expRe
					src.munnyReward = munnyRe
					src.description = description
					src.dialogue = A.dialogue
