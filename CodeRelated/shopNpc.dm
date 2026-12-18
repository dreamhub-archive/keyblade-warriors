obj
	shop

		shopHUD
			layer=72
			icon='shopInventory.dmi'
			alpha= 0
			icon_state="buy"
			screen_loc= "9,5"
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src
					pixel_y = -100
					animate(src, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)


	item
		inventoryHUDs
			buttons

				sellButton

					icon='shopButtons.dmi'
					alpha= 0
					icon_state="sellB"
					screen_loc= "11:13,10:3"

					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src
							alpha = 187

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)

					Click()// updates all inventory then calls the inventoryDown() proc which works the same as displaying the new inventory

						..()
						usr.lastObj = 0

						usr.shop =2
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

						for(var/obj/shop/shopHUD/I in usr.client.screen)
							I.icon_state="sell"

						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/buyButton(usr,1)


				buyButton

					icon='shopButtons.dmi'
					alpha= 0
					icon_state="buyB"
					screen_loc= "10,10:3"

					New(mob/User/U, var/check =0)
						..()
						if(U)

							U.client.screen += src
							alpha = 187

							if(check==0)
								pixel_y = -100
								animate(src, pixel_y = 0, alpha = 187, time = 10, easing = ELASTIC_EASING)
					Click()// updates all inventory then calls the inventoryDown() proc which works the same as displaying the new inventory

						..()
						usr.lastObj = 0
						usr.shop =1
						usr.inventoryDown(usr, usr.currentShopNpc.shopItems)

						for(var/obj/shop/shopHUD/I in usr.client.screen)
							I.icon_state="buy"

						for(var/obj/item/inventoryHUDs/buttons/I in usr.client.screen)
							usr.client.screen -=I

						new/obj/item/inventoryHUDs/buttons/sellButton(usr,1)

mob

	var
		tmp
			shop = 0 // 1 is for buying 2 is for selling, this is used in objItems to determine if youre in a shop bying or selling
			inShop=0
		mob
			currentShopNpc // the current mob wer buying from



	proc

		shopOpen(mob/User/U)
			if(U.client)
				U<<sound('BBs menu.wav',volume=50)
				if(U.inShop == 0) // we check to see if the inventory is even open, just in case

					U.onscreenText(U.client,"Mouse Required !","10:-7,4:10", "yellow", "1", 50)
					U.inShop=1
					U.frozen=1
					var/screenY=9
					var/screenX=10
					var/count=0

					for(var/obj/item/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I
					for(var/obj/Letters/L in U.client.screen) // deletes the USE MOuse text
						U.client.screen -= L
					for(var/obj/shop/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I
					for(var/obj/magic/mg in U.client.screen)
						U.client.screen -= mg
					for(var/obj/abilities/IC in usr.client.screen)
						usr.client.screen-=IC

					new/obj/shop/shopHUD(U)
					new/obj/item/inventoryHUDs/buttons/sellButton(U) // we add the inventory buttons one by one

					if(length(U.currentShopNpc.shopItems)> 4)new/obj/item/inventoryHUDs/downArrow(U) // if the inventory has more than 4 items we add the down arrow to the hud
					for(var/obj/I in U.currentShopNpc.shopItems) // creates and places the inventory
						if(istype(I,/obj/item/clothes )) // if the item is a clothe item we do it a lil differently
							var/obj/item/O= new()
							O.icon='objDisplay.dmi'
							O.icon_state= "[I.name2]"
							O.layer=74
							O.screen_loc="[screenX]:-22,[screenY]:-3 "
							U.client.screen += O
							O.pixel_y = -100
							animate(O, pixel_y = 0, alpha = 255, time = 10, easing = ELASTIC_EASING)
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
					U.frozen=0
					U.inShop =0
					U.currentShopNpc=null
					U.lastObj = 0
					U.scrolling = 0
					for(var/obj/item/I in U.client.screen)
						U.client.screen -= I
					for(var/obj/Letters/L in U.client.screen)
						U.client.screen -= L
					for(var/obj/shop/I in U.client.screen) // deletes the inventory if its open
						U.client.screen -= I
					for(var/obj/magic/magicCommands/mg in U.client.screen)
						U.client.screen -= mg
					for(var/obj/abilities/IC in usr.client.screen)
						usr.client.screen-=IC


mob
	var
		list
			shopItems = new
	Interactive
		mouse_opacity=2
		shop



			moogle
				name="Moogle"
				New()
					..()
					var/obj/item/potions/potion/P = new()
					var/obj/item/potions/hiPotion/P2 = new()
					var/obj/item/potions/ether/P3 = new()
					var/obj/item/potions/elixer/P4 = new()
					var/obj/item/potions/megaPotion/P5 = new()
					var/obj/item/potions/tent/P6 = new()
					var/obj/item/potions/megaLixir/P7 = new()
					var/obj/item/potions/megaEther/P8 = new()

					src.shopItems += P
					src.shopItems += P2
					src.shopItems += P5
					src.shopItems += P3
					src.shopItems += P8
					src.shopItems += P4
					src.shopItems += P7
					src.shopItems += P6



				interactNPC(mob/User/U)
					U.currentShopNpc = src
					U.inventoryOpen = 0
					U.shop= 1
					U.shopOpen(U)

			jessie
				name="Jessie"
				proc
					getNewInventory(var/amount=10)
						var/tmp/count=0
						for(var/obj/I in src.shopItems)
							src.shopItems-= I
							hugeRingStorage += I

						for(var/obj/abilities/rings/R in hugeRingStorage)
							src.shopItems += R
							hugeRingStorage -= R
							count++
							if(count == amount)

								break
						for(var/mob/User/M in world)
							if(M.client && M.allowSave)
								M.announcement3(M.client,"New items have arrived in Twilight Town's Accessory Shop !")

						spawn(rand(6000, 18000))
							if(src)
								src.getNewInventory(10)

				New()
					..()

					spawn(rand(2400, 3000))
						src.getNewInventory(10)



				interactNPC(mob/User/U)
					U.currentShopNpc = src
					U.inventoryOpen = 0
					U.shop= 1
					U.shopOpen(U)



			biggs
				name="Biggs"
				proc
					getNewInventory(var/amount=10)
						var/tmp/count=0
						for(var/obj/I in src.shopItems)
							src.shopItems-= I
							hugeClothesStorage += I

						for(var/obj/item/clothes/R in hugeClothesStorage)
							src.shopItems += R
							hugeClothesStorage -= R
							count++
							if(count == amount)

								break
						for(var/mob/User/M in world)
							if(M.client && M.allowSave)
								M.announcement3(M.client,"New items have arrived in Twilight Town's Clothes Shop !")
						spawn(rand(6000, 18000))


							src.getNewInventory(10)

				New()
					..()
					spawn(rand(2400, 3000))
						src.getNewInventory(10)



				interactNPC(mob/User/U)
					U.currentShopNpc = src
					U.inventoryOpen = 0
					U.shop= 1
					U.shopOpen(U)