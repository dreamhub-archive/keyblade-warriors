mob
	var
		tmp
			rolling=0
	var/list/activeAbilities = new()
	User
		verb
			activateAbility()
				for(var/obj/abilities/actionAbilitites/A in src.activeAbilities)
					A.activateAbility(src)



obj

	abilities

		abilityCommands
			MouseEntered()

				..()
				//
				alpha=255

			MouseExited()

				..()
				alpha=220
			equipButton
				layer=73
				alpha=223
				var/obj/abilities/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="equip1"
				New(obj/abilities/I, mob/User/U)
					..()
					if(U)
						for(var/obj/abilities/abilityCommands/IC in U.client.screen)
							U.client.screen-=IC
							del IC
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
				alpha=223
				var/obj/abilities/tempI = new
				icon= 'activationButtons.dmi'
				icon_state="unequip1"
				New(obj/abilities/I, mob/User/U)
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
					src.tempI.unEquip(usr, src.tempI)
					spawn(1)
						src.icon_state="unequip1"

		proc
			equip(mob/User/U, obj/abilities/I)
				if(U)
					if(I in U.activeAbilities)
						U.onscreenText(U.client,"Ability already equipped !","10:-15,4:10", "Red", "1")
						U<<sound('errorButton.wav',volume=20)
						return 0

					if(I.level <= U.level)
					//world<<"ok"
						if(istype(I,/obj/abilities/actionAbilitites))
							for(var/obj/abilities/I2 in U.activeAbilities)
								if(istype(I2,/obj/abilities/actionAbilitites))
									U.onscreenText(U.client,"Can only equip one of this type !","10:-15,4:10", "Red", "1")
									U<<sound('errorButton.wav',volume=20)
									return 0

						if((U.currentAp - I.ap)>=0)
							U.activeAbilities += I
							U.attack += I.attackBoost
							U.maxHP += I.hpBoost
							U.defense += I.defenseBoost
							U.maxMana += I.mpBoost
							U.fireResistance += I.fireResistance
							U.blizzardResistance += I.blizzardResistance
							U.thunderResistance += I.thunderResistance
							U.weaponResistance += I.weaponResistance
							U.currentAp -= I.ap
							U.onscreenText(U.client,"Ability succesfully equipped !","10:-15,4:10", "green", "1")
							for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
								if(N.itemNeeded == I) N.maptext="<b><font color=yellow size =1>[N.itemNeeded.name]</font></b>"
							return 1
						else
							U.onscreenText(U.client,"Not enough AP !","10:-15,4:10", "Red", "1")
							U<<sound('errorButton.wav',volume=20)
					else
						U<<sound('errorButton.wav',volume=20)
						U.onscreenText(U.client,"<font align=center size =1>You must be level [I.level] to equip this item !","6:5,4:10", "red", "1")


			unEquip(mob/User/U, obj/abilities/I)
				if(U)
					if(I in U.activeAbilities)

						U.activeAbilities -= I
						U.attack -= I.attackBoost
						U.maxHP -= I.hpBoost
						U.defense -= I.defenseBoost
						U.maxMana -= I.mpBoost
						U.fireResistance -= I.fireResistance
						U.blizzardResistance -= I.blizzardResistance
						U.thunderResistance -= I.thunderResistance
						U.weaponResistance -= I.weaponResistance
						U.currentAp += I.ap
						U.onscreenText(U.client,"Ability successfully  unequipped !","9:-15,4:10", "green", "1")

						for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
							if(N.itemNeeded == I) N.maptext="<b><font size =1>[N.itemNeeded.name]</font></b>"
						return 1
					else
						U.onscreenText(U.client,"Ability is not equipped !","9:-15,4:10", "Red", "1")
						U<<sound('errorButton.wav',volume=20)
						return 0

		actionAbilitites
			icon='abilitiesHud.dmi'
			icon_state= "space"
			layer= 74
			proc
				activateAbility(mob/User/U)
			dodge
				name="Dodge"

				ap=2
				var
					tmp
						inUse=0
				description= "<b><font color=#FBFF77 > Dodge:</b> Dive and roll to evade attacks by pressing the <font color=#FBFF77 >SPACE</font> button. <font color=#FBFF77 > AP: 2 "

				activateAbility(mob/User/U)
					if(src.inUse)return
					else
						U<<sound('dash.wav', 0,0,2,5)//channel 2 is the sound effect
						src.inUse=1
						U.frozen=1
						U.rolling=1

						spawn(2)
							walk(U,0)
							walk(U, U.dir,0, 20)
							flick("roll", U)
							var/count=0
							for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
								if(P)
									P.activate(U.x,U.y, U.z,20,10)

									count++
									if(count==7)break
									sleep(1)



						spawn(8)
							if(U)
								walk(U,0)

								U.frozen=0
								U.rolling=0


						spawn(30)
							src.inUse=0
			block
				name="Block"
				ap=2
				description= "<b><font color=#FBFF77 > Block:</b> Guard against an enemy attack by pressing the <font color=#FBFF77 >SPACE</font> button. <b><font color=#FBFF77> AP: 2 "
				activateAbility(mob/User/U)
					if(U.blocking)return
					if(U.frozen)return
					U.blocking=1
					U.frozen=1

					spawn(2)
						U.icon_state="block"
					spawn(20)
						U.frozen=0
						U.icon_state=""
						U.blocking=0

		scan

			icon='abilitiesHud.dmi'
			icon_state= "scan"
			name="Scan"
			layer= 74
			ap = 1
			var/activated = 0
			description = "<b><font color=#FBFF77> Scan: </b> View an enemy's HP gauge during battle. "
			New()
				..()
			equip(mob/User/U, obj/abilities/I)
				var/ifEquipSuccess = ..(U, I)
				if(ifEquipSuccess)
					src.activated = 1
					src.updateEnemyHealthBar(U)


			unEquip(mob/User/U, obj/abilities/I)
				if(U)
					var/ifEquipSuccess = ..(U, I)
					if(ifEquipSuccess)
						src.activated = 0


			proc
				updateEnemyHealthBar(mob/User/U)
					if(U.client)
						if(U)
							while(src.activated && U)
								if(U.currentTarget)
									for(var/obj/hudMeters/enemyName/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
										U.client.screen-= l
										enemyHudList+=l
									for(var/obj/hudMeters/enemyHealthBar/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
										U.client.screen-= l
										enemyHudList+=l
									if(U.currentTarget in oview(U))
										for(var/obj/hudMeters/enemyHealthBar/Ae in enemyHudList)
											if(Ae)
												enemyHudList-=Ae
												U.client.screen+= Ae
												break
										for(var/obj/hudMeters/enemyName/Ae in enemyHudList)
											if(Ae)
												enemyHudList-=Ae
												Ae.maptext = "<b><font color = yellow>[U.currentTarget.name]</b></font>"
												U.client.screen+= Ae
												break

										var/percent=round(U.currentTarget.currentHP/U.currentTarget.maxHP*100,10)
										if(percent>100) percent=100
										if(percent<0) percent=0
										for(var/obj/hudMeters/enemyHealthBar/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
											l.icon_state=num2text(percent)

									else
										U.currentTarget=null
										for(var/obj/hudMeters/enemyHealthBar/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
											U.client.screen-= l
											enemyHudList+=l
											l.alpha=100
										for(var/obj/hudMeters/enemyName/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
											U.client.screen-= l
											enemyHudList+=l

								else
									for(var/obj/hudMeters/enemyHealthBar/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
										enemyHudList+=l
										U.client.screen-= l
										l.alpha=100
									for(var/obj/hudMeters/enemyName/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
										U.client.screen-= l
										enemyHudList+=l
								sleep(5)
							for(var/obj/hudMeters/enemyName/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
								U.client.screen-= l
								enemyHudList+=l
							for(var/obj/hudMeters/enemyHealthBar/l in U.client.screen)// hudMeters/enemyHealthBar is located in the hud file
								U.client.screen-= l