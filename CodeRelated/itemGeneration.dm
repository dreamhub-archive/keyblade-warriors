var/list/hugeRingStorage = new
var/list/hugeClothesStorage = new
var/list/hugeItemStorage =  new

proc
	createItemStorage() // this creates a storage for items that will be dropped by enemies
		var/count=0
		spawn()
			while(count < 100)
				hugeItemStorage += new/obj/item/potions/potion
				hugeItemStorage += new/obj/item/potions/hiPotion
				hugeItemStorage += new/obj/item/potions/ether
				hugeItemStorage += new/obj/item/potions/megaPotion
				hugeItemStorage += new/obj/item/potions/tent
				hugeItemStorage += new/obj/item/potions/elixer
				hugeItemStorage += new/obj/item/potions/megaEther
				hugeItemStorage += new/obj/item/potions/megaLixir
				hugeItemStorage += new/obj/item/potions/prettyStone
				count++
			sleep(2)
world
	New()
		..()
		spawn(100)
			createItemStorage()
			while(world)
				sleep(10000)
				if(length(hugeItemStorage) <= 20)
					createItemStorage()
mob
	var/list/activeRingsList = new
obj
	var
		ap
		attackBoost
		defenseBoost
		mpBoost
		luckBoost// this could be for dropping better items(could be addeed as an update)
		hpBoost
		fireResistance=0
		blizzardResistance=0
		thunderResistance=0
		weaponResistance=0
		created // of the item is already created. this is for when a player loads. so it doesnt redo this.

	item
		clothes
			proc
				clothesGenerate()
					if(src.created)return
					hugeClothesStorage += src
					src.created = 1
					if(istype(src, /obj/item/clothes/shirt))
						icon= pick('T-shirtW.dmi','T-shirt.dmi')
					else if(istype(src, /obj/item/clothes/trousers))
						icon= pick('Trousers.dmi','TrousersW.dmi')

					spawn()
						var/tmp/boostTotal=0
						src.level= rand(1, 30)
						//world<<"[src.level]"
						if(src.level<= 10)
							src.itemClass = pick ("Bronze", "Silver", "Iron")
						else if(src.level<= 20)
							src.itemClass = pick ("Bronze", "Gold", "Platinum", "Silver", "Iron")
						else
							src.itemClass = pick ("Bronze", "Gold", "Platinum", "Silver", "Iron", "Diamond", prob(1);"Legendary")



						src.boost1  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						src.boost2  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost2 == boost1)boost2= null
						src.boost3  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost3 == boost1 || boost3 == boost2)boost3= null
						src.boost4  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost4 == boost1 || boost4 == boost2 || boost4 == boost3 )boost4= null



						switch(src.itemClass)
							if("Bronze")
								src.boostAmount += rand(0,1)
								src.cost+=rand(35,50)
								src.color= rgb(rand(100,200),rand(50,100),0)
								src.name= "Common [src.name] lvl [src.level]"
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Ragged clothing enchanted with weak magic. "

							if("Iron")
								src.boostAmount += rand(0,2)
								src.cost+=rand(50,100)
								src.name= "Normal [src.name] lvl [src.level]"
								src.color= rgb(rand(50,150),rand(150,200),255)
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Normal clothing enchanted with weak magic. "
							if("Silver")
								src.boostAmount += rand(0,3)
								src.cost+=rand(100,200)
								src.name= "Refined [src.name] lvl [src.level]"
								src.color= rgb(rand(150,200),255,rand(200,230))
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Refined piece of clothing echanted with novice magic. "
							if("Platinum")
								src.boostAmount += rand(1,4)
								src.cost+=rand(200,400)
								src.name= "Bone [src.name] lvl [src.level]"
								src.color= rgb(rand(160,190),rand(160,190),rand(160,190))
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Clothing made out of enchanted bones. "
							if("Gold")
								src.boostAmount += rand(1,7)
								src.cost+=rand(400, 600)
								src.name= "LeVillean [src.name] lvl [src.level]"
								src.color= rgb(rand(200,255),rand(200,255),rand(0,100))
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Mystical clothing. Its origins are still unknown. "
							if("Diamond")
								src.boostAmount += rand(2,10)
								src.cost+=rand(700,1000)
								src.name= "Radiant [src.name] lvl [src.level]"
								src.color= rgb(rand(224,245),rand(224,245),rand(224,245))
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: The finest piece of clothing that can be purchased. "
							if("Legendary")
								src.boostAmount += rand(5,20)
								src.cost+= rand(5000,9000)
								src.name= "Lengendary [src.name] lvl [src.level]"
								src.color= rgb(rand(0,50),rand(200,255),rand(200,255))
								src.description = "<b><font color = #FBFF77>[src.name]</font></b>: Legendary clothing only the worthy may wear it. "
						src.newColor = color

						if(src.level <= 5)
						//	world<<"<5"
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(1,2)
									src.description +=" <font color = red> AP+ [src.ap].</font>"
								if(2)
									src.attackBoost = rand(1,2)
									src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
								if(3)
									src.defenseBoost = rand(1,3)
									src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
								if(4)
									src.mpBoost = 1
									src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
								if(5)
									src.luckBoost = rand(1,2)
									src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

								if(6)
									src.hpBoost = rand(1,4)
									src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
								if(7)
									src.fireResistance = rand(1,3)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

								if(8)
									src.blizzardResistance = rand(1,3)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
								if(9)
									src.thunderResistance = rand(1,3)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
								if(10)
									src.weaponResistance = rand(1,3)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(1,2)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,2)
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,3)
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = 1
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(1,2)
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(1,4)
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(1,3)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(1,3)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(1,3)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(1,3)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"


						else if(src.level <= 10)
						//	world<<"<10"
							src.cost+=50
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(1,2)
									src.description +=" <font color = red> AP+ [src.ap]."
								if(2)
									src.attackBoost = rand(1,3)
									src.description +=" <font color = red> Attack+ [src.attackBoost]."
								if(3)
									src.defenseBoost = rand(1,4)
									src.description +=" <font color = red> Defense+ [src.defenseBoost]."
								if(4)
									src.mpBoost = rand(1,2)
									src.description +=" <font color = red> MP+ [src.mpBoost]."
								if(5)
									src.luckBoost = rand(1,3)
									src.description +=" <font color = red> Luck+ [src.luckBoost]."

								if(6)
									src.hpBoost = rand(1,5)
									src.description +=" <font color = red> HP+ [src.hpBoost]."
								if(7)
									src.fireResistance = rand(1,4)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

								if(8)
									src.blizzardResistance = rand(1,4)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
								if(9)
									src.thunderResistance = rand(1,4)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
								if(10)
									src.weaponResistance = rand(1,4)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(1,2)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(1,3)
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(1,4)
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(1,2)
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(1,3)
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(1,5)
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(1,4)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(1,4)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(1,4)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance = rand(1,4)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."




						else if(src.level <= 20)
						//	world<<"<20"
							src.cost+=500
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(2,3)
									src.description +=" <font color = red> AP+ [src.ap].</font>"
								if(2)
									src.attackBoost = rand(1,5)+ src.boostAmount
									src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
								if(3)
									src.defenseBoost = rand(1,8)+src.boostAmount
									src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
								if(4)
									src.mpBoost = rand(3,6)+src.boostAmount
									src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
								if(5)
									src.luckBoost = rand(2,9)+src.boostAmount
									src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

								if(6)
									src.hpBoost = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
								if(7)
									src.fireResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

								if(8)
									src.blizzardResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
								if(9)
									src.thunderResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
								if(10)
									src.weaponResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"
							if(boost3)
								boostTotal++
								switch(boost3)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost4)
								boostTotal++
								switch(boost4)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"




						else if(src.level <= 30)
							src.cost+= 1000
							boostTotal++
						//	world<<"<30"
							switch(boost1)
								if(1)
									src.ap= rand(5,10)
									src.description +=" <font color = red> AP+ [src.ap]."
								if(2)
									src.attackBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Attack+ [src.attackBoost]."
								if(3)
									src.defenseBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Defense+ [src.defenseBoost]."
								if(4)
									src.mpBoost = rand(5,10)+boostAmount
									src.description +=" <font color = red> MP+ [src.mpBoost]."
								if(5)
									src.luckBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Luck+ [src.luckBoost]."

								if(6)
									src.hpBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> HP+ [src.hpBoost]."
								if(7)
									src.fireResistance = rand(5,20)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

								if(8)
									src.blizzardResistance = rand(5,20)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
								if(9)
									src.thunderResistance = rand(5,20)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
								if(10)
									src.weaponResistance =rand(5,20)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."


							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."


							if(boost3)
								boostTotal++
								switch(boost3)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."

							if(boost4)
								boostTotal++
								switch(boost4)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."



						switch(boostTotal)
							if(2)
								src.cost+=50
							if(3)
								src.cost+=150
							if(4)
								src.cost+=200

						var/tmp/totalOfpoints=0



						totalOfpoints = (src.ap+ src.attackBoost+defenseBoost+mpBoost+luckBoost+hpBoost+fireResistance+blizzardResistance+thunderResistance+weaponResistance)
						if(totalOfpoints >= 5 && totalOfpoints <10)
							src.cost+=100
						else if(totalOfpoints >= 10 && totalOfpoints <15)
							src.cost+=200

						else if(totalOfpoints >= 15 && totalOfpoints <20)
							src.cost+=300
						else if(totalOfpoints >= 20 && totalOfpoints <25)
							src.cost+=400
						else if(totalOfpoints >= 25 && totalOfpoints <30)
							src.cost+=500
						else if(totalOfpoints >= 30)
							src.cost+=rand(600, 1000)

						src.description += "<font color=#FBFF77 > Value: [src.cost]</font>	"



	abilities
		rings
			icon='ringsHud.dmi'
			layer=74
			var
				ringColor
				boost1 // whats it going to affect
				boost2
				boost3
				boost4
				boostAmount=0 // the amount of the boost

			equip(mob/User/U, obj/abilities/rings/I)
				if(I.level <= U.level)
					if(I in U.activeRingsList)
						U.onscreenText(U.client,"Ring is already equipped !","9:-15,4:10", "Red", "1")
						U<<sound('errorButton.wav',volume=20)
						return
					var/tmp/count=0
					for(var/obj/abilities/I2 in U.activeRingsList)
						count++
						if(count == 3)
							U.onscreenText(U.client,"Maximum amount of rings equipped !","9:-15,4:10", "Red", "1")
							U<<sound('errorButton.wav',volume=20)
							return

					if(U.level < I.level)
						U.onscreenText(U.client,"You're too weak for this item !","9:-15,4:10", "Red", "1")
						U<<sound('errorButton.wav',volume=20)
						return

					U.activeRingsList += I
					U.currentAp += I.ap
					U.attack += I.attackBoost
					U.maxHP += I.hpBoost
					U.defense += I.defenseBoost
					U.maxMana += I.mpBoost
					U.fireResistance += I.fireResistance
					U.blizzardResistance += I.blizzardResistance
					U.thunderResistance += I.thunderResistance
					U.weaponResistance += I.weaponResistance
					U.onscreenText(U.client,"Ring succesfully equipped !","9:-15,4:10", "green", "1")
					for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
						if(N.itemNeeded == I) N.maptext="<b><font color=yellow size =1>[N.itemNeeded.name]</font></b>"
				else
					U<<sound('errorButton.wav',volume=20)
					U.onscreenText(U.client,"<font align=center size =1>You must be level [I.level] to equip this item !","6:5,4:10", "red", "1")

			unEquip(mob/User/U, obj/abilities/I)

				var/amount=0
				for(var/obj/abilities/A in U.activeAbilities)
					amount+= A.ap
				if(amount > ((amount + U.currentAp) - I.ap))
					U.onscreenText(U.client,"AP unbalance. Unequip an ability !","9,4:10", "Red", "1")
					U<<sound('errorButton.wav',volume=20)
					return
				if(I in U.activeRingsList)

					U.activeRingsList -= I
					U.attack -= I.attackBoost
					U.maxHP -= I.hpBoost
					U.defense -= I.defenseBoost
					U.maxMana -= I.mpBoost
					U.currentAp -= I.ap

					U.fireResistance -= I.fireResistance
					U.blizzardResistance -= I.blizzardResistance
					U.thunderResistance -= I.thunderResistance
					U.weaponResistance -= I.weaponResistance
					U.currentAp += I.ap
					U.onscreenText(U.client,"Ring successfully  unequipped !","9:-15,4:10", "green", "1")
					for(var/obj/item/inventoryHUDs/objNameDisplay/N in U.client.screen)
						if(N.itemNeeded == I) N.maptext="<b><font size =1>[N.itemNeeded.name]</font></b>"




				else
					U.onscreenText(U.client,"Ring is not equipped !","9:15,4:10", "Red", "1")
					U<<sound('errorButton.wav',volume=20)



			New()

				..()
				spawn(rand(0,10))
					src.ringsGenerate()

			proc
				ringsGenerate()

					if(src.created)return
					hugeRingStorage += src
					src.created = 1
					spawn()

						var/tmp/boostTotal=0
						src.level= rand(1, 30)
						//world<<"[src.level]"
						if(src.level<= 10)
							src.ringColor = pick ("Bronze", "Silver", "Iron")
						else if(src.level<= 20)
							src.ringColor = pick ("Bronze", "Gold", "Platinum", "Silver", "Iron")
						else
							src.ringColor = pick ("Bronze", "Gold", "Platinum", "Silver", "Iron", "Diamond", prob(1);"Legendary")

						src.description = "<b><font color = #FBFF77>[ringColor] ring lvl:[src.level]</font></b>: A [ringColor] ring with mystical powers. "
						src.name= "[ringColor] Ring lvl:[src.level]"
						src.boost1  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						src.boost2  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost2 == boost1)boost2= null
						src.boost3  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost3 == boost1 || boost3 == boost2)boost3= null
						src.boost4  = pick(prob(50); null, 1,2,3,4,5,6,7,8,9,10)
						if(boost4 == boost1 || boost4 == boost2 || boost4 == boost3 )boost4= null



						switch(src.ringColor)
							if("Bronze")
								src.boostAmount += rand(0,1)
								src.cost+=rand(35,50)
								src.icon_state= "[src.ringColor]"
							if("Iron")
								src.boostAmount +=rand(0,2)
								src.cost+=rand(50,100)
								src.icon_state= "[src.ringColor]"
							if("Silver")
								src.boostAmount +=rand(0,3)
								src.cost+=rand(100,200)
								src.icon_state= "[src.ringColor]"
							if("Platinum")
								src.boostAmount +=rand(1,4)
								src.cost+=rand(200,400)
								src.icon_state= "[src.ringColor]"
							if("Gold")
								src.boostAmount +=rand(1,7)
								src.cost+=rand(400, 600)
								src.icon_state= "[src.ringColor]"

							if("Diamond")
								src.boostAmount +=rand(2,10)
								src.cost+=rand(700,1000)
								src.icon_state= "[src.ringColor]"
							if("Legendary")
								src.boostAmount +=rand(5,20)
								src.cost+= rand(5000,9000)
								src.icon_state= "[src.ringColor]"

						if(src.level <= 5)
						//	world<<"<5"
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(1,2)
									src.description +=" <font color = red> AP+ [src.ap].</font>"
								if(2)
									src.attackBoost = rand(1,2)
									src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
								if(3)
									src.defenseBoost = rand(1,3)
									src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
								if(4)
									src.mpBoost = 1
									src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
								if(5)
									src.luckBoost = rand(1,2)
									src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

								if(6)
									src.hpBoost = rand(1,4)
									src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
								if(7)
									src.fireResistance = rand(1,3)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

								if(8)
									src.blizzardResistance = rand(1,3)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
								if(9)
									src.thunderResistance = rand(1,3)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
								if(10)
									src.weaponResistance = rand(1,3)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(1,2)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,2)
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,3)
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = 1
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(1,2)
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(1,4)
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(1,3)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(1,3)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(1,3)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(1,3)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"


						else if(src.level <= 10)
						//	world<<"<10"
							src.cost+=50
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(1,2)
									src.description +=" <font color = red> AP+ [src.ap]."
								if(2)
									src.attackBoost = rand(1,3)
									src.description +=" <font color = red> Attack+ [src.attackBoost]."
								if(3)
									src.defenseBoost = rand(1,4)
									src.description +=" <font color = red> Defense+ [src.defenseBoost]."
								if(4)
									src.mpBoost = rand(1,2)
									src.description +=" <font color = red> MP+ [src.mpBoost]."
								if(5)
									src.luckBoost = rand(1,3)
									src.description +=" <font color = red> Luck+ [src.luckBoost]."

								if(6)
									src.hpBoost = rand(1,5)
									src.description +=" <font color = red> HP+ [src.hpBoost]."
								if(7)
									src.fireResistance = rand(1,4)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

								if(8)
									src.blizzardResistance = rand(1,4)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
								if(9)
									src.thunderResistance = rand(1,4)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
								if(10)
									src.weaponResistance = rand(1,4)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(1,2)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(1,3)
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(1,4)
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(1,2)
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(1,3)
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(1,5)
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(1,4)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(1,4)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(1,4)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance = rand(1,4)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."




						else if(src.level <= 20)
						//	world<<"<20"
							src.cost+=500
							boostTotal++
							switch(boost1)
								if(1)
									src.ap= rand(2,3)
									src.description +=" <font color = red> AP+ [src.ap].</font>"
								if(2)
									src.attackBoost = rand(1,5)+ src.boostAmount
									src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
								if(3)
									src.defenseBoost = rand(1,8)+src.boostAmount
									src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
								if(4)
									src.mpBoost = rand(3,6)+src.boostAmount
									src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
								if(5)
									src.luckBoost = rand(2,9)+src.boostAmount
									src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

								if(6)
									src.hpBoost = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
								if(7)
									src.fireResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

								if(8)
									src.blizzardResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
								if(9)
									src.thunderResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
								if(10)
									src.weaponResistance = rand(2,10)+src.boostAmount
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"
							if(boost3)
								boostTotal++
								switch(boost3)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"

							if(boost4)
								boostTotal++
								switch(boost4)
									if(1)
										src.ap= rand(2,3)
										src.description +=" <font color = red> AP+ [src.ap].</font>"
									if(2)
										src.attackBoost = rand(1,5)+ src.boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost].</font>"
									if(3)
										src.defenseBoost = rand(1,8)+src.boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost].</font>"
									if(4)
										src.mpBoost = rand(3,6)+src.boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost].</font>"
									if(5)
										src.luckBoost = rand(2,9)+src.boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost].</font>"

									if(6)
										src.hpBoost = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost].</font>"
									if(7)
										src.fireResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance].</font>"

									if(8)
										src.blizzardResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance].</font>"
									if(9)
										src.thunderResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance].</font>"
									if(10)
										src.weaponResistance = rand(2,10)+src.boostAmount
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance].</font>"




						else if(src.level <= 30)
							src.cost+= 1000
							boostTotal++
						//	world<<"<30"
							switch(boost1)
								if(1)
									src.ap= rand(5,10)
									src.description +=" <font color = red> AP+ [src.ap]."
								if(2)
									src.attackBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Attack+ [src.attackBoost]."
								if(3)
									src.defenseBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Defense+ [src.defenseBoost]."
								if(4)
									src.mpBoost = rand(5,10)+boostAmount
									src.description +=" <font color = red> MP+ [src.mpBoost]."
								if(5)
									src.luckBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> Luck+ [src.luckBoost]."

								if(6)
									src.hpBoost = rand(5,20)+boostAmount
									src.description +=" <font color = red> HP+ [src.hpBoost]."
								if(7)
									src.fireResistance = rand(5,20)
									src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

								if(8)
									src.blizzardResistance = rand(5,20)
									src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
								if(9)
									src.thunderResistance = rand(5,20)
									src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
								if(10)
									src.weaponResistance =rand(5,20)
									src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."


							if(boost2)
								boostTotal++
								switch(boost2)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."


							if(boost3)
								boostTotal++
								switch(boost3)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."

							if(boost4)
								boostTotal++
								switch(boost4)
									if(1)
										src.ap= rand(5,10)
										src.description +=" <font color = red> AP+ [src.ap]."
									if(2)
										src.attackBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Attack+ [src.attackBoost]."
									if(3)
										src.defenseBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Defense+ [src.defenseBoost]."
									if(4)
										src.mpBoost = rand(5,10)+boostAmount
										src.description +=" <font color = red> MP+ [src.mpBoost]."
									if(5)
										src.luckBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> Luck+ [src.luckBoost]."

									if(6)
										src.hpBoost = rand(5,20)+boostAmount
										src.description +=" <font color = red> HP+ [src.hpBoost]."
									if(7)
										src.fireResistance = rand(5,20)
										src.description +=" <font color = red> Fire Res.+ [src.fireResistance]."

									if(8)
										src.blizzardResistance = rand(5,20)
										src.description +=" <font color = red> Blizzard Res.+ [src.blizzardResistance]."
									if(9)
										src.thunderResistance = rand(5,20)
										src.description +=" <font color = red> Thunder Res.+ [src.thunderResistance]."
									if(10)
										src.weaponResistance =rand(5,20)
										src.description +=" <font color = red> Weapon Res.+ [src.weaponResistance]."



						switch(boostTotal)
							if(2)
								src.cost+=50
							if(3)
								src.cost+=150
							if(4)
								src.cost+=200

						var/tmp/totalOfpoints=0



						totalOfpoints = (src.ap+ src.attackBoost+defenseBoost+mpBoost+luckBoost+hpBoost+fireResistance+blizzardResistance+thunderResistance+weaponResistance)
						if(totalOfpoints >= 5 && totalOfpoints <10)
							src.cost+=100
						else if(totalOfpoints >= 10 && totalOfpoints <15)
							src.cost+=200

						else if(totalOfpoints >= 15 && totalOfpoints <20)
							src.cost+=300
						else if(totalOfpoints >= 20 && totalOfpoints <25)
							src.cost+=400
						else if(totalOfpoints >= 25 && totalOfpoints <30)
							src.cost+=500
						else if(totalOfpoints >= 30)
							src.cost+=rand(600, 1000)

						src.description += "<font color=#FBFF77 > Value: [src.cost]</font>	"
						src.created = 1