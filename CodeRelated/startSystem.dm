obj

	beginningScreen
		newButton
			icon='newButton.dmi'
			screen_loc="8,10"
			mouse_opacity = 2
			layer=97
			mouse_over_pointer = 'mouseOverCursor.dmi'
			alpha = 150
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src
			MouseEntered()
				..()
				alpha=255
			//	icon_state = "3"

			MouseExited()
			//	icon_state= ""
				alpha= 150
				animate(src, transform= null, time = 3, loop=1)
				..()
			Click()
				..()
				usr.dialogueYesNo(src, "Starting a new game will erase all existing progress. Would you like to continue ?") // located in characterCreation



		loadButton
			icon='loadButton.dmi'
			screen_loc="18,10"
			mouse_opacity = 2
			layer=97
			mouse_over_pointer = 'mouseOverCursor.dmi'
			alpha = 150
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

			MouseEntered()
				..()
				alpha=255
			//	icon_state = "2"
			MouseExited()
				..()
			//	icon_state= ""
				alpha= 150
				animate(src, transform= null, time = 3, loop=1)
			Click()
				..()

				if(fexists("Saves/[usr.ckey].sav"))
					usr.dialogueYesNo(src, "<font color = green>Character found!</font> Continue from your previous checkpoint?") // located in characterCreation
				else
					usr.dialogueOk(src, "<font color = white align = center>No character found!") // located in characterCreation

		clickToBegin
			icon='gameTitle.dmi'
			layer=98
			var/clicked=0
			mouse_opacity = 2
			mouse_over_pointer = 'mouseOverCursor.dmi'
			alpha = 150
			MouseEntered()
				..()
				icon_state= "12"
				alpha=255

			MouseExited()
				..()
				icon_state= "1"
				alpha= 150

			New(mob/User/U)
				..()
				if(U)
					src.screen_loc="9, 9"
					U.client.screen+=src



			Click()
				..()
				if(src.clicked == 1)return
				src.clicked=1

				usr<<sound('curtainsOpen.wav',volume=30)
				animate(src,  alpha= 255, transform = matrix(0, 270, MATRIX_TRANSLATE), time = 15, loop=1, easing =BOUNCE_EASING )//transform is the correct for screen objs

				spawn(14)
					if(src && usr.client)
						new/obj/beginningScreen/gameTitle(usr)
						usr.client.screen -= src

				for(var/obj/beginningScreen/fogTop/T in usr.client.screen)
					animate(T,  transform = matrix(0, 250, MATRIX_TRANSLATE), time = 15, loop=1, easing =BOUNCE_EASING )
					spawn(14)
						if(usr.client && T)
							usr.client.screen -= T
							new/obj/beginningScreen/fogTop2(usr)



				for(var/obj/beginningScreen/fogBottom/T2 in usr.client.screen)
					animate(T2,  transform = matrix(0, -270, MATRIX_TRANSLATE), time = 15, loop=1, easing =BOUNCE_EASING )
					spawn(14)
						if(usr.client && T2)

							usr.client.screen -= T2
							new/obj/beginningScreen/fogBottom2(usr)



				new/obj/beginningScreen/newButton(usr)
				new/obj/beginningScreen/loadButton(usr)




		fogTop
			icon='lockOnFog.dmi'
			icon_state="2"
			layer=97
			alpha = 250
			New(mob/User/U)
				..()
				if(U)
					animate(src,  alpha = 200, time = 3)
					src.screen_loc="WEST,NORTH to EAST,10"
					U.client.screen+=src



		fogBottom
			icon='lockOnFog.dmi'
			icon_state="2"
			layer=97
			alpha = 250
			New(mob/User/U)
				..()
				if(U)
					animate(src,  alpha = 200, time = 3)
					src.screen_loc="WEST,SOUTH to EAST,10"
					U.client.screen += src


		fogTop2
			icon='lockOnFog.dmi'
			icon_state="2"
			layer=97
			screen_loc="WEST,NORTH to EAST,17:20"
			alpha = 200
			New(mob/User/U)
				..()
				if(U)
					for(var/obj/beginningScreen/fogTop/T in U.client.screen)
						U.client.screen -= T
					for(var/obj/beginningScreen/fogBottom/T in U.client.screen)
						U.client.screen -= T
					U.client.screen+=src



		fogBottom2
			icon='lockOnFog.dmi'
			icon_state="2"
			layer=97
			alpha = 200
			New(mob/User/U)
				..()
				if(U)
					src.screen_loc="WEST,SOUTH to EAST,2:20"
					U.client.screen += src
		gameTitle
			icon='gameTitle.dmi'
			layer=98
			screen_loc="9, 17:23"
			New(mob/User/U)
				..()
				if(U)
					for(var/obj/beginningScreen/gameTitle/T in U.client.screen)
						U.client.screen -= T
					U.client.screen += src
		skip
			maptext="<b>SKIP >>></b>"
			maptext_width= 100
			var/clicked=0
			screen_loc="1:20,20"
			mouse_opacity=2
			alpha=150
			mouse_over_pointer = 'mouseOverCursor.dmi'
			Click()
				..()
				if(src.clicked)return
				usr<<sound('select.wav',volume=20)
				usr.client.screen-=src
				src.clicked=1
				usr.FadeScreenWhite()
				usr.loc=locate(41,14,26) // here begins the one for skip

				usr<<sound('characterBeginning.ogg',1,0,1,20)
				new/obj/characterCreation/background(usr)
				new/obj/characterCreation/fakeUser(usr)
				new/obj/characterCreation/objectCreator(usr)
				new/obj/characterCreation/nextArrow(usr)
				//new/obj/promptInterface/fogAll(usr)
				usr.UnFadeScreenWhite()




				del(src)


			MouseEntered()
				..()
				src.alpha=255
			MouseExited()
				..()
				src.alpha=150

		skip2
			layer=999
			maptext="<b>SKIP >>></b>"
			maptext_width= 100
			var/clicked=0
			screen_loc="1:20,20"
			mouse_opacity=2
			alpha=150
			mouse_over_pointer = 'mouseOverCursor.dmi'
			Click()
				..()
				if(src.clicked)return
				src.clicked=1
				usr<<sound('select.wav',volume=20)
				for(var/obj/beginningScreen/skip2/S in usr.client.screen)
					usr.client.screen-=S
					S.clicked=1
				usr.client.screen-=src
				usr.FadeScreenWhite()
				usr<<sound('hercules.ogg',1,0,1,20)
				usr.loc=locate(52,36,22)
				usr.beginCombatTut(usr)
				usr.frozen=0



			MouseEntered()
				..()
				src.alpha=255
			MouseExited()
				..()
				src.alpha=150


		skip3
			layer=999
			maptext="<b>SKIP >>></b>"
			maptext_width= 100
			var/clicked=0
			screen_loc="1:20,20"
			mouse_opacity=2
			alpha=150
			mouse_over_pointer = 'mouseOverCursor.dmi'
			Click()
				..()
				if(src.clicked)return
				src.clicked=1
				usr<<sound('select.wav',volume=20)
				winset(usr,"default","macro=;")
				for(var/obj/beginningScreen/skip3/S in usr.client.screen)
					usr.client.screen-=S
					S.clicked=1
				usr.client.screen-=src
				usr.FadeScreenWhite()

				usr.frozen=1
				usr.client.perspective = EYE_PERSPECTIVE

				var/obj/eyeLocator/eyeLoc=new()
				eyeLoc.loc = locate(41,14,26)
				usr.client.eye= eyeLoc
				for(var/obj/S in usr.client.screen)
					usr.client.screen-=S
				usr.ApplyClose(usr)
				new/obj/selections/selectionBackground(usr, "6:-10,4")
				usr<<sound('decisions.ogg',1,0,1,20)
				//del(src)


			MouseEntered()
				..()
				src.alpha=255
			MouseExited()
				..()
				src.alpha=150

		byondLogo
			icon='byondLogo.png'
			New()
				..()
				spawn()
					alpha=0
					sleep(10)
					animate(src, time = 30, alpha=255,  loop =1)
					sleep(30)
					animate(src, time = 30, alpha=0,  loop =1)
					sleep(30)
					del(src)
		ourLogo
			icon='byondLogo.png'
			New()
				..()
				alpha=0
				sleep(10)
				animate(src, time = 30, alpha=255,  loop =1)
				sleep(30)
				animate(src, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(src)
		gameTitle
			icon='gameTitle.dmi'
		startRain
			icon='rainDrop.dmi'
			icon_state="drop"
			New()
				..()
/*
				spawn()
					spawn(rand(20,40))
						new/obj/beginningScreen/startRain
					loc= locate(rand(40, 52),rand(41,47),24)
					pixel_y= 500
					animate(src, time = 30, pixel_y=0,  loop =1)


					spawn(30)

						src.icon_state=pick("crater1","crater2","crater3","crater4")
						sleep(50)
						del(src)*/


		clickToStart
			maptext_width=450
			maptext="<b><font face=\"Verdana\" size=4 color=white >Click to begin</font></b>"
			mouse_opacity= 2
			mouse_over_pointer = MOUSE_HAND_POINTER
			pixel_x=-10
			New()
				..()
				while(src)

					animate(src, time = 30, alpha=0,  loop =1)
					sleep(30)
					animate(src, time = 30, alpha=255,  loop =1)
					sleep(30)


			Click()
				..()

				usr.startCinematic(usr)
				if(usr.client)
					var/obj/item/clothes/soraHair/S22 = new()
					usr.clothesEquipped += S22
					usr.overlays+= S22
					var/obj/item/clothes/shirt/S23 = new()
					usr.clothesInventory.Add(S23)
					usr.clothesEquipped += S23
					usr.overlays+= S23
			MouseEntered()
				..()
				src.alpha=255


		arrow
			icon='arrow.dmi'
			layer=999
			New(mob/User/U, var/location, var/direction, var/time=50)
				..()
				if(U)
					src.screen_loc = location
					icon_state= direction
					U.client.screen += src
					spawn(time)
						if(src)
							if(U)
								animate(src, alpha=0, time= 40)
								sleep(40)
								U.client.screen -= src
								del(src)

	selections
		var/selected=0
		MouseEntered()
			for(var/obj/selections/D)
				if(D.selected==1)return
			new/obj/selections/classDescription(usr.client, src.description, "7,2:-10" )

			..()
		MouseExited ()
			..()
			for(var/obj/selections/D)
				if(D.selected==1)return
			for(var/obj/selections/classDescription/D in usr.client.screen)
				del(D)



		selectionBackground
			icon='selectionBackg.dmi'
			alpha = 245
			layer=998
			New(mob/User/U, var/location)
				..()
				if(U)
					new/obj/selections/selectionSword(U)
					new/obj/selections/selectionShield(U)
					new/obj/selections/selectionStaff(U)
					src.screen_loc = location
					U.client.screen += src



		selectionSword
			icon='selections.dmi'
			icon_state="sword1"
			description="The power of the <font color=#FF8736>warrior</font>. Invincible courage. A power of terrible destruction."
			screen_loc = "7:10,10"
			layer=999
			New(mob/User/U, var/location)
				..()
				if(U)
					U.client.screen += src
			MouseEntered()

				src.icon_state="sword12"

				..()
			MouseExited()
				..()
				if(src.selected==1)return
				src.icon_state="sword1"
			Click()
				..()

				usr<<sound('select2.wav',volume=10)
				for(var/obj/selections/selectionStaff/D in usr.client.screen)
					D.icon_state="staff1"
					D.selected=0
				for(var/obj/selections/selectionShield/D in usr.client.screen)
					D.icon_state="shield1"
					D.selected=0
				src.selected=1
				src.icon_state="sword12"

				new/obj/selections/classSelect(usr.client, src.description, "13,1:-50" )
				new/obj/selections/classDescription(usr.client, src.description, "7,2:-10" )
				new/obj/selections/checkMark(usr.client)
				usr.firstDecision="sword"



		selectionStaff
			icon='selections.dmi'
			icon_state="staff1"
			description="The power of the <font color=#47F4FF>mystic</font>. Inner strength. A power of wonder and ruin. "
			layer=999
			New(mob/User/U, var/location)
				..()
				if(U)
					src.screen_loc = "21,10"
					U.client.screen += src
			MouseEntered()

				src.icon_state="staff12"

				..()

			MouseExited()
				..()
				if(src.selected==1)return
				src.icon_state="staff1"

			Click()
				..()
				usr<<sound('select2.wav',volume=10)
				for(var/obj/selections/selectionSword/D in usr.client.screen)
					D.icon_state="sword1"
					D.selected=0
				for(var/obj/selections/selectionShield/D in usr.client.screen)
					D.icon_state="shield1"
					D.selected=0
				src.selected=1
				src.icon_state="staff12"
				new/obj/selections/classSelect(usr.client, src.description, "13,1:-50" )
				new/obj/selections/classDescription(usr.client, src.description, "7,2:-10" )
				new/obj/selections/checkMark(usr.client)
				usr.firstDecision="staff"



		selectionShield
			icon='selections.dmi'
			icon_state="shield1"
			description="The power of the <font color= green>guardian</font>. Kindness to aid friends. A power to repel all."
			layer=999
			New(mob/User/U, var/location)
				..()
				if(U)
					src.screen_loc =  "15:-25,10"
					U.client.screen += src
			MouseEntered()
				src.icon_state="shield12"
				..()
			MouseExited()
				..()
				if(src.selected==1)return
				src.icon_state="shield1"
			Click()
				..()
				usr<<sound('select2.wav',volume=10)
				for(var/obj/selections/selectionSword/D in usr.client.screen)
					D.icon_state="sword1"
					D.selected=0
				for(var/obj/selections/selectionStaff/D in usr.client.screen)
					D.icon_state="staff1"
					D.selected=0
				src.selected=1
				src.icon_state="shield12"
				new/obj/selections/classSelect(usr.client, src.description, "13,1:-50" )
				new/obj/selections/classDescription(usr.client, src.description, "7,2:-10" )
				new/obj/selections/checkMark(usr.client)
				usr.firstDecision="shield"



		classDescription
			layer=999
			maptext_width=600
			maptext_height=200
			alpha=0
			New(client/C, Text as text, var/location, var/color="white", var/size=3)
				..()
				for(var/obj/selections/classDescription/D in usr.client.screen)
					usr.client.screen-=D
					del(D)
				maptext="<b><font valign= top face=bubble size=[size] color=[color] >[Text]</font></b>"
				screen_loc= location
				C.screen+=src
				animate(src, alpha=255, time = 10, loop =1)



		classSelect
			layer=999
			maptext_width=600
			maptext_height=200
			alpha=0
			New(client/C, Text as text, var/location, var/color="white", var/size=3)
				..()
				if(C.mob)
					for(var/obj/selections/classSelect/D in usr.client.screen)
						usr.client.screen-=D
						del(D)
					maptext="<b><font valign= top face=bubble size=[size] color=yellow >Is this the power you seek ?</font></b>"
					screen_loc= location
					C.screen+=src
					animate(src, alpha=255, time = 10, loop =1)

		checkMark
			layer=999
			icon='selections.dmi'
			icon_state="check"
			alpha=0
			New(client/C)
				..()
				if(C.mob)
					for(var/obj/selections/checkMark/D in usr.client.screen)
						usr.client.screen-=D
						del(D)
					screen_loc= "21,4:-10"
					C.screen+=src
					animate(src, alpha=200, time = 10, loop =1)


			MouseEntered()
				alpha=255
				src.icon_state="check2"
				..()
			MouseExited()
				..()
				alpha=200
				icon_state="check"
			Click()
				..()
				src.icon_state="check2"
				usr<<sound('select.wav',volume=10)
				spawn(1)
					icon_state="check"
					for(var/obj/selections/S in usr.client.screen)
						usr.client.screen -= S
					usr.twilightTownBegin()

mob
	proc
		startCinematic(mob/User/U)
			src<<sound('khIntro.ogg',0,0,1,10)
			var/obj/beginningScreen/skip/S= new()

			FadeScreenWhite()
			for(var/obj/promptInterface/P in U.client.screen)
				U.client.screen -= P
			for(var/obj/beginningScreen/P in U.client.screen)
				U.client.screen -= P
			U.loc=locate(61,61,23)
			UnFadeScreenWhite()
			sleep(30)

			U.introText(U.client,"In ancient times people believed that light  ","7,13","white",3,30)
			U.introText(U.client,"In ancient times people believed that light  ","7,13","white",3,30)

			sleep(20)
			U.client.screen+=S
			if(S.clicked==1)return
			U.introText(U.client,"was a gift from an unseen land  ","4,9","grey",3,30)
			U.introText(U.client,"was a gift from an unseen land  ","4,9","grey",3,30)
			sleep(20)
			if(S.clicked==1)return
			U.introText(U.client,"By the name of...  ","7,7","white",3,20)
			U.introText(U.client,"By the name of...  ","7,7","white",3,20)
			sleep(40)
			if(S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Kingdom Hearts ","7,13","white",4,80)
			sleep(30)
			if(S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"- Master Xehanort ","10,12","white",3,50)
			sleep(50)
			if(S.clicked==1)return
			U.introText(U.client,"Warriors vied for that precious light, thus beginning the Keyblade War. ","5,9","white",3,30)
			U.introText(U.client,"Warriors vied for that precious light, thus beginning the Keyblade War. ","5,9","white",3,30)
			sleep(60)
			if(S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"With time, a <font color=white>Keyblade Academy </font>was formed ","7,13","grey",3,30)
			sleep(10)
			if(S.clicked==1)return
			U.introText(U.client,"in the hopes of training those with the <font color=white>purest of hearts</font>  ","6,11","grey",3,30)
			sleep(10)
			if(S.clicked==1)return
			U.introText(U.client,"to become...  ","8,9","white",3,20)
			U.introText(U.client,"to become...  ","8,9","white",3,20)
			sleep(50)
			if(S.clicked==1)return
			var/image/I = image('gameTitle.dmi', U)
			I.pixel_x=-35
			I.loc=locate(57,62,23)
			I.alpha=0
			U<<I
			animate(I, time = 30, alpha=255,  loop =1)
			sleep(60)
			if(S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"This is where your journey begins...  ","8,10","white",3,70)
			animate(I, time = 30, alpha=0,  loop =1)
			sleep(50)
			del(I)
			if(S.clicked==1)return
			U.client.screen-=S
			FadeScreenWhite()
			U<<sound('characterBeginning.ogg',1,0,1,20)
			U.newFadeInWhiteProc(U)
			U.loc=locate(41,14,26) // here begins the one for skip					//new/obj/promptInterface/fogAll(usr)
			new/obj/characterCreation/background(U)
			new/obj/characterCreation/fakeUser(U)
			new/obj/characterCreation/objectCreator(U)
			new/obj/characterCreation/nextArrow(U)



		beginTutorial(mob/User/U)
			var
				tmp
					check=0
			var/obj/item/potions/potion/P = new()
			var/obj/item/potions/hiPotion/P2 = new()
			var/obj/item/potions/ether/P3 = new()
			var/obj/beginningScreen/skip2/S= new()
			U.itemInventory.Add(P)
			U.itemInventory.Add(P)
			U.itemInventory.Add(P2)
			U.itemInventory.Add(P3)
			U.itemInventory.Add(P3)
			U.itemInventory.Add(P3)
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Welcome to your conscience [src] !\"  ","7,16","white",3,40)
			U.client.screen+=S
			if(S.clicked==1)return
			//world<<"[S.clicked]"
			sleep(50)
			if(S && S.clicked==1)return

			U.onscreenTextFadeIn(U.client,"Jiminy: \"This room allows you to communicate with your inner conscience.\"  ","6,14","white",3,30)
			sleep(30)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Which(Surprise!), is me Jiminy Cricket !\"  ","8,16","white",3,30)
			sleep(60)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"If you follow my instructions you'll be sure to succeed in your journey !\"  ","5,15","white",3,50)
			sleep(80)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Okay, so let's get started by going over some basic controls.\"  ","4,16","white",3,30)
			sleep(60)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"As you already know the <font color=white>directional arrows</font> are used for movement.\"  ","3,16","grey",3,90)
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Go ahead and move around for a bit.\"  ","7,14","grey",3,90)
			sleep(150)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Next on our list is your <font color=green>commands menu</font>.\"  ","7,16","white",3,70)
			U.onscreenTextFadeIn(U.client," \"Pay attention this is important !\"  ","8,15","white",3,40)
			new/obj/beginningScreen/arrow(U, "3,8", "down")
			sleep(70)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"To scroll <font color=yellow>UP</font> and <font color=yellow>DOWN</font> the commands use the <font color=yellow>W</font> and <font color=yellow>S</font> keys.\"  ","6,14","grey",3,90)
			sleep(120)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"To <font color=yellow>ACTIVATE</font> a command, use the <font color=yellow>A </font>key.\"  ","7,16","grey",3,90)
			sleep(30)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"To go <font color=yellow>BACK</font> in the command menu, use the <font color=yellow>Q </font>key.\"  ","6,14","grey",3,60)
			sleep(100)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"That's all for commands ! I'll give you a few seconds to practice.\"  ","7,16","grey",3,30)
			sleep(60)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"You will notice a delay between attacks. This will change as you level and depending on the keyblade you wield.\"  ","6,16","grey",3,30)
			sleep(60)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Okay ! Now that we have that down, we can move to <font color=green>slotting</font> and your <font color=green>inventory</font>.\"  ","7,16","white",3,60)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"A proper <font color=white>slotting strategy</font> along with <font color=white>mastering of the commands</font> will determine your success in battle.\"  ","6,16","grey",3,60)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"For slotting we'll need your <font color=yellow>INVENTORY</font>, so open it up by pressing the <font color=yellow>NUMBER 1</font> key.\"  ","6,16","grey",3,90)
			sleep(30)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Open up your inventory.\"  ","6,15","white",3,20)

			while(check ==0)
				if(U.inventoryOpen)
					check=1
					if(S && S.clicked==1)return
					U.onscreenTextFadeIn(U.client,"Jiminy: \"<font color=yellow>The mouse</font> is rarely used unless instructed.\"  ","5,14","white",3,60)
					new/obj/beginningScreen/arrow(U, "7:13,4:-13", "right", 15)
					sleep(90)
					U.onscreenTextFadeIn(U.client,"Jiminy: \"I have packed your inventory with several items to help you get started.\"  ","5,14","white",3,90)
					U.onscreenTextFadeIn(U.client,"Jiminy: \"To <font color=yellow>interact</font> with any of these you simply <font color=yellow>click</font> them.\"  ","5,13","grey",3,90)

				U.onscreenTextFadeIn(U.client,"Jiminy: \"Open up your inventory.\"  ","6,15","white",3,1)
				sleep(3)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Now you can begin slotting your <font color=green>magic</font> and <font color=green>items</font> for easy use in the commands menu.\"  ","5,13","white",3,60)
			sleep(60)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"<font color=green>Abilities</font> on the other hand, have to be equipped with <font color=green>Ability Points(AP)</font>.\"  ","5,16","grey",3,80)
			sleep(110)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"You'll gain AP by leveling up and progressing through the game.\"  ","5,16","white",3,60)
			sleep(30)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"That should be all on controls ! With the right assortment of abilities, magic and items you should be on your way into The Academy.\"  ","5,14","grey",3,60)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenTextFadeIn(U.client,"Jiminy: \"Oh and there's one more thing before you leave: A brief lesson in combat.\"  ","5,16","white",3,60)
			sleep(60)
			if(S && S.clicked==1)return
			usr.newFadeInWhiteProc(usr)
			//winset(usr,"default","macro=;")
			for(var/obj/beginningScreen/skip2/S1 in usr.client.screen)
				usr.client.screen-=S1
				S.clicked=1

			usr.FadeScreenWhite()
			usr<<sound('hercules.ogg',1,0,1,20)
			usr.loc=locate(53,36,22)
			usr.beginCombatTut(usr)
			usr.frozen=0



		beginYensidPart()
			src.frozen=1
			src.loc=locate(78,25,20)
			src.dir=NORTH
			src.onscreenTextFadeIn(src.client,"\"I knew you could do it !\" - Mickey  ","7,18","white",3,30)
			sleep(10)
			src.onscreenTextFadeIn(src.client,"\"Well done !\" - Donald  ","7,17","white",3,30)
			sleep(10)
			src.onscreenTextFadeIn(src.client,"\"We believed in ya !\" - Goofy  ","7,16","white",3,30)
			sleep(70)
			new/mob/Interactive/chatNPC/yensid(78,29,20)
			sleep(60)
			src.onscreenTextFadeIn(src.client," \"If you're here... Then it must mean you didn't let anything get in the way of your dream...\"  ","5,18","white",3,60)
			sleep(20)
			src.onscreenTextFadeIn(src.client," \"You're still here ?!\" -Donald  ","5,10","#404040",2,40)
			sleep(8)
			src.onscreenTextFadeIn(src.client," \"Time: 254s\" ","15,15","#202020",2,40)
			sleep(3)
			src.onscreenTextFadeIn(src.client," \"Heartless\" ","16,8","#404040",2,40)
			sleep(50)


			src.onscreenTextFadeIn(src.client," \"if you havent figured it out by now....\"  ","5,18","white",3,60)
			sleep(20)
			src.onscreenTextFadeIn(src.client,"\"The timer.\"   ","7,17","white",3,50)
			sleep(10)
			src.onscreenTextFadeIn(src.client,"\"Donald.\"   ","7,16","white",3,50)


			spawn(5)
				src.onscreenTextFadeIn(src.client," \"3 Tests\" ","16,8","#404040",2,40)
				src.onscreenTextFadeIn(src.client," \"3 Tests\"  ","17,15","#202020",2,40)
				src.onscreenTextFadeIn(src.client," \"3 Tests\"  ","5,10","#202020",2,40)
				sleep(2)
			sleep(10)
			src.onscreenTextFadeIn(src.client,"\"The foes faced...\" ","7:-10,15","white",3,50)
			sleep(80)
			src.onscreenTextFadeIn(src.client,"\"They were just a distraction. The real test, is what's in your heart...\" ","5,18","white",3,50)
			sleep(50)
			src.onscreenTextFadeIn(src.client,"\"When things looked down... The courage, determination and hope in your heart carried you past all obstacles.\" ","5,9","white",3,60)
			sleep(90)
			src.onscreenTextFadeIn(src.client,"\"Those 3 qualities are the key ingredients for the <font color=yellow>purest of hearts</font>\" ","5,18","white",3,50)
			sleep(60)
			src.onscreenTextFadeIn(src.client,"\"With that said...\"","5,17","white",3,50)
			sleep(20)
			src.onscreenTextFadeIn(src.client,"<font color=yellow>\"The keyblade Academy is proud to welcome you [src]... ","5,9","white",3,50)
			sleep(20)
			if(src.firstDecision == "sword")
				src.onscreenTextFadeIn(src.client,"<font color=yellow> As part of this years's upcoming Valor class !\" ","7,8","white",3,50)

			else if(src.firstDecision =="shield")
				src.onscreenTextFadeIn(src.client,"<font color=yellow> As part of this years's upcoming Guardian class !\" ","7,8","white",3,50)
			else if(src.firstDecision =="staff")
				src.onscreenTextFadeIn(src.client,"<font color=yellow> As part of this years's upcoming Wisdom class !\" ","7,8","white",3,50)
			sleep(10)
			src.onscreenTextFadeIn(src.client,"<font color=yellow> - Headmaster Yensid  ","10,7","white",3,50)
			sleep(80)

			src.newFadeInProc(src)
			src.delHUD(src)
			client.perspective = EYE_PERSPECTIVE
			var/obj/eyeLocator/eyeLoc=new()
			eyeLoc.loc = locate(65,4,20)
			client.eye= eyeLoc

			src.loc=locate(61,55,1)

			src.icon=null

			src.onscreenTextFadeIn(src.client,"Months Later...","15:-5,19", "#FFFFFF", "4", 30)
			sleep(60)


			var/image/I = image('twilightTownTitle.png',src)
			src<<sound('twilightTown.ogg',volume=50,channel=1, repeat=1)
			I.pixel_x = 10
			I.loc=locate(53,90,1)
			I.alpha= 200
			src<<I
			var/obj/eyeLocator/eyeLoc2=new()
			eyeLoc2.loc = locate(61,92,1)
			src.newFadeInProc(src)


			client.eye= eyeLoc2
			src.newFadeInProc(src)

			src.loc=locate(61,55,1)
			src.icon='UserMob.dmi'
			src.dir=SOUTH
			animate(I, alpha =0  ,time = 60, loop =1)
			spawn(30)

				while(eyeLoc2.y > src.y+1 )
					walk(eyeLoc2,SOUTH,0,3)
					sleep(3)

				walk(eyeLoc2,0)
				src.newFadeInWhiteProc(src)
				eyeLoc2.loc=locate(38,56,19)
				//src<<sound('sanctuary.ogg',volume=50,channel=1, wait=0, repeat=1)
				sleep(30)
				src.onscreenTextFadeIn(src.client,"A new experience...   ","7,17","black",5,30)
				sleep(10)
				src.onscreenTextFadeIn(src.client,"Which path will you take ?   ","4:30,15:-20","black",5,30)
				sleep(20)
				src.onscreenTextFadeIn(src.client,"Darkness   ","9:20,13","black",5,30)
				sleep(10)
				src.onscreenTextFadeIn(src.client,"or...   ","10:30,12:-30","black",5,30)
				sleep(10)
				src.onscreenTextFadeIn(src.client,"Light  ","9:50,11:-50","black",5,30)
				sleep(70)
				var/image/I2 = image('shops.png', src)
				I2.pixel_x=30
				I2.loc=locate(27,47,19)
				I2.alpha=0
				src<<I2
				animate(I2, time = 60, alpha=200,  loop =1)
				sleep(60)
				animate(I2, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I2)

				var/image/I3 = image('tron1.png', src)
				I3.pixel_x=30
				I3.loc=locate(27,52,19)
				I3.alpha=0
				src<<I3
				spawn(10)
					src.onscreenTextFadeIn(src.client,"Familiar worlds...   ","7:20,5","black",5,30)
				animate(I3, time = 40, alpha=200,  loop =1)
				sleep(40)
				animate(I3, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I3)
				var/image/I4 = image('granny.png', src)
				I4.pixel_x=30
				I4.loc=locate(28,52,19)
				I4.alpha=0
				src<<I4
				spawn(10)
					src.onscreenTextFadeIn(src.client,"Familiar faces...   ","9:20,5","black",5,30)
				animate(I4, time = 40, alpha=200,  loop =1)
				sleep(40)
				animate(I4, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I4)

				var/image/I5 = image('mansion.png', src)
				I5.pixel_x=30
				I5.loc=locate(28,52,19)
				I5.alpha=0
				src<<I5
				spawn(10)
					src.onscreenTextFadeIn(src.client,"Shape your destiny...   ","6:20,18","black",5,30)
				animate(I5, time = 40, alpha=200,  loop =1)
				sleep(40)
				animate(I5, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I5)

				var/image/I6 = image('shops2.png', src)
				I6.pixel_x=30
				I6.loc=locate(27,52,19)
				I6.alpha=0
				src<<I6
				spawn(10)
					src.onscreenTextFadeIn(src.client,"Customize your character...   ","6:20,18","black",5,30)
				animate(I6, time = 40, alpha=200,  loop =1)
				sleep(40)
				animate(I6, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I6)

				var/image/I7 = image('tron2.png', src)
				I7.pixel_x=30
				I7.loc=locate(27,52,19)
				I7.alpha=0
				src<<I7
				src.onscreenTextFadeIn(src.client,"Join the journey...   ","6:20,4","black",5,30)
				animate(I7, time = 40, alpha=200,  loop =1)
				sleep(40)
				animate(I7, time = 30, alpha=0,  loop =1)
				sleep(30)
				del(I7)

				src.onscreenTextFadeIn(src.client,"Online Experience.   ","7,13","black",5,60)
				sleep(10)
				src.onscreenTextFadeIn(src.client,"Coming soon...   ","7:30,11","black",5,60)
				sleep(90)
				ApplyClose(src)
				var/image/I8 = image('sora.png', src)
				I8.pixel_x=30
				I8.loc=locate(31,49,19)
				I8.alpha=0
				src<<I8
				animate(I8, time = 30, alpha=100,  loop =1)
				sleep(30)
				src.onscreenTextFadeIn(src.client,"End of Demo  ","7:40,11","black",5,1000)



		beginCombatTut(mob/User/U)
			var/obj/beginningScreen/skip3/S= new()
			sleep(30)
			U.onscreenNpcText(U," \"Over here kid.\"  ","10,1", 50)

			sleep(50)
			U.onscreenNpcText(U," \"The name's Philoctetes, you can call me Phil. I have been instructed with teaching you a thing or two about combat.\"  ","20,1", 80)
			sleep(80)
			U.onscreenNpcText(U," \"So let's make this quick... I have some real heroes to train. First you'll need a weapon, here you go. Make sure to equip it.\"  ","10,2", 150)
			sleep(100)
			var/obj/item/clothes/fakeKeyblade/S4 = new()
			U.keyBladeInventory.Add(S4)
			U.dialogueOk(U, "<font color = white align = center> <font color = yellow>Wooden Keyblade</font> added to inventory ! ") // located in characterCreation
			sleep(100)
			U.client.screen+=S
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \" Now that you have something to defend yourself with, let's begin with the most important lesson.\"  ","15,2", 70)
			sleep(80)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"Two words kid: Save up your energy. The bar you see next to you when you attack is your energy bar...\"  ","5,1", 100)
			sleep(100)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"It's very simple: The lower the energy bar, the weaker your attacks will be. \"  ","5,2", 150)
			sleep(150)

			U.onscreenNpcText(U," \"When the energy bar is full your attacks will do bonus damage and push enemies away.\"  ","20,1", 150)
			sleep(200)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"Different Classes have different attack setups. Wisdom and Guardian class have a 3 hit combo setup. \"  ","5,2", 150)
			sleep(150)

			U.onscreenNpcText(U," \"You have to make sure you time your attacks correctly and wait for the right moment to strike.\"  ","10,1", 90)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"How fast your energy replenishes will increase as you level up and train hard.\"  ","10,1", 90)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"When you want to lock on to a specific target you press the TAB key. Go ahead and try it.\"  ","10,1", 90)
			sleep(90)
			if(S && S.clicked==1)return
			U.onscreenNpcText(U," \"Now you must make a very important decision. Remember one thing kid, Heroes aren't born, they're made. \"  ","20,1", 90)
			sleep(100)
			if(S && S.clicked==1)return
			U.FadeScreenWhite()
			winset(U,"default","macro=;")
			for(var/obj/beginningScreen/skip3/S2 in U.client.screen)
				U.client.screen-=S2
				S2.clicked=1
			U.client.screen-=src


			U.frozen=1
			U.client.perspective = EYE_PERSPECTIVE

			var/obj/eyeLocator/eyeLoc=new()
			eyeLoc.loc = locate(41,14,26)
			U.client.eye= eyeLoc
			for(var/obj/S3 in U.client.screen)
				U.client.screen-=S3
			U.ApplyClose(usr)
			new/obj/selections/selectionBackground(U, "6:-10,4")
			usr<<sound('decisions.ogg',1,0,1,20)
