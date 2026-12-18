mob
	var/list/itemInventory=new()
	var/list/keyBladeInventory=new()// iventory for keyblades.
	var/list/clothesInventory=new()
	var/list/magicInventory=new()
	var/list/abilitiesInventory=new()
	var/list/ringsInventory=new()

//	var/list/activeItem=new()// list for items that are ready to use in the command.
	var
		tmp
			inventoryOpen=0
			scrolling=0
			lastObj// this is the number of the position in the inventory list, of the last object that was added to the inventory(used for up and down arrows)
		// if the user clicked the down or up arrow, this is a check to make sure no runtimes happen
			currentInventory="all" // this is to check what inventory the user is currently in, ex: all, item, clothes, keyBlade, skills, rings, its a string var
obj

	clothesIcon // this is a long story, basically used to delete the clothes wheny ou sell em
	item


		MouseDrag()
			if(src in usr.client.screen)
				var/icon/I = new(src.icon, src.icon_state)
				mouse_drag_pointer = I
			..()
		MouseDrop(over_object)
			if(istype(over_object, /obj/item/))return
			..()

		MouseEntered()

			new/obj/item/inventoryHUDs/objDescription(usr.client, src.description, "14,4:-10" )

			..()
		MouseExited ()
			for(var/obj/item/inventoryHUDs/objDescription/D in usr.client.screen)
				usr.client.screen-=D
				del(D)

			..()

		inventoryHUDs
			buttons
				layer=73
				mouse_opacity=2
				MouseEntered()
					..()

					var/matrix/M = matrix()
					//M.Turn(rand(360))
					M.Scale(1,1.06)
					src.alpha = 255
					animate(src, alpha = 255, transform = M, time = 3)


				MouseExited()
					..()
					animate(src, alpha = 187, transform = null, time = 3)


				Click()

					..()
					usr<<sound('buttonsMenu.wav',volume=20)

				allButton

					icon='inventoryButtons.dmi'
					alpha= 0
					icon_state="all"
					screen_loc= "9:5,10"

					New(mob/User/U)
						..()
						if(U)
							alpha = 187
							U.client.screen += src
					Click()// updates all inventory then calls the inventoryDown() proc which works the same as displaying the new inventory

						..()
						usr.lastObj = 0
						usr.currentInventory="all"
						usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
						usr.keyBladeInventory= usr.updateInventory(usr, usr.keyBladeInventory)
						usr.ringsInventory= usr.updateInventory(usr, usr.ringsInventory)
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)

						var/tmp/list/allItems = new()
						allItems.Add(usr.itemInventory)
						allItems.Add(usr.keyBladeInventory)
						allItems.Add(usr.ringsInventory)
						allItems.Add(usr.clothesInventory)
						usr.inventoryDown(usr, allItems )

						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="All"

						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)

				potionsButton

					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="potions"
					screen_loc= "10:-4,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)
							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="potions"
						usr.inventoryDown(usr, usr.itemInventory)
						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="Potions2"

						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)

						del(src)

				clothesButton

					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="clothes"
					screen_loc= "11:-17,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)
							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="clothes"
						usr.inventoryDown(usr, usr.clothesInventory)
						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="Clothes2"

						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)



						del(src)

				magicsButton
					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="magic"
					screen_loc= "11,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="magic"
						usr.inventoryDown(usr, usr.magicInventory)

						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="MagicMvs2"
						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)

						del(src)

				abilitiesButton
					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="abilities"
					screen_loc= "11:19,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="abilities"
						usr.inventoryDown(usr, usr.abilitiesInventory)

						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="Atks2"
						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)
						del(src)

				keybladesButton
					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="keys"
					screen_loc= "12:5,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="keyblade"
						usr.inventoryDown(usr, usr.keyBladeInventory)

						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="Keyblade2"
						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/ringsButton(usr,1)
						del(src)

				ringsButton
					icon='inventoryButtons.dmi'
					alpha= 187
					icon_state="rings"
					screen_loc= "13:-10,10:2"
					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()

						..()
						usr.lastObj = 0
						src.alpha=0
						usr.currentInventory="rings"
						usr.inventoryDown(usr, usr.ringsInventory)

						for(var/obj/item/inventoryHUDs/inventoryHUD/I in usr.client.screen)
							I.icon_state="Ring2"
						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/allButton(usr)
						new/obj/item/inventoryHUDs/buttons/potionsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/clothesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/magicsButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(usr,1)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(usr,1)
						del(src)

			inventoryHUD
				layer=72
				icon='status.dmi'
				alpha= 0
				icon_state="All"
				screen_loc= "9,5"
				New(mob/User/U)
					..()
					if(U)
						U.client.screen += src
						pixel_y = -100
						animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)



			objNameDisplay
				layer=72
				maptext_width=94
				var/obj/itemNeeded// the item wer passing in, so we can use it in built in procs(not sure if there is a way around this)
				New(obj/I, mob/User/U, var/screenX, var/screenY, var/check1=0, var/check2=0)
					..()
					if(U)
						if(istype(I, /obj/item ))//if it is a normal item, display it with the amount and check if its a sloted item
							maptext="<b><font size =1>[I.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[I.totalAmount]</b></font>"
							for(var/i=1; i<=U.itemSlots.len; i++)
								if(I == U.itemSlots[i])
									maptext="<b><font color=yellow size =1>[I.name]\[[i]\]<font face=\"Verdana\" size=1 color= yellow > -[I.totalAmount]</b></font>"



						if(istype(I, /obj/item/clothes ))
							maptext="<b><font size =1>[I.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[I.totalAmount]</b></font>"
							for(var/i = 1; i <= U.clothesEquipped.len; i++)
								if(I == U.clothesEquipped[i])
									maptext="<b><font color=yellow size =1>[I.name]<font face=\"Verdana\" size=1 color= yellow > -[I.totalAmount]</b></font></font></b>"


						else if(istype(I,/obj/magic ))// if the item is magic lets not show the amount and check if it is slotted
							maptext="<b><font size =1>[I.name]</b></font>"
							for(var/i = 1; i <= U.magicSlots.len; i++)
								if(I == U.magicSlots[i])
									maptext="<b><font color=yellow size =1>[I.name]\[[i]\]</font></b>"

						else if(istype(I, /obj/abilities ))
							maptext="<b><font size =1>[I.name]</b></font>"
							for(var/i = 1; i <= U.activeAbilities.len; i++)
								if(I == U.activeAbilities[i])
									maptext="<b><font color=yellow size =1>[I.name]</b></font>"
							for(var/i = 1; i <= U.activeRingsList.len; i++)
								if(I == U.activeRingsList[i])
									maptext="<b><font color=yellow size =1>[I.name]</b></font>"

						itemNeeded=I
						screenX+=1
						screen_loc = "[screenX]:-31, [screenY]:-6"
						description= I.description
						U.client.screen += src

						if(check1 == 0)
							if( check2 == 1 )
								pixel_y = -70
								animate(src, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
								return
							pixel_y = -100
							animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)
						else
							pixel_y = 70
							animate(src, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)

				MouseEntered()
					..()
					//usr<<sound('overItem.wav',volume=20)
					if(istype(src.itemNeeded,/obj/item ))
						src.maptext="<b><font color=#FBFF77 size =1>[src.itemNeeded.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[src.itemNeeded.totalAmount]</b></font>"
						for(var/i = 1; i <= usr.itemSlots.len; i++)
							if(src.itemNeeded == usr.itemSlots[i])
								src.maptext="<b><font color=#FBFF77 size =1>[src.itemNeeded.name]\[[i]\]<font face=\"Verdana\" size=1 color=#FBFF77 > -[src.itemNeeded.totalAmount]</b></font>"

					else if(istype(src.itemNeeded,/obj/magic ))
						src.maptext="<b><font color=#FBFF77 size =1>[src.itemNeeded.name]</font></b>"
						for(var/i = 1; i <= usr.magicSlots.len; i++)
							if(src.itemNeeded == usr.magicSlots[i])
								src.maptext="<b><font color=#FBFF77 size =1>[src.itemNeeded.name]\[[i]\]</font></b>"


					else if(istype(src.itemNeeded,/obj/abilities ))
						src.maptext="<b><font color=#FBFF77 size =1>[src.itemNeeded.name]</font></b>"
						if(istype(src.itemNeeded, /obj/abilities/rings ))
							new/obj/item/inventoryHUDs/objDescription(usr.client, "[src.description]", "14,4:-10" )
						else
							new/obj/item/inventoryHUDs/objDescription(usr.client, "[src.description]/ [usr.currentAp]", "14,4:-10" )






				MouseExited()
					..()
					if(istype(src.itemNeeded, /obj/item/ ))
						src.maptext="<b><font  size =1>[src.itemNeeded.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[src.itemNeeded.totalAmount]</b></font>"
						for(var/i = 1; i <= usr.itemSlots.len; i++)
							if(src.itemNeeded == usr.itemSlots[i]  )
								src.maptext="<b><font color=yellow size =1>[src.itemNeeded.name]\[[i]\]<font face=\"Verdana\" size=1 color= yellow > -[src.itemNeeded.totalAmount]</b></font>"

						for(var/i = 1; i <= usr.clothesEquipped.len; i++)

							if(src.itemNeeded == usr.clothesEquipped[i])
								src.maptext="<b><font color=yellow size =1>[src.itemNeeded.name]<font face=\"Verdana\" size=1 color= yellow > -[src.itemNeeded.totalAmount]</b></font>"

					else if(istype(src.itemNeeded,/obj/magic ))
						src.maptext="<b><font  size =1>[src.itemNeeded.name]</font></b>"
						for(var/i = 1; i <= usr.magicSlots.len; i++)
							if(src.itemNeeded == usr.magicSlots[i])
								src.maptext="<b><font color=yellow size =1>[src.itemNeeded.name]\[[i]\]</font></b>"

					else if(istype(src.itemNeeded,/obj/abilities ))
						src.maptext="<b><font size =1>[src.itemNeeded.name]</font></b>"
						for(var/i = 1; i <= usr.activeAbilities.len; i++)
							if(src.itemNeeded == usr.activeAbilities[i])
								src.maptext="<b><font color=yellow size =1>[src.itemNeeded.name]</font></b>"

						for(var/i = 1; i <= usr.activeRingsList.len; i++)
							if(src.itemNeeded == usr.activeRingsList[i])
								maptext="<b><font color=yellow size =1>[src.itemNeeded.name]</b></font>"




				Click()
					usr<<sound('useMenu.wav', volume=20)
					if(usr.inShop)
						if(usr.shop == 1)
							new/obj/item/itemCommands/buyButton(src.itemNeeded, usr)
							new/obj/item/itemCommands/cancelButton(usr)
						else if(usr.shop == 2)
							new/obj/item/itemCommands/sellButton(src.itemNeeded, usr)
							new/obj/item/itemCommands/cancelButton(usr)

					else if(istype(src.itemNeeded, /obj/item/potions ))
						new/obj/item/itemCommands/useButtonPotions(src.itemNeeded, usr)
						new/obj/item/itemCommands/slotButtonPotions(src.itemNeeded, usr)
						new/obj/item/itemCommands/cancelButton(usr)


					else if(istype(src.itemNeeded,/obj/magic ))
						new/obj/magic/magicCommands/useButtonMagic(src.itemNeeded, usr)
						new/obj/magic/magicCommands/slotButtonMagic(src.itemNeeded, usr)
						new/obj/item/itemCommands/cancelButton(usr)

					else if(istype(src.itemNeeded,/obj/item/clothes ))
						new/obj/item/itemCommands/equipButton(src.itemNeeded, usr)
						new/obj/item/itemCommands/unEquipButton(src.itemNeeded, usr)
						new/obj/item/itemCommands/cancelButton(usr)


					else if(istype(src.itemNeeded, /obj/abilities ))
						new/obj/abilities/abilityCommands/equipButton(src.itemNeeded, usr)
						new/obj/abilities/abilityCommands/unEquipButton(src.itemNeeded, usr)
						new/obj/item/itemCommands/cancelButton(usr)
					..()


			objDescription
				layer=9
				maptext_width=170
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


			downArrow // the arrow that handles moving the inventory down
				layer=73
				icon= 'inventoryScroll.dmi'
				icon_state="down1"
				New(mob/User/U, var/check=0 )
					..()
					if(U)
						src.screen_loc = "13:-8, 5:4"
						U.client.screen += src
						pixel_y = -100
						if(check==0)
							animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)

				Click()
					..()
					usr<<sound('bbs scroll.wav',volume=20)
					if(usr.inShop)
						//world<<"yes"
						if(usr.shop  == 1)
							usr.inventoryDown(usr, usr.currentShopNpc.shopItems )
						else if(usr.shop == 2)
							usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
							usr.keyBladeInventory= usr.updateInventory(usr, usr.keyBladeInventory)
							usr.ringsInventory= usr.updateInventory(usr, usr.ringsInventory)
							usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)
							usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)

							var/tmp/list/allItems = new()
							allItems.Add(usr.itemInventory)
							allItems.Add(usr.keyBladeInventory)
							allItems.Add(usr.ringsInventory)
							allItems.Add(usr.clothesInventory)
							for(var/obj/item/I in allItems)
								if(I.sell == 0)
									allItems-= I
							usr.inventoryDown(usr, allItems)

					else if(usr.currentInventory == "all")

						usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
						usr.keyBladeInventory= usr.updateInventory(usr, usr.keyBladeInventory)
						usr.ringsInventory= usr.updateInventory(usr, usr.ringsInventory)
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)

						var/list/allItems = new()
						allItems.Add(usr.itemInventory)
						allItems.Add(usr.keyBladeInventory)
						allItems.Add(usr.ringsInventory)
						allItems.Add(usr.clothesInventory)
						usr.inventoryDown(usr, allItems )

					else if(usr.currentInventory == "potions")
						usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
						usr.inventoryDown(usr, usr.itemInventory )

					else if(usr.currentInventory == "clothes")
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)
						usr.inventoryDown(usr, usr.clothesInventory )

					else if(usr.currentInventory == "magic")
						usr.magicInventory= usr.updateInventory(usr, usr.magicInventory)
						usr.inventoryDown(usr, usr.magicInventory )
					else if(usr.currentInventory == "abilities")
						usr.magicInventory= usr.updateInventory(usr, usr.abilitiesInventory)
						usr.inventoryDown(usr, usr.abilitiesInventory )
					else if(usr.currentInventory == "rings")
						usr.magicInventory= usr.updateInventory(usr, usr.ringsInventory)
						usr.inventoryDown(usr, usr.ringsInventory )

				MouseEntered()
					icon_state="down2"
					..()

				MouseExited()
					icon_state="down1"
					..()


			upArrow// arrow that handles inventory moving up
				layer=73
				icon= 'inventoryScroll.dmi'
				icon_state="up1"
				New(mob/User/U )
					..()
					if(U)
						src.screen_loc = "13:-8, 9"
						U.client.screen += src
						pixel_y = -100
						//animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)

				Click()
					..()
					usr<<sound('bbs scroll.wav',volume=20)

					if(usr.inShop)


						if(usr.shop  == 1)
							usr.inventoryUp(usr, usr.currentShopNpc.shopItems )
						else if(usr.shop == 2)
							usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
							usr.keyBladeInventory= usr.updateInventory(usr, usr.keyBladeInventory)
							usr.ringsInventory= usr.updateInventory(usr, usr.ringsInventory)
							usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)
							usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)

							var/tmp/list/allItems = new()
							allItems.Add(usr.itemInventory)
							allItems.Add(usr.keyBladeInventory)
							allItems.Add(usr.ringsInventory)
							allItems.Add(usr.clothesInventory)
							for(var/obj/item/I in allItems)
								if(I.sell == 0)
									allItems-= I
							usr.inventoryUp(usr, allItems)


					else if(usr.currentInventory == "all")
						var/list/allItems = new()

						usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
						usr.keyBladeInventory= usr.updateInventory(usr, usr.keyBladeInventory)
						usr.ringsInventory= usr.updateInventory(usr, usr.ringsInventory)
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)

						allItems.Add(usr.itemInventory)
						allItems.Add(usr.keyBladeInventory)
						allItems.Add(usr.ringsInventory)
						allItems.Add(usr.clothesInventory)

						usr.inventoryUp(usr, allItems )

					else if(usr.currentInventory == "potions")
						usr.itemInventory= usr.updateInventory(usr, usr.itemInventory)
						usr.inventoryUp(usr, usr.itemInventory )

					else if(usr.currentInventory == "clothes")
						usr.clothesInventory= usr.updateInventory(usr, usr.clothesInventory)
						usr.inventoryUp(usr, usr.clothesInventory )

					else if(usr.currentInventory == "magic")
						usr.magicInventory= usr.updateInventory(usr, usr.magicInventory)
						usr.inventoryUp(usr, usr.magicInventory )

					else if(usr.currentInventory == "abilities")
						usr.magicInventory= usr.updateInventory(usr, usr.abilitiesInventory)
						usr.inventoryUp(usr, usr.abilitiesInventory )
					else if(usr.currentInventory == "rings")
						usr.magicInventory= usr.updateInventory(usr, usr.ringsInventory)
						usr.inventoryUp(usr, usr.ringsInventory)

				MouseEntered()
					icon_state="up2"
					..()

				MouseExited()
					icon_state="up1"
					..()



mob

	User
		verb
			itemOpenVerb() // when the user presses I
				src.currentInventory = "all"
				itemOpen(src)

		proc
			itemOpen(mob/User/U)
				if(U.client)
					if(U.inShop) return
					U<<sound('BBs menu.wav',volume=20)
					if(U.inventoryOpen == 0) // we check to see if the inventory is even open, just in case

						U.onscreenText(U.client,"Mouse Required !","10:-7,4:10", "yellow", "1", 50)
						U.inventoryOpen=1
						var/screenY=9
						var/screenX=10
						var/count=0
						var/list/allItems = new()


						U.itemInventory= U.updateInventory(U, U.itemInventory) // wer reordering all the items in each inventory just to keep it all tidy
						U.keyBladeInventory= U.updateInventory(U., U.keyBladeInventory)
						U.ringsInventory= U.updateInventory(U., U.ringsInventory)
						U.clothesInventory= U.updateInventory(U., U.clothesInventory)
						U.abilitiesInventory= U.updateInventory(U., U.abilitiesInventory)
						U.magicInventory= U.updateInventory(U., U.magicInventory)

						allItems.Add(U.itemInventory)// we add the 4 main items list to the "all" list
						allItems.Add(U.keyBladeInventory)
						allItems.Add(U.ringsInventory)
						allItems.Add(U.clothesInventory)


						for(var/obj/item/I in U.client.screen) // deletes the inventory if its open
							U.client.screen -= I
						for(var/obj/Letters/L in U.client.screen) // deletes the USE MOuse text
							U.client.screen -= L

						new/obj/item/inventoryHUDs/inventoryHUD(U)

						new/obj/item/inventoryHUDs/buttons/potionsButton(U) // we add the inventory buttons one by one
						new/obj/item/inventoryHUDs/buttons/clothesButton(U)
						new/obj/item/inventoryHUDs/buttons/magicsButton(U)
						new/obj/item/inventoryHUDs/buttons/abilitiesButton(U)
						new/obj/item/inventoryHUDs/buttons/keybladesButton(U)
						new/obj/item/inventoryHUDs/buttons/ringsButton(U)

						if(length(allItems)> 4)new/obj/item/inventoryHUDs/downArrow(U) // if the inventory has more than 4 items we add the down arrow to the hud


						for(var/obj/I in allItems) // creates and places the inventory
							if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
								var/obj/item/O= new()
								O.icon='objDisplay.dmi'
								O.icon_state= "[I.name2]"
								//if(istype(I,/obj/item/clothes/shirt ))O.icon_state= "Simple Shirt"
								//if(istype(I,/obj/item/clothes/trousers ))O.icon_state= "Trousers"
							//	if(istype(I,/obj/item/clothes/shoulderPadL ))O.icon_state= "LShoulderPad"
								O.layer=74
								//world<<"[I.name]"
								O.screen_loc="[screenX]:-20,[screenY]:-5 "
								U.client.screen += O
								O.pixel_y = -70
								animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
							else
								I.screen_loc="[screenX]:-18,[screenY]:-3 "
								U.client.screen += I
								I.pixel_y = -100
								animate(I, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)
							new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY) //  this will display the names of the objs accordingly
							screenY-- // next one is gonna be lower
							count++
							if(count==4)break
						U.lastObj = 4

					else

						U.inventoryOpen=0
						U.lastObj = 0
						U.scrolling = 0
						for(var/obj/item/I in U.client.screen)
							U.client.screen -= I
						for(var/obj/Letters/L in U.client.screen)
							U.client.screen -= L

						for(var/obj/magic/magicCommands/mg in U.client.screen)
							U.client.screen -= mg
						for(var/obj/abilities/IC in usr.client.screen)
							usr.client.screen-=IC
						for(var/obj/magic/I in U.client.screen) // deletes the inventory if its open
							U.client.screen -= I

mob
	proc
		updateInventory(mob/User/U, var/list/L)
			for(var/obj/O in L)
				if(istype(O,/obj/abilities/rings))
					return L


			for(var/i= 1; i <= length(L); i++) // re updates the inventory
				for(var/j= 1; j <= length(L); j++)
					if(i == j)continue
					var/obj/I = L[i]
					var/obj/J = L[j]
					if(I && J)
						if(I.name == J.name)
							L.Remove(J)
							I.totalAmount++
							j--

			return L



		inventoryDown(mob/User/U, var/list/allItems, screenXN=10, screenYN=9)
			if(U.client)
				if( U.scrolling == 0 )// just in case
					U.scrolling=1
					var/screenY=screenYN
					var/screenX=screenXN
					var/count=0
					var/number= U.lastObj+1
					new/obj/item/inventoryHUDs/downArrow(U, 1)
					for(var/obj/item/I in U.client.screen) // deletes the inventory if its open
						if(istype(I,/obj/item/inventoryHUDs/inventoryHUD)) continue
						if(istype(I,/obj/item/inventoryHUDs/buttons)) continue
						U.client.screen -= I
					for(var/obj/magic/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I
					for(var/obj/abilities/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I

					new/obj/item/inventoryHUDs/downArrow(U, 1)
					new/obj/item/inventoryHUDs/upArrow(U)

					if((number+4) > length(allItems))
						for(var/obj/item/inventoryHUDs/downArrow/D in U.client.screen)
							U.client.screen -= D

					if((number-4) < 1 )
						for(var/obj/item/inventoryHUDs/upArrow/D in U.client.screen)
							U.client.screen -= D


					for(var/i = U.lastObj+1; i <= length(allItems); i++)


						var/obj/I = allItems[i]
						if(I)
							if(istype(I,/obj ))

								if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
									var/obj/item/O= new()
									O.icon='objDisplay.dmi'
									O.icon_state= "[I.name2]"
									//if(istype(I,/obj/item/clothes/shirt ))O.icon_state= "Simple Shirt"
									//if(istype(I,/obj/item/clothes/trousers ))O.icon_state= "Trousers"
								//	if(istype(I,/obj/item/clothes/shoulderPadL ))O.icon_state= "LShoulderPad"
									O.layer=74
									//world<<"[I.name]"
									O.screen_loc="[screenX]:-20,[screenY]:-5 "
									U.client.screen += O
									O.pixel_y = -70
									animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
								else
									I.screen_loc="[screenX]:-18,[screenY]:-4 "
									U.client.screen += I
									I.pixel_y = -70
									animate(I, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)


								new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY,0,1) //  this will display the names of the objs accordingly
								screenY-- // next one is gonna be lower
								count++
								if(count==4)
									U.scrolling=0
									U.lastObj = i
									//world<<"[U.lastObj ]"
									return
								U.lastObj = i
								//world<<"[U.lastObj ]"
					U.scrolling = 0




		inventoryUp(mob/User/U, var/list/allItems)
			if(U.client)
				if(U.scrolling == 0)// just in case
					U.scrolling=1
					var/screenY=9
					var/screenX=10
					var/count=0
					var/count2=0
					var/number=0

					for(var/obj/item/I in U.client.screen) // deletes the inventory if its open
						if(istype(I,/obj/item/inventoryHUDs/inventoryHUD)) continue
						if(istype(I,/obj/item/inventoryHUDs/buttons)) continue
						U.client.screen -= I
					for(var/obj/magic/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I
					for(var/obj/abilities/IC in usr.client.screen)
						usr.client.screen-=IC
					new/obj/item/inventoryHUDs/upArrow(U, 1)


					if((U.lastObj % 4) != 0)

						number= U.lastObj - (U.lastObj % 4)
					//	world<<"[U.lastObj]"
						if(number==4)
							for(var/obj/I in allItems) // creates and places the inventory

								if(istype(I,/obj ))
									if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
										var/obj/item/O= new()
										O.icon='objDisplay.dmi'
										O.icon_state= "[I.name2]"

										O.layer=74
										//world<<"[I.name]"
										O.screen_loc="[screenX]:-20,[screenY]:-5 "
										U.client.screen += O
										O.pixel_y = 50
										animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
									else
										I.screen_loc="[screenX]:-18,[screenY]:-4 "
										U.client.screen += I
										I.pixel_y = 50
										animate(I, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)

								new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY, 1) //  this will display the names of the objs accordingly
								screenY-- // next one is gonna be lower
								count++
								if(count==4)break
							U.lastObj = 4

							for(var/obj/item/inventoryHUDs/upArrow/D in U.client.screen)
								U.client.screen -= D
							U.scrolling = 0
							new/obj/item/inventoryHUDs/downArrow(U, 1)
							return



						for(var/i = number-3; i <= length(allItems); i++)
							//world<<"i: [i]"
							var/obj/I = allItems[i]
							if(I)
								//world<<"here[U.lastObj ]"
								if(istype(I,/obj ))
									if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
										var/obj/item/O= new()
										O.icon='objDisplay.dmi'
										O.icon_state= "[I.name2]"
										O.layer=74
										//world<<"[I.name]"
										O.screen_loc="[screenX]:-20,[screenY]:-5 "
										U.client.screen += O
										O.pixel_y = 50
										animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
									else
										I.screen_loc="[screenX]:-18,[screenY]:-4 "
										U.client.screen += I
										I.pixel_y = 50
										animate(I, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
								new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY, 1) //  this will display the names of the objs accordingly
								screenY-- // next one is gonna be lower

								count2++
								if(count2 == 4)
								//	world<<"[i]"

									U.scrolling=0
									U.lastObj = number-3
									//world<<"lastobj: [U.lastObj]"
									if(U.lastObj <= length(allItems))
										new/obj/item/inventoryHUDs/downArrow(U, 1)
									if(U.lastObj == 4)
										for(var/obj/item/inventoryHUDs/upArrow/A in U.client.screen)
											U.client.screen-= A
									return
							else
								continue

					else
						number = U.lastObj

						if(number==4)

							for(var/obj/I in allItems) // creates and places the inventory
								if(istype(I,/obj ))
									if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
										var/obj/item/O= new()
										O.icon='objDisplay.dmi'
										O.icon_state= "[I.name2]"
										O.layer=74
										//world<<"[I.name]"
										O.screen_loc="[screenX]:-20,[screenY]:-5 "
										U.client.screen += O
										O.pixel_y = 50
										animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
									else
										I.screen_loc="[screenX]:-18,[screenY]:-4 "
										U.client.screen += I
										I.pixel_y = 50
										animate(I, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
								new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY, 1) //  this will display the names of the objs accordingly
								screenY-- // next one is gonna be lower
								count++
								if(count==4)break
							U.lastObj = 4

							for(var/obj/item/inventoryHUDs/upArrow/D in U.client.screen)
								U.client.screen -= D
							U.scrolling = 0
							new/obj/item/inventoryHUDs/downArrow(U, 1)
							return

						for(var/i = number-7; i <= length(allItems), i++)
							var/obj/I = allItems[i]
							if(I)
								if(istype(I,/obj))
									if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
										var/obj/item/O= new()
										O.icon='objDisplay.dmi'
										O.icon_state= "[I.name2]"
										O.layer=74
										//world<<"[I.name]"
										O.screen_loc="[screenX]:-20,[screenY]:-5 "
										U.client.screen += O
										O.pixel_y = 50
										animate(O, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
									else
										I.screen_loc="[screenX]:-18,[screenY]:-4 "
										U.client.screen += I
										I.pixel_y = 50
										animate(I, pixel_y = 0, alpha = 255, time = 5, easing = BOUNCE_EASING)
								new/obj/item/inventoryHUDs/objNameDisplay(I, U, screenX, screenY, 1)
								screenY-- // next one is gonna be lower

								count2++
								if(count2 == 4)
									U.scrolling=0
									U.lastObj = i
									//world<<"[U.lastObj]-2"
									if(U.lastObj < length(allItems))
										new/obj/item/inventoryHUDs/downArrow(U, 1)
									if(U.lastObj == 4)
										for(var/obj/item/inventoryHUDs/upArrow/A in U.client.screen)
											U.client.screen-= A
									return

								//U.lastObj=i

					if(U.lastObj < length(allItems))
						new/obj/item/inventoryHUDs/downArrow(U, 1)

					if(U.lastObj == 4)
						for(var/obj/item/inventoryHUDs/upArrow/I in U.client.screen)
							U.client.screen-= I

					U.scrolling = 0

