mob
	proc
		levelUpCheck(mob/User/U)
			if(U)
				if(U.currentExp >= U.expNeeded)
					U.level++
					U<<sound('LevelUP.ogg',0,0,3,20)
					var/tmp/count=0
					for(var/obj/effects/explosionParticles/P in specialEffectsParticlesList)
						if(P)
							P.activate(src.x,src.y, src.z, "elixer")
							count++
							if(count==20)break
					new/obj/hudMeters/userLvl(U)
					U.currentExp= 0
					U.expNeeded = ((50)+U.expNeeded)/2
					if(U.attackSpeed)
						U.attackSpeed += 0.2
						U.onscreenText(U.client,"Attack Speed increased !","8,10", "yellow", "3")
						if(U.attackSpeed < 1)U.attackSpeed = 1


					lvlUpText(U.client,"Leveled UP! lvl: [U.level]","2,20")
					if(U.level<=3)
						switch(U.firstDecision)
							if("sword")
								U.attack += 1
								lvlUpText(U.client,"Attack+ lvl:[U.attack] ","2,19")
							if("shield")
								U.defense += 1
								lvlUpText(U.client,"Defense+ lvl:[U.defense] ","2,19")

							if("staff")
								U.maxMana += 1
								lvlUpText(U.client,"Mana+ lvl:[U.maxMana] ","2,19")


					if(U.level % 3 == 0)
						U.maxHP += 1
						lvlUpText(U.client,"MaxHP+ lvl:[U.maxHP] ","2,18")

					if(U.firstDecision=="sword")
						if(U.level % 4 == 0)
							U.attack += 1
							lvlUpText(U.client,"Attack+ lvl:[U.attack] ","2,19")

						else if(U.level % 5 == 0)
							U.defense += 1
							lvlUpText(U.client,"Defense+ lvl:[U.defense] ","2,18")
							U.onscreenText(U.client,"New skill learned !","8,10", "yellow", "3")
							switch(U.level)
								if(5)
									var/obj/abilities/actionAbilitites/dodge/D2 = new()
									U.abilitiesInventory.Add(D2)
								if(10)
									var/obj/magic/fire/f =new()
									U.magicInventory.Add(f)
								if(15)
									var/obj/abilities/actionAbilitites/block/D3 = new()
									U.abilitiesInventory.Add(D3)
								if(20)
									var/obj/magic/fira/f =new()
									U.magicInventory.Add(f)
								if(25)
									var/obj/magic/blizzard/f =new()
									U.magicInventory.Add(f)
								if(30)
									var/obj/magic/fireRing/f =new()
									U.magicInventory.Add(f)
								if(35)
									var/obj/magic/firaga/f =new()
									U.magicInventory.Add(f)
								if(50)
									var/obj/magic/ifrit/f =new()
									U.magicInventory.Add(f)
						else if (U.level % 6 == 0)
							U.maxMana += 1
							lvlUpText(U.client,"Mana+ lvl:[U.maxMana] ","2,17")

					else if(U.firstDecision=="shield")

						if(U.level % 4 == 0)
							U.defense += 1
							lvlUpText(U.client,"Defense+ lvl:[U.defense] ","2,19")

						else if(U.level % 5 == 0)
							U.attack += 1
							lvlUpText(U.client,"Attack+ lvl:[U.attack] ","2,18")
							U.onscreenText(U.client,"New skill learned !","8,10", "yellow", "3")
							switch(U.level)
								if(10)
									var/obj/abilities/actionAbilitites/dodge/D2 = new()
									U.abilitiesInventory.Add(D2)
								if(15)
									var/obj/magic/fire/f =new()
									U.magicInventory.Add(f)
								if(5)
									var/obj/abilities/actionAbilitites/block/D3 = new()
									U.abilitiesInventory.Add(D3)
								if(20)
									var/obj/magic/fira/f =new()
									U.magicInventory.Add(f)
								if(25)
									var/obj/magic/blizzard/f =new()
									U.magicInventory.Add(f)
								if(30)
									var/obj/magic/fireRing/f =new()
									U.magicInventory.Add(f)
								if(35)
									var/obj/magic/firaga/f =new()
									U.magicInventory.Add(f)
								if(50)
									var/obj/magic/ifrit/f =new()
									U.magicInventory.Add(f)
						else if (U.level % 6 == 0)
							U.maxMana += 1
							lvlUpText(U.client,"Mana+ lvl:[U.maxMana] ","2,17")

					else if(U.firstDecision=="staff")

						if(U.maxMana % 4 == 0)
							U.attack += 1
							lvlUpText(U.client,"Mana+ lvl:[U.maxMana] ","2,19")

						else if(U.level % 5 == 0)
							U.attack += 1
							lvlUpText(U.client,"Attack+ lvl:[U.attack] ","2,18")
							U.onscreenText(U.client,"New skill learned !","8,10", "yellow", "3")
							switch(U.level)
								if(15)
									var/obj/abilities/actionAbilitites/dodge/D2 = new()
									U.abilitiesInventory.Add(D2)
								if(5)
									var/obj/magic/fire/f =new()
									U.magicInventory.Add(f)
								if(25)
									var/obj/abilities/actionAbilitites/block/D3 = new()
									U.abilitiesInventory.Add(D3)
								if(10)
									var/obj/magic/fira/f =new()
									U.magicInventory.Add(f)
								if(25)
									var/obj/magic/blizzard/f =new()
									U.magicInventory.Add(f)
								if(20)
									var/obj/magic/fireRing/f =new()
									U.magicInventory.Add(f)
								if(35)
									var/obj/magic/firaga/f =new()
									U.magicInventory.Add(f)
								if(40)
									var/obj/magic/ifrit/f =new()
									U.magicInventory.Add(f)
						else if (U.level % 6 == 0)
							U.defense += 1
							lvlUpText(U.client,"Defense+ lvl:[U.defense] ","2,17")

					if(U.level % 8 == 0)
						U.currentAp++
						lvlUpText(U.client,"Received AP+  ","10,10")


					U.currentHP = U.maxHP
					U.currentMana = U.maxMana
