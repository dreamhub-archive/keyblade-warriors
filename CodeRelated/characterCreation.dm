mob
	var
		obj
			hair
			shirt
			eyes
			shoes
			shorts

	proc
		dialogueYesNo(obj/I, Text as text)
			src<<sound('useMenu.wav',volume=20)
			new/obj/promptInterface/fogAll(src)
			new/obj/promptInterface/promptBox(src)
			new/obj/promptInterface/promptText(src, "[Text]")
			new/obj/promptInterface/yesButton(src, I)//yes button requiress the obj
			new/obj/promptInterface/noButton(src, I) // ^^

		dialogueOk(obj/I, Text as text)
			src<<sound('useMenu.wav',volume=20)
			new/obj/promptInterface/fogAll(src)
			new/obj/promptInterface/promptBox(src)
			new/obj/promptInterface/promptText(src, "[Text]")
			new/obj/promptInterface/noButton(src, I, 1)

obj
	promptInterface

		fogAll
			icon='lockOnFog.dmi'
			icon_state="1"
			layer=98
			New(mob/User/U)
				..()
				if(U)
					src.screen_loc="WEST,NORTH to EAST,SOUTH"
					U.client.screen+=src


		promptBox
			icon='promptBox.dmi'
			layer=981
			alpha=235
			New(mob/User/U)
				..()
				if(U)
					src.screen_loc="11,10"
					U.client.screen+=src
		promptText
			layer=981
			maptext_width= 300
			maptext_height = 100
			screen_loc= "11:20,12"
			New(mob/User/U, Text as text)
				..()
				if(U)
					maptext = "<b><font color =white face=bubble size = 2>[Text]</b>"
					U.client.screen += src
		yesButton
			icon='yesButton.dmi'
			icon_state= "yes"
			layer=982
			alpha=150
			screen_loc="13,10:20"
			var/clicked = 0
			var/obj/container = new
			New(mob/User/U, obj/C)
				..()
				if(U)
					src.container = C
					U.client.screen += src
			MouseEntered()
				alpha=255
				..()
			MouseExited()
				alpha= 150
				animate(src, transform= null, time = 3)
				..()
			Click()
				..()
				if(src)
					if(usr)
						if(src.clicked)return
						src.clicked = 1
						usr<<sound('select.wav',volume=20)
						if(istype(src.container,/obj/beginningScreen/newButton))
							for(var/obj/promptInterface/P in usr.client.screen)
								usr.client.screen -= P
							for(var/obj/beginningScreen/P in usr.client.screen)
								usr.client.screen -= P

							usr.startCinematic(usr)

						else if(istype(src.container,/obj/characterCreation/nextArrow))

							//	world<<"[usr.icon], [F.icon]"
							for(var/obj/promptInterface/P in usr.client.screen)
								usr.client.screen -= P
							for(var/obj/beginningScreen/P in usr.client.screen)
								usr.client.screen -= P


							usr.FadeScreen()
							for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
								usr.hair = F.hair
								usr.shirt = F.shirt
								usr.eyes = F.eyes
								usr.icon = F.icon
								usr.shoes = F.shoes
								usr.shorts = F.shorts

							for(var/obj/characterCreation/P in usr.client.screen)
								usr.client.screen -= P
							usr.dir=SOUTH
							usr.ApplyHUD(usr)
							usr.updateHealthAndMagicBar(usr)
							//usr.updateEnemyHealthBar(usr)
							usr.cycleTargets(usr)

							winset(usr,"default","macro=\"macro\";")

							usr.loc=locate(45,82,22)
							usr.overlays += usr.hair
							usr.overlays += usr.shirt
							usr.overlays += usr.eyes
							usr.overlays += usr.shoes
							usr.overlays += usr.shorts
							usr.eyes.newColor = usr.eyes.color
							usr.shirt.newColor = usr.shirt.color
							usr.hair.newColor =  usr.hair.color
							usr.shorts.newColor = usr.shorts.color
							usr.shoes.newColor = usr.shoes.color
							usr.mapAreaName(usr.client,"Jiminy","4,19", "#FFFFFF", "4")
							//usr<<sound('tutSong.ogg',volume=30)
							usr.UnFadeScreen()
							usr.frozen=0
							usr.beginTutorial(usr)

						else if(istype(src.container,/obj/beginningScreen/loadButton))
							for(var/obj/promptInterface/P in usr.client.screen)
								usr.client.screen -= P
							for(var/obj/beginningScreen/P in usr.client.screen)
								usr.client.screen -= P
							usr.FadeScreen()
							if(usr)
								usr.client.LoadMob()
								usr.UnFadeScreen()

						else if(istype(src.container,/obj/characterCreation/nextArrow2))

							//	world<<"[usr.icon], [F.icon]"
							for(var/obj/promptInterface/P in usr.client.screen)
								usr.client.screen -= P
							for(var/obj/beginningScreen/P in usr.client.screen)
								usr.client.screen -= P

							var/obj/item/clothes/acadKeyblade/A = new
							usr.keyBladeInventory += A
							if(usr.firstDecision == "sword")
								A.attackBoost = 10
								A.description += "<b><font color = red> Atk + 10</font>"
							else if (usr.firstDecision == "shield")
								A.defenseBoost = 10
								A.description += "<b><font color = red> Def + 10</font>"
							else if (usr.firstDecision == "staff")
								A.mpBoost = 5
								A.description += "<b><font color = red> Mag + 5</font>"
							usr.rank = "Keyblade Wielder"


							for(var/obj/characterCreation/fakeKey/F in usr.client.screen)
								A.color = F.color
								A.newColor = F.color

							usr.FadeScreen()
							usr.client.eye = usr
							usr.client.perspective = MOB_PERSPECTIVE
							for(var/obj/characterCreation/P in usr.client.screen)
								usr.client.screen -= P


							//usr<<sound('tutSong.ogg',volume=30)
							usr.UnFadeScreen()
							usr.dialogueOk(usr, "<font color = white align = center> <font color = green>Academy Keyblade</font> added to inventory! ")
							sleep(40)
							usr.onscreenNpcText(usr," \"Congratulations [usr] you are now officially a Keyblade Wielder... \"  ","10,1", 90)
							sleep(90)
							usr.onscreenNpcText(usr," \"You are now able to meddle in the affairs of other worlds. And so it is your duty to protect them from darkness and evil. \"  ","10,1", 90)
							sleep(90)
							usr.onscreenNpcText(usr," \"You have a strong heart... But beware, I fear a great darkness is coming upon us. \"  ","10,1", 90)
							sleep(90)
							usr.onscreenNpcText(usr," \"There is a mansion in Twilight Town, weird things have been reported there lately... \"  ","10,1", 90)
							sleep(90)
							usr.onscreenNpcText(usr," \"I want you to investigate what's been going on. Off you go young one, you have a powerful future ahead.  \"  ","10,1", 90)
							sleep(90)
							usr.frozen=0




		noButton
			icon='yesButton.dmi'
			icon_state= "no"
			layer=982
			alpha=150
			screen_loc="18:-10,10:20"
			var/obj/container = new
			New(mob/User/U, obj/C, var/ok=0)
				..()
				if(U)
					if(ok)
						src.screen_loc = "15:10,10:20"
						src.icon_state = "ok"
					src.container = C
					U.client.screen+=src
			MouseEntered()
				alpha=255
				..()
			MouseExited()
				alpha= 150
				animate(src, transform= null, time = 3, loop=1)
				..()
			Click()
				..()
				if(src)
					if(usr)
						usr<<sound('select.wav',volume=20)
						for(var/obj/promptInterface/P in usr.client.screen)
							usr.client.screen -= P




	characterCreation

		layer=97
		femSign
			mouse_over_pointer = 'mouseOverCursor.dmi'
			var/selected= 0
			icon='genderSigns.dmi'
			icon_state = "female"
			mouse_opacity = 2
			screen_loc = "12:-25,14"
			alpha= 150
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src
			MouseEntered()
				..()
				alpha=255

			MouseExited()
				..()
				if(selected == 0)
					alpha= 150
			Click()
				..()
				if(src.selected)return
				src.selected = 1
				for(var/obj/characterCreation/maleSign/S in usr.client.screen)
					S.icon_state = "male"
					S.selected = 0
					S.alpha = 150
			//	src.icon_state = "female2"
				src.alpha = 255
				usr<<sound('select.wav',volume=20)
				usr.sex= "female"
				for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
					//world<<"[F]"
					F.overlays = null
					F.icon = 'FemUsermob.dmi'

					F.shirt = new/obj/item/clothes/shirt2girl
					F.overlays+= F.shirt

					F.hair =  new/obj/item/clothes/girlHair1
					F.overlays+= F.hair
					break
		maleSign
			mouse_over_pointer = 'mouseOverCursor.dmi'
			var/selected= 1
			icon='genderSigns.dmi'
			icon_state = "male"
			mouse_opacity = 2
			screen_loc = "19:-23,14"
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src
			MouseEntered()
				..()
				alpha=255

			MouseExited()
				..()
				if(selected == 0)
					alpha= 150
			Click()
				..()
				if(src.selected)return
				src.selected = 1
				usr<<sound('select.wav',volume=20)
				for(var/obj/characterCreation/femSign/S in usr.client.screen)
					S.icon_state = "female"
					S.selected = 0
					S.alpha = 150
			//	src.icon_state = "male2"
				src.alpha = 255

				usr.sex= "male"
				for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
					//world<<"[F]"
					F.overlays = null
					F.icon = 'UserMob.dmi'
					F.hair = new/obj/item/clothes/soraHair
					F.shirt =  new/obj/item/clothes/shirt2
					F.eyes = new/obj/item/clothes/eyes
					F.eyes.color = rgb(50,50,50)
					F.overlays += F.hair
					F.overlays += F.shirt
					F.overlays += F.eyes

					break


		background
			icon='characterCreation.dmi'
			screen_loc = "10,3:-20"
			alpha=235
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

		nextArrow
			mouse_over_pointer = 'mouseOverCursor.dmi'
			icon= 'arrow.dmi'
			icon_state= "right"
			alpha = 150
			mouse_opacity = 2
			screen_loc = "19,2:4"
			layer = 98
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

			MouseEntered()
				..()
				icon_state = "rightStill"
				alpha=255

			MouseExited()
				..()
				icon_state= "right"
				alpha= 150
			Click()
				..()
				usr<<sound('useMenu.wav',volume=20)

				usr.dialogueYesNo(src, "Are you sure you would like to continue? You cannot go back once you click yes.")



		fakeUser
			icon = 'UserMob.dmi'
			screen_loc = "15:-5,15:4"
			var
				obj
					hair
					shirt
					eyes
					shoes
					shorts

			New(mob/User/U)
				..()
				if(U)
					src.icon = 'UserMob.dmi'
					src.hair = new/obj/item/clothes/soraHair
					src.shirt =  new/obj/item/clothes/shirt2
					src.eyes = new/obj/item/clothes/eyes
					src.shorts = new/obj/item/clothes/shorts1
					src.shoes = new/obj/item/clothes/shoes1

					src.eyes.color = rgb(50,50,50)
					src.overlays += src.hair
					src.overlays += src.shirt
					src.overlays += src.eyes
					src.overlays += src.shorts
					src.overlays += src.shoes
					U.client.screen += src


		background2
			icon='keybladeCreation.dmi'
			screen_loc = "10,11:-20"
			alpha=235
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

		fakeKey
			icon = 'KFCoriginal.dmi'
			screen_loc = "15:-15,14:10"
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src
					dir = EAST
		objectKeyCreator
			New(mob/User/U)
				..()
				if(U)
					new/obj/characterCreation/background2(U)
					new/obj/characterCreation/fakeKey(U)
					new/obj/characterCreation/nextArrow2(U)
				//skin
					new/obj/characterCreation/keyChooser/keyColor(U, "yellow", "12:10,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "red", "12:40,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "purple", "12:70,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "blue", "12:100,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "green", "12:130,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "black", "12:160,11:5")
					new/obj/characterCreation/keyChooser/keyColor(U, "pink", "12:190,11:5")

		nextArrow2
			mouse_over_pointer = 'mouseOverCursor.dmi'
			icon= 'arrow.dmi'
			icon_state= "right"
			alpha = 150
			mouse_opacity = 2
			screen_loc = "19:-20,14:4"
			layer = 98
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

			MouseEntered()
				..()
				icon_state = "rightStill"
				alpha=255

			MouseExited()
				..()
				icon_state= "right"
				alpha= 150
			Click()
				..()
				usr<<sound('useMenu.wav',volume=20)
				usr.dialogueYesNo(src, "Are you sure you would like to continue? You cannot go back once you click yes.")


		objectCreator
			New(mob/User/U)
				..()
				if(U)

				//skin
					new/obj/characterCreation/skinChooser/skinColor(U, "white", "15:-7,14:5")
					new/obj/characterCreation/skinChooser/skinColor(U, "tan", "16:-7,14:5")
					new/obj/characterCreation/skinChooser/skinColor(U, "black", "15:-7,13:5")
					new/obj/characterCreation/skinChooser/skinColor(U, "asian", "16:-7,13:5")
				//hair
					new/obj/characterCreation/maleSign(U)
					new/obj/characterCreation/femSign(U)
					new/obj/characterCreation/hairChooser/hairColor(U, "yellow", "12:10,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "red", "12:40,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "purple", "12:70,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "blue", "12:100,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "brown", "12:130,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "black", "12:160,11:5")
					new/obj/characterCreation/hairChooser/hairColor(U, "pink", "12:190,11:5")
				// eyes
					new/obj/characterCreation/eyeChooser/eyeColor(U, "green", "12:10,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "red", "12:40,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "purple", "12:70,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "blue", "12:100,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "brown", "12:130,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "black", "12:160,9:5")
					new/obj/characterCreation/eyeChooser/eyeColor(U, "pink", "12:190,9:5")
				//shirt
					new/obj/characterCreation/shirtChooser/shirtColor(U, "green", "12:10,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "red", "12:40,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "purple", "12:70,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "blue", "12:100,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "yellow", "12:130,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "black", "12:160,7:5")
					new/obj/characterCreation/shirtChooser/shirtColor(U, "pink", "12:190,7:5")
				//shorts
					new/obj/characterCreation/shortsChooser/shortsColor(U, "green", "12:10,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "red", "12:40,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "purple", "12:70,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "blue", "12:100,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "yellow", "12:130,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "black", "12:160,5:11")
					new/obj/characterCreation/shortsChooser/shortsColor(U, "pink", "12:190,5:11")

				//shoes
					new/obj/characterCreation/shoeChooser/shoeColor(U, "green", "12:10,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "red", "12:40,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "purple", "12:70,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "blue", "12:100,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "yellow", "12:130,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "black", "12:160,4:-9")
					new/obj/characterCreation/shoeChooser/shoeColor(U, "pink", "12:190,4:-9")


		skinChooser
			layer=971
			alpha = 100
			var/selected = 0
			var/skinColor
			skinColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "white")
							src.color = rgb(254,204,180)
							skinColor = "[color]"
						else if(color == "tan")
							src.color = rgb(254,186,151)
							skinColor = "[color]"
						else if(color == "black")
							src.color = rgb(198,131,111)
							skinColor = "[color]"
						else if(color == "asian")
							src.color = rgb(255,224,179)
							skinColor = "[color]"


						U.client.screen += src
				Click()
					..()


					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/skinChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						if(usr.sex == "male")
							if(src.skinColor == "white")
								F.icon = 'UserMob.dmi'
							else if(src.skinColor == "tan")
								F.icon = 'T_Usermob.dmi'
							else if(src.skinColor == "black")
								F.icon = 'B_Usermob.dmi'
							else if(src.skinColor == "asian")
								F.icon = 'A_UserMob.dmi'

						else
							if(src.skinColor == "white")
								F.icon = 'FemUsermob.dmi'
							else if(src.skinColor == "tan")
								F.icon = 'T_FemUserMob.dmi'
							else if(src.skinColor == "black")
								F.icon = 'B_FemUsermob.dmi'
							else if(src.skinColor == "asian")
								F.icon = 'A_FemUsermob.dmi'

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null

		hairChooser
			layer=971
			alpha = 100
			var/selected = 0
			hairColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "yellow")
							src.color = rgb(255,255,51)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(102,0,204)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "brown")
							src.color = rgb(51,25,0)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)
						U.client.screen += src

				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/hairChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						F.overlays -= F.hair
						F.hair.color = src.color
						F.overlays += F.hair
					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						alpha= 100
						src.icon_state = null
		eyeChooser
			layer=971
			alpha = 100
			var/selected = 0
			eyeColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "green")
							src.color = rgb(0,204,102)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(152,51,255)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "brown")
							src.color = rgb(51,25,0)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)

						U.client.screen += src
				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/eyeChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						F.overlays -= F.eyes
						F.eyes.color = src.color
						F.overlays += F.eyes

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null

		shirtChooser
			layer=971
			alpha = 100
			var/selected = 0
			shirtColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "green")
							src.color = rgb(0,204,102)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(152,51,255)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "yellow")
							src.color = rgb(255,255,51)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)

						U.client.screen += src
				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/shirtChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						F.overlays -= F.shirt
						F.shirt.color = src.color
						F.overlays += F.shirt

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null

		shortsChooser
			layer=971
			alpha = 100
			var/selected = 0

			shortsColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "green")
							src.color = rgb(0,204,102)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(152,51,255)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "yellow")
							src.color = rgb(255,255,51)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)

						U.client.screen += src
				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/shortsChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						F.overlays -= F.shorts
						F.shorts.color = src.color
						F.overlays += F.shorts

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null

		shoeChooser
			layer=971
			alpha = 100
			var/selected = 0
			shoeColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "green")
							src.color = rgb(0,204,102)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(152,51,255)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "yellow")
							src.color = rgb(255,255,51)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)

						U.client.screen += src
				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/shoeChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeUser/F in usr.client.screen)
						//world<<"[F]"
						F.overlays -= F.shoes
						F.shoes.color = src.color
						F.overlays += F.shoes

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null

		keyChooser
			layer=971
			alpha = 100
			var/selected = 0
			keyColor
				icon= 'hairColor.dmi'
				New(mob/User/U, var/color, location)
					..()
					if(U)
						src.screen_loc = location

						if(color == "green")
							src.color = rgb(0,204,102)
						else if(color == "red")
							src.color = rgb(255,5,5)

						else if(color == "purple")
							src.color = rgb(152,51,255)
						else if(color == "blue")
							src.color = rgb(0,102,204)
						else if(color == "yellow")
							src.color = rgb(255,255,51)
						else if(color == "black")
							src.color = rgb(20,20,20)
						else if(color == "pink")
							src.color = rgb(255,51,255)

						U.client.screen += src
				Click()
					..()
					usr<<sound('select.wav',volume=20)
					for(var/obj/characterCreation/keyChooser/F in usr.client.screen)
						F.alpha= 150
						F.selected = 0
						F.icon_state = null

					for(var/obj/characterCreation/fakeKey/F in usr.client.screen)
						//world<<"[F]"
						F.color = src.color

					src.selected = 1
					src.alpha = 255
					src.icon_state = "2"



				MouseEntered()
					..()
					src.alpha=255

				MouseExited()
					..()
					if(src.selected == 0 )
						src.alpha= 100
						src.icon_state = null




mob
	proc
		twilightTownBegin()
			var/image/I = image('twilightTownTitle.png',src)
			src<<sound('twilightTown.ogg',1,0,1,30)
			I.pixel_x = 10
			I.loc=locate(53,90,1)
			I.alpha= 200
			src<<I
			src.frozen=1
			client.perspective = EYE_PERSPECTIVE
			var/obj/eyeLocator/eyeLoc=new()
			eyeLoc.loc = locate(61,92,1)
			src.newFadeInProc(src)
			client.eye= eyeLoc
			src.newFadeInProc(src)
			I.loc=locate(53,77,1)
			eyeLoc.loc = locate(61,75,1)
			src.loc=locate(61,55,1)
			animate(I, alpha =0  ,time = 60, loop =1)
			spawn(60)
				if(src.client)
					if(src)
						src.dir = SOUTH
						src.respawnX = src.x
						src.respawnY = src.y
						src.respawnZ = src.z
						src.newFadeInWhiteProc(src)
						client.eye = src
						client.perspective = MOB_PERSPECTIVE
						src.frozen=0
						winset(src,"default","macro=\"macro\";")
						src.allowSave = 1
						if(src.firstDecision == "sword")
							src.attack += 4
						else if(src.firstDecision == "shield")
							src.maxHP+=5
							src.defense += 4
							src.attackSpeed=25.0
						else if(src.firstDecision == "staff")
							src.maxHP-=3
							src.maxMana += 4
							src.attackSpeed=25.0
						src.client.SaveMob()
						src.saveCycle()
						src.ApplyHUD(src)
						sleep(40)
						src.onscreenNpcText(src," Jiminy:\"Hey [src], it's me again! Welcome to Twilight Town where our Academy is located.\"  ","20,1", 80)
						sleep(80)
						src.onscreenNpcText(src," Jiminy:\"I'm waiting for you at The Academy, but before you head here there is someone you should talk to first.\"  ","10,1", 100)
						sleep(100)
						src.onscreenNpcText(src," Jiminy:\"Last I heard the Candy Lady in town was looking for help. You should start there..\"  ","10,1", 100)