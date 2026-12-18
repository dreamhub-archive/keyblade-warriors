mob
	var
		list
			clothesEquipped = new
			uselessOverlays = new// for uselss effct overlays, this is a way to keep track of them so we can del later, or alter them.

	proc
		useEffects(mob/User/U, obj/I)
			for(var/obj/effects/healingGlow/P in specialEffectsParticlesList)
				if(P)
					P.activate(U, I)
					break
			U.icon_state = "heal"
			U.frozen=1
			var/count = 0
			for(var/obj/effects/healingParticles/P in specialEffectsParticlesList)
				if(P)
					P.activate(src.x, src.y, src.z,I)
					count++
					if(count == 15)break
			spawn(5)
				if(U.client)
					U.icon_state = ""
					U.frozen=0






obj
	var
		totalAmount= 1 // total amount of that item there is. put under objs/ so it can be accessed by obj/magic
		description= "" // used for when the user hoves mouse over item
		cost
		level = 0
		newColor // to save the color of the item for loading purposes
		name2 // the name we assign so it can be found in inventory system to match the icon state
	item

		var
			HPvalue// how much hp
			MPvalue
			bodyPart // body part of the obj
			sell = 0 // if the obj is sellable= 1


		layer=7
		mouse_opacity=2



		itemCommands
			MouseEntered()

				..()
				//
				alpha=255

			MouseExited()

				..()
				alpha=200

			cancelButton
				layer=73
				alpha=200
				icon= 'activationButtons.dmi'
				icon_state="cancel1"
				New(mob/User/U)
					..()
					if(U)
						src.screen_loc= "14,6"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)
				Click()
					..()
					usr<<sound('bbs back.wav',volume=20)
					src.icon_state="cancel12"
					spawn(1)
						src.icon_state="cancel1"
						sleep(1)
						for(var/obj/abilities/abilityCommands/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC
						for(var/obj/magic/magicCommands/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC
						for(var/obj/item/itemCommands/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC


			useButtonPotions
				layer=73
				alpha=200
				var/obj/item/potions/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="use1"
				New(obj/item/potions/I, mob/User/U)
					..()
					if(U)
						for(var/obj/item/itemCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
						src.tempI= I
						src.screen_loc= "14,7"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					usr<<sound('bbs confirm.wav',volume=20)
					src.icon_state="use12"
					spawn(1)
						src.icon_state="use1"
						src.tempI.use(usr, src.tempI)


			slotButtonPotions
				layer=73
				alpha=200
				var/obj/item/potions/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="slot1"
				New(obj/item/I, mob/User/U)
					..()
					if(U)
						src.tempI= I
						src.screen_loc= "14,6:16"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)
				Click()
					src.icon_state="slot12"
					spawn(1)
						src.icon_state="slot1"
					..()

					usr<<sound('bbs confirm.wav',volume=20)
					for(var/i=1; i <= usr.itemSlots.len; i++)
						if(src.tempI == usr.itemSlots[i])
							usr.itemSlots[i] = null
							usr.onscreenText(usr.client,"Item successfully removed from slot \[[i]]\  !","8:-15,4:10", "red", "1")
							for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)
								if(N.itemNeeded == src.tempI ) N.maptext="<b><font size =1>[src.tempI.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[src.tempI.totalAmount]</b></font>"
							return

					for(var/i = 1; i <= usr.itemSlots.len; i++)
						if(usr.itemSlots[i] == null)
							usr.itemSlots[i] = src.tempI
							usr.onscreenText(usr.client,"Item successfully added in slot \[[i]]\  !","9:-20,4:10", "green", "1")

							for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)// this will update the obj text in the users screen to yellow
								if(N.itemNeeded == src.tempI )
									for(var/j=1; j<=usr.itemSlots.len; j++)
										if(N.itemNeeded == usr.itemSlots[j])
											N.maptext="<b><font color=yellow size =1>[N.itemNeeded]\[[j]\]<font face=\"Verdana\" size=1 color= yellow > -[N.itemNeeded.totalAmount]</b></font>"
							return
					usr.onscreenText(usr.client,"All slots occupied, empty a slot !","9:-15,4:10", "Red", "1")

			equipButton
				layer=73
				alpha=200
				var/obj/item/clothes/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="equip1"
				New(obj/item/clothes/I, mob/User/U)
					..()
					if(U)
						for(var/obj/item/itemCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
						src.tempI= I
						src.screen_loc= "14,7"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					usr<<sound('bbs confirm.wav',volume=20)
					src.icon_state="equip12"
					spawn(1)
						src.icon_state="equip1"
						src.tempI.equip(usr, src.tempI)


			unEquipButton
				layer=73
				alpha=200
				var/obj/item/clothes/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="unequip1"
				New(obj/item/clothes/I, mob/User/U)
					..()
					if(U)
						src.tempI= I
						src.screen_loc= "14,6:16"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					usr<<sound('bbs confirm.wav',volume=20)
					src.icon_state="unequip12"
					spawn(1)
						src.icon_state="unequip1"
						src.tempI.unequip(usr, src.tempI)



			buyButton
				layer=73
				alpha=200
				var/obj/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="buy1"
				New(obj/I, mob/User/U)
					..()
					if(U)
						for(var/obj/item/itemCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
						src.tempI= I
						src.screen_loc= "14,6:16"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					if((usr.munny - src.tempI.cost) > 0)
						usr.munny -= src.tempI.cost
						usr<<sound('buySound.wav',volume=20)
						var/obj/newItem = new
						newItem = src.tempI
						usr<<sound('bbs confirm.wav',volume=20)
						src.icon_state="buy12"
						if(istype(newItem,/obj/item/potions))
							usr.itemInventory.Add(newItem)
						else if(istype(newItem,/obj/abilities/rings))
							usr.ringsInventory.Add(newItem)
						else if(istype(newItem,/obj/item/clothes))
							usr.clothesInventory.Add(newItem)
						usr.onscreenText(usr.client,"<font align=center size =1>[src.tempI.name] succesfully purchased !","6:5,4:10", "green", "1")

						spawn(1)
							src.icon_state="buy1"
					else
						usr<<sound('errorButton.wav',volume=20)
						usr.onscreenText(usr.client,"Not enough munny !","10:-15,4:10", "red", "1")

			sellButton
				layer=73
				alpha=200
				var/obj/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="sell1"
				New(obj/I, mob/User/U)
					..()
					if(U)

						for(var/obj/item/itemCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
						src.tempI= I
						src.screen_loc= "14,6:16"
						U.client.screen+= src
						pixel_x = -70
						animate(src, pixel_x = 0, time = 5, easing = BOUNCE_EASING)


				Click()

					..()
					if(src.tempI in usr.clothesEquipped)
						usr<<sound('errorButton.wav',volume=20)
						usr.onscreenText(usr.client,"Unequip item first !","10:-15,4:10", "red", "1")
						return
					else if(src.tempI in usr.activeRingsList)
						usr<<sound('errorButton.wav',volume=20)
						usr.onscreenText(usr.client,"Unequip ring first !","10:-15,4:10", "red", "1")
						return
					src.tempI.totalAmount--
					usr.onscreenText(usr.client,"<font align=center size =1>[src.tempI.name] succesfully sold !","6:5,4:10", "green", "1")
					usr.munny += (src.tempI.cost/2)
					usr<<sound('bbs confirm.wav',volume=50)
					src.icon_state="sell12"
					for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)
						if(N.itemNeeded == src.tempI ) N.maptext="<b><font size =1>[src.tempI.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[src.tempI.totalAmount]</b></font>"

					if(src.tempI.totalAmount == 0)
						for(var/obj/magic/magicCommands/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC
						for(var/obj/item/itemCommands/cancelButton/IC in usr.client.screen)
							usr.client.screen-=IC
							del IC
						for(var/obj/clothesIcon/O in usr.client.screen)
							usr.client.screen-=O
							del O

						if(src.tempI in usr.itemInventory)
							usr.itemInventory -= src.tempI
						else if(src.tempI in usr.clothesInventory)
							usr.clothesInventory -= src.tempI
						else if(src.tempI in usr.ringsInventory)
							usr.ringsInventory -= src.tempI
						else if(src.tempI in usr.abilitiesInventory)
							usr.ringsInventory -= src.tempI
						del(src.tempI)
					spawn(1)
						src.icon_state="sell1"

		potions
			layer=73
			sell= 1
			proc
				use(mob/User/U, obj/item/potions/I)  //
					if(U)
						U.useEffects(U, I)
						U.currentHP += I.HPvalue
						U.currentMana += I.MPvalue
						if(U.currentHP > U.maxHP)
							U.currentHP = U.maxHP

						if(U.currentMana > U.maxMana)
							U.currentMana = U.maxMana
						I.totalAmount--
						for(var/obj/item/inventoryHUDs/objNameDisplay/N in usr.client.screen)
							if(N.itemNeeded == I ) N.maptext="<b><font size =1>[I.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[I.totalAmount]</b></font>"
						if(I.totalAmount == 0)
							for(var/obj/magic/magicCommands/IC in U.client.screen)
								U.client.screen-=IC
								del IC
							for(var/obj/item/itemCommands/IC in U.client.screen)
								U.client.screen-=IC
								del IC

							U.itemInventory -= I

							del(I)

			potion
				name="Potion"
				icon='potions.dmi'
				icon_state="potion"
				HPvalue=8
				cost=10
				New()
					..()
					description="<b><font color=#FBFF77 > Potion:</b> Restores  30 HP.<font color=#FBFF77 > Value: [src.cost]  "


			hiPotion
				name="Hi-Potion"
				icon='potions.dmi'
				icon_state="hiPotion"
				HPvalue=60
				cost=25
				New()
					..()
					description="<b><font color=#FBFF77 > Hi-Potion:</b> Restores  60 HP.<font color=#FBFF77 > Value: [src.cost]  "


			ether
				name="Ether"
				icon='potions.dmi'
				icon_state="ether"
				MPvalue=3
				cost=25
				New()
					..()
					description="<b><font color=#FBFF77 > Ether:</b> Restores  3 MP.<font color=#FBFF77 > Value: [src.cost] "

			megaPotion
				name="Mega-Potion"
				icon='potions.dmi'
				icon_state="potion"
				HPvalue=90
				cost=50
				New()
					..()
					description="<b><font color=#FBFF77 > Mega-Potion:</b> Restores  30 HP of all members.<font color=#FBFF77 > Value: [src.cost] "


			tent
				name="Tent"
				icon='potions.dmi'
				icon_state="tent"
				HPvalue=60
				cost=75
				New()
					..()
					description="<b><font color=#FBFF77 > Tent:</b> Fully Restores the party’s HP.<font color=#FBFF77 > Value: [src.cost] "


			elixer
				name="Elixer"
				icon='potions.dmi'
				icon_state="elixer"
				MPvalue=100
				HPvalue=100
				cost=75
				New()
					..()
					description="<b><font color=#FBFF77 > Elixer:</b> Restores all HP and MP of one character.<font color=#FBFF77 > Value: [src.cost]"


			megaEther
				name="Mega-Ether"
				icon='potions.dmi'
				icon_state="ether"
				MPvalue=5
				cost=50
				New()
					..()
					description="<b><font color=#FBFF77 > Mega-Ether:</b> Restores 3 MP of each of your party members.<font color=#FBFF77 > Value: [src.cost] "

			megaLixir
				name="Megalixir"
				icon='potions.dmi'
				icon_state="megaElixer"
				MPvalue=100
				HPvalue=100
				cost=100
				New()
					..()
					description="<b><font color=#FBFF77 > Megalixir:</b> Restores all of the party's HP and MP. <font color=#FBFF77 > Value: [src.cost] </b>"


			prettyStone
				name="Pretty Stone"
				icon='potions.dmi'
				icon_state="prettyStone"
				cost=10
				description="<b><font color=#FBFF77 > Pretty Stone:</font></b> A pretty stone that's worth very little <font color=#FBFF77 > Value: 10 </b>"
				use(mob/User/U)

					U.onscreenText(U.client,"You can sell this item at a shop for munny.","8:-15,4:10", "white", "1")

			academyKey
				sell=0
				name= "Academy Key"
				icon = 'acadKey.dmi'
				description="<b><font color=#FBFF77 > Academy Key</font></b> A key that opens the door to the real Academy. Given to those who make the rank of Student. </b> "
				use(mob/User/U)

					U.onscreenText(U.client,"You can use this item to open the door to the real Academy.","8:-15,4:10", "white", "1")


		clothes
			sell =1
			var
				academyTrue=0// is it an academy item, 1 if yes
				itemClass
				boost1 // whats it going to affect
				boost2
				boost3
				boost4
				boostAmount=0 // the amount of the boost

				const
					COAT_LAYER = FLOAT_LAYER-1
					CLOTHES_LAYER = FLOAT_LAYER-2
					PANTS_LAYER = FLOAT_LAYER-3


			proc
				equip(mob/User/U, obj/item/clothes/C)
					if(C.level <= U.level)

						for(var/obj/item/clothes/I in U.clothesEquipped)
							if(I.bodyPart == C.bodyPart)
								var/amount=0
								for(var/obj/abilities/A in U.clothesEquipped)
									amount+= I.ap
								if(amount > ((amount + U.currentAp) - I.ap))
									U.onscreenText(U.client,"<font align=center size =1>AP unbalance. Unequip an ability !","6:5,4:10", "Red", "1")
									U<<sound('errorButton.wav',volume=20)
									return

								I.unequip(U, I)


						if(C.academyTrue == 1)
							if(U.firstDecision == "sword")
								src.color = rgb(255,60,0)
							else if(U.firstDecision == "shield")
								src.color = rgb(102,255,102)
							else if(U.firstDecision =="staff")
								src.color = rgb(102,255,255)
							src.newColor = color
						U.currentAp += C.ap
						U.attack += C.attackBoost
						U.maxHP += C.hpBoost
						U.defense += C.defenseBoost
						U.maxMana += C.mpBoost
						U.fireResistance += C.fireResistance
						U.blizzardResistance += C.blizzardResistance
						U.thunderResistance += C.thunderResistance
						U.weaponResistance += C.weaponResistance

						U.clothesEquipped += C
						U.overlays += C
						if(C.newColor)
							C.color = C.newColor
						U.onscreenText(U.client,"<font align=center size =1>[C.name] succesfully equipped !","6:5,4:10", "green", "1")
						for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
							if(N.itemNeeded == C) N.maptext="<b><font color=yellow size =1>[N.itemNeeded.name]<font face=\"Verdana\" size=1 color= yellow > -[N.itemNeeded.totalAmount]</b></font>"
					else
						U<<sound('errorButton.wav',volume=20)
						U.onscreenText(U.client,"<font align=center size =1>You must be level [C.level] to equip this item !","6:5,4:10", "red", "1")

				unequip(mob/User/U, obj/item/clothes/C)

					if(C in usr.clothesEquipped)
						U.overlays-= C
						//world<<"[C]"
						for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
							if(N.itemNeeded == C )
								N.maptext="<b><font size =1>[C.name]<font face=\"Verdana\" size=1 color=#FBFF77 > -[C.totalAmount]</b></font>"
								break


						var/amount=0
						for(var/obj/abilities/A in U.clothesEquipped)
							amount += A.ap
						if(amount > ((amount + U.currentAp) - C.ap))
							U.onscreenText(U.client,"<font align=center size =1>AP unbalance. Unequip an ability !","6:5,4:10", "Red", "1")
							U<<sound('errorButton.wav',volume=20)
							return


						U.clothesEquipped -= C
						U.attack -= C.attackBoost
						U.maxHP -= C.hpBoost
						U.defense -= C.defenseBoost
						U.maxMana -= C.mpBoost
						U.currentAp -= C.ap

						U.fireResistance -= C.fireResistance
						U.blizzardResistance -= C.blizzardResistance
						U.thunderResistance -= C.thunderResistance
						U.weaponResistance -= C.weaponResistance
						U.currentAp += C.ap
						U.onscreenText(U.client,"<font align=center size =1>[C.name] successfully  unequipped !","6:5,4:10", "green", "1")




					else
						U.onscreenText(U.client,"<font align=center size =1>[C.name] is not equipped !","6:5,4:10", "Red", "1")
						U<<sound('errorButton.wav',volume=20)

			shirt
				bodyPart="torso"
				name="Shirt"
				name2 = "shirt"
				icon='T-shirtW.dmi'
				cost=10
				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Simple Shirt:</font></b> An ordinary shirt.<font color=#FBFF77 > Value: </font>[src.cost] </b> "
					spawn(rand(0,10))
						src.clothesGenerate()

			shirt2
				bodyPart="torso"
				name="Shirt"
				icon='T-shirtW.dmi'
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Simple Shirt:</font></b> An ordinary shirt.<font color=#FBFF77 > Value: </font>[src.cost] </b> "


			shirt2girl
				bodyPart="torso"
				name="Female Shirt"
				icon='womanTshirt.dmi'
				name2 = "shirt"
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Simple Shirt:</font></b> An ordinary shirt.<font color=#FBFF77 > Value: </font>[src.cost] </b> "
					spawn(rand(0,10))
						src.clothesGenerate()

			trousers
				bodyPart="legs"
				name="Trousers"
				name2 = "trousers"
				icon='Trousers.dmi'
				cost=10

				layer= PANTS_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Trousers:</font></b> Ordinary trousers.<font color=#FBFF77 > Value: </font>[src.cost] </b> "
					spawn(rand(0,10))
						src.clothesGenerate()

			academyCoat
				sell=0
				academyTrue=1
				bodyPart="coat"
				name="Acad. Coat"
				name2= "academyCoat"
				icon='TrenchCoat2.dmi'
				cost=10
				description="<b><font color=#FBFF77 > Academy Coat:</font></b> A magical Academy Coat, given to those who reach the ranks of 'Scholar'. They transform according to the wielder's heart.</b> "
				layer= COAT_LAYER

			org13Coat
				sell=0
				//academyTrue=1
				bodyPart="coat"
				name="Org XIII Coat"
				name2="orgCoat"
				icon='Org13.dmi'
				cost=10
				description="<b><font color=#FBFF77 > Org XIII Coat:</font></b> A coat belonging to a mysterious organization. </b> "
				layer= COAT_LAYER
			fakeKeyblade
				sell=0
				bodyPart="keyblade"
				name="Wooden Keyb..."
				name2="woodenKeyblade"
				icon='woodKeyblade.dmi'
				pixel_x=-12
				cost=10
				description="<b><font color=#FBFF77 > Wooden Keyblade:</font></b> A wooden toy Keyblade. </b> "
				layer= COAT_LAYER+1


			realKeyblade
				sell=0
				bodyPart="keyblade"
				name="Real Keyb..."
				name2="realKeyblade"
				icon='original.dmi'
				pixel_x=-12
				cost=10
				description="<b><font color=#FBFF77 > Real Keyblade:</font></b> A legendary Keyblade. </b> "
				layer= COAT_LAYER+1

			soraHair
				sell=0
				academyTrue=1
				bodyPart="hair"
				name="Spiky Hair"
				icon='SoraWhite.dmi'
				cost=10
				layer= COAT_LAYER-1
				description="<b><font color=#FBFF77 >Spiky Hair:</font></b> A strangely familiar hair."

			eyes
				sell=0
				name="Eyes"
				icon= 'newEyes.dmi'
				layer= COAT_LAYER-1

			girlHair1
				sell=0
				academyTrue=1
				bodyPart="hair"
				name="Medium Hair"
				icon='FmediumW.dmi'
				cost=10
				layer= COAT_LAYER-1
				description="<b><font color=#FBFF77 >Medium Hair:</font></b> A medium styled haircut."


			shoulderPadL
				bodyPart="rPauldron"
				name="Left Shoulder Pauldron"
				name2= "lShoulderPad"
				icon='WarriorArmour.dmi'
				cost=10
				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Left Shoulder Pauldron:</font></b> Part of an armor set.<font color=#FBFF77 > Value: </font>[src.cost] </b> "
					spawn(rand(0,10))
						src.clothesGenerate()
			shoes1
				bodyPart="shoes"
				name="Shoes"
				name2= "shoes"
				icon='Shoes.dmi'
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()



			shoes2
				bodyPart="shoes"
				name="Shoes"
				name2= "shoes"
				icon='Shoes.dmi'
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()
					spawn(rand(0,10))
						src.clothesGenerate()
			shorts1
				bodyPart="legs"
				name="Shorts"
				icon='UserMobPantsW.dmi'
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Simple Shorts:</font></b> An ordinary Shorts.<font color=#FBFF77 > Value: </font>[src.cost] </b> "

			shorts2
				bodyPart="legs"
				name="Shorts"
				icon='UserMobPantsW.dmi'
				cost=10

				layer= CLOTHES_LAYER
				New()
					..()
					description="<b><font color=#FBFF77 > Simple Shorts:</font></b> An ordinary Shorts.<font color=#FBFF77 > Value: </font>[src.cost] </b> "

					spawn(rand(0,10))
						src.clothesGenerate()

			acadKeyblade
				sell=0
				bodyPart="keyblade"
				name="Academy Keyb..."
				name2="academyKeyblade"
				icon='KFCoriginal.dmi'
				pixel_x=-12
				cost=10
				description="<b><font color=#FBFF77 > Academy Keyblade:</font></b> A real Keyblade given to those who make it to the Keyblade Wielder rank. </b> "
				layer= COAT_LAYER+1
