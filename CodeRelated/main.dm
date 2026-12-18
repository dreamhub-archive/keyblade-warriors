/*

	These are simple defaults for your project.

 */



world
	fps = 40		// 25 frames per second
	icon_size = 32	// 32x32 icon size by default
	mob=/mob/User
//	view = 5		// show up to 6 tiles outward from center (13x13 view)
	hub = "Travylleb.KeybladeWarriors"
	hub_password = "PdRpeclWEu3LaUES"
	view="30x20"
	New()
		..()

	//	var/list/font_rsc = list('font/Bubble.ttf')
	//	if(font_rsc)world<<"k"
mob
	step_size=8

obj
	step_size=8

	eyeLocator // used to locate and move the "eye" of the user/ used in the twilight tower as of the writing of this

#define DEBUG

client
	perspective=EDGE_PERSPECTIVE

	mouse_pointer_icon='mouseCursor.dmi'
	Click()

		mouse_pointer_icon='mouseActiveCursor.dmi'
		spawn(3)
			if(usr.client)
				if(usr)
					mouse_pointer_icon='mouseCursor.dmi'
		if(usr.client)..()

	New()
		winset(src,"default","macro=;")
		..()

		winset(src,"default","is-maximized=true")
		winset(src,"default.input1","is-visible=false")
		winset(src,"default.output1","is-visible=false")
		world<<"<font color=green>[src] has logged in !"

	//actual logging starts here

		src.mob.loc=locate(60,61,23)
		var/image/E= image('squareLogo.dmi', src)
		E.loc=locate(57,62,23)
		E.alpha=0
		var/image/D = image('disneyLogo.dmi', src)
		D.pixel_x=10
		D.loc=locate(53,63,23)
		D.alpha=0
		src.mob<<D
		src.mob<<E
		src.mob.onscreenTextFadeIn(src,"Kingdom Hearts, Kingdom Hearts II, the Kingdom Hearts media and all respective logos, characters, artwork, stories, information, names, and other elements associated thereto are the sole and exclusive property of Square Enix Holdings Co., Ltd., The Walt Disney Company, as well as their subsidiaries and affiliated companies.<i> Keyblade Warriors</i> is in no way affiliated with or endorsed by Square Enix, Disney or any of their subsidiaries, employees or associates.  ","9,8","white",1,10)

		animate(E, time = 20, alpha=255,  loop =1)
		animate(D, time = 20, alpha=255,  loop =1)
		sleep(20)
		animate(D, time = 20, alpha=0,  loop =1)
		animate(E, time = 20, alpha=0,  loop =1)
		sleep(20)
		del(D)

		var/image/I = image('byondLogo.png', src)
		I.pixel_x=10
		I.loc=locate(58,62,23)
		I.alpha=0
		src.mob<<I
		animate(I, time = 10, alpha=255,  loop =1)
		sleep(10)
		animate(I, time = 10, alpha=0,  loop =1)
		sleep(10)
		del(I)
		sleep(5)
		var/image/I4 = image('rating.png', src)
		I4.pixel_x=10
		I4.loc=locate(58,59,23)
		I4.alpha=0
		src.mob<<I4
		animate(I4, time = 10, alpha=255,  loop =1)
		sleep(10)
		animate(I4, time = 10, alpha=0,  loop =1)
		sleep(10)
		del(I4)
		if(src)
			src.mob<<sound('prelude2.ogg',0,0,1,20)//channel 1 is all the music
			src.mob.FadeScreen()
			if(src)
				src.mob.ApplyClose(src.mob)
				new/obj/beginningScreen/fogTop(src.mob)
				new/obj/beginningScreen/fogBottom(src.mob)
				new/obj/beginningScreen/clickToBegin(src.mob)
				src.mob.loc=locate(46,51,24)
				src.mob.UnFadeScreen()
			//world<<"[src.mob.type]"




mob
	User
		Login()
			..()
			attackList+="attack"
			attackList+="jumpAttk"
			attackList+="spinAttk"
			src.client.screen =  null
			//attack=5000
			src.step_size=src.moveSpeed
			//level = 20
			//allowSave =1
			if(src.firstDecision == "sword")
				src.attack += 4
			else if(src.firstDecision == "shield")
				src.maxHP+=5
				src.defense += 3
				src.attackSpeed=25.0
			else if(src.firstDecision == "staff")
				src.maxHP-=3
				src.maxMana += 4
				src.attackSpeed=25.0
/*

///// FOR TESTING STARTS
		//src.loc=locate(46,51,24)//start screen
		//	src.loc=locate(37,59,13)
		//	src.loc=locate(53,31,22)//jiminy
		//	src.loc=locate(80,26,22)//void
		//	src.loc=locate(57,25,21)//room
		//	src.loc=locate(3,23,20)//rooms1
		//	src.loc=locate(73,97,20)//rooms3
		//	src.loc=locate(61,55,1)
			src.loc=locate(78,40,14)
		//	src.loc=locate(51,37,22)
		//	src.loc=locate(53,19,7)
		//	var/mob/Interactive/chatNPC/jiminyCricket/J2 = new
		//	var/mob/Interactive/chatNPC/mickey/J3 = new
		//	src.activeNPClist += J2
		//	src.activeNPClist += J3
		//	src.loc=locate(14,57,20)//rooms2
		//	src.loc=locate(32,38,3) // moogle
		//	src.loc=locate(97,68,3)
			src.ApplyHUD(src)
			src.updateHealthAndMagicBar(src)
			//src.updateEnemyHealthBar(src)
			src.cycleTargets(src)
			src.icon='UserMob.dmi'
			src.dir=NORTH
			src.frozen=0
			winset(src,"default","macro=\"macro\";")
			ApplyClose(src)
		//	src.loc=locate(53,19,7)// inside twilightmansion


/* FOR TESTING TOO
			//src<<sound('tronMusic.ogg',volume=50,repeat=1)
			src.ApplyHUD(src)
			updateHealthAndMagicBar(src)
			src.updateEnemyHealthBar(src)
			src.cycleTargets(src)
			src.icon='UserMob.dmi'


		//	src.loc=locate(26,49,9)// grid
		//	src.loc=locate(10,74,7)//basement
		//	src.loc=locate(56,89,7)// inside libray

		//	src.loc=locate(53,19,7)// inside twilightmansion
		//	src.loc=locate(61,55,1)
		//	src.loc=locate(41,49,2)// second map
			src.icon='UserMob.dmi'
			src.frozen=0

*/

			//src.density=0







/*	SHET FOR THE MAGIC SKILLS TO BE REORGANIZED LATER, the magic lists are located in commandsGUI*/

			var/obj/magic/fire/f =new()
			var/obj/magic/fira/f4 =new()
			var/obj/magic/firaga/f5 =new()
			var/obj/magic/fireRing/f2 =new()
			var/obj/magic/ifrit/f6 =new()
			var/obj/magic/blizzard/f3 =new()
			var/obj/magic/thunder/f7 =new()
			var/obj/magic/thundara/f8 =new()
			var/obj/magic/thundaga/f9 =new()
			var/obj/magic/goofyTornado/f10 =new()
			var/obj/magic/cure/f11 =new()
			src.magicInventory.Add(f)
			src.magicInventory.Add(f2)
			src.magicInventory.Add(f3)
			src.magicInventory.Add(f4)
			src.magicInventory.Add(f5)
			src.magicInventory.Add(f6)
			src.magicInventory.Add(f7)
			src.magicInventory.Add(f8)
			src.magicInventory.Add(f9)
			src.magicInventory.Add(f10)
			src.magicInventory.Add(f11)
			//src.magicSlots.[1]=f
		//	src.magicSlots.Add(f)
		//	src.magicSlots.Add(f)
		//	world<<"[src.magicSlots[1]]"

/* inventory testing*/


			var/obj/item/potions/potion/P = new()
			var/obj/item/potions/hiPotion/P2 = new()
			var/obj/item/potions/ether/P3 = new()
			var/obj/item/potions/elixer/P4 = new()
			var/obj/item/potions/megaPotion/P5 = new()
			var/obj/item/potions/tent/P6 = new()
			var/obj/item/potions/megaLixir/P7 = new()
			var/obj/item/potions/megaEther/P8 = new()
			var/obj/item/potions/prettyStone/P9 = new()

			var/obj/item/clothes/academyCoat/S1 = new()
			var/obj/item/clothes/org13Coat/S2 = new()
			var/obj/item/clothes/trousers/S3 = new()
			var/obj/item/clothes/shoulderPadL/S6 = new()
			var/obj/item/clothes/fakeKeyblade/S4 = new()
			var/obj/item/clothes/realKeyblade/S5 = new()
			var/obj/abilities/actionAbilitites/dodge/D2 = new()
			var/obj/abilities/actionAbilitites/block/D3 = new()
			var/obj/abilities/scan/D6= new()
			var/obj/abilities/rings/D4 = new()
			var/obj/abilities/rings/D5 = new()

			src.itemInventory.Add(P)
			src.itemInventory.Add(P2)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P)
			src.itemInventory.Add(P2)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P3)
			src.itemInventory.Add(P4)
			src.itemInventory.Add(P5)
			src.itemInventory.Add(P6)
			src.itemInventory.Add(P7)
			src.itemInventory.Add(P8)
			src.clothesInventory.Add(P9)
			src.clothesInventory.Add(S1)
			src.clothesInventory.Add(S2)
			src.clothesInventory.Add(S3)
			src.clothesInventory.Add(S6)
			src.keyBladeInventory.Add(S4)
			src.keyBladeInventory.Add(S5)
			src.abilitiesInventory.Add(D2)
			src.abilitiesInventory.Add(D3)
			src.ringsInventory.Add(D4)
			src.ringsInventory.Add(D5)
			src.abilitiesInventory.Add(D6)
			hugeClothesStorage -= S3

*/


/*for item commands testing*/
		//	var/obj/item/potions/ether/E =new()
		//	src.itemSlots[1]= E

client
	Del()
		if(src)
			world<<"<font color=red>[src] has logged out !"
			if(src.mob)
				if(src.mob.allowSave)
					src.SaveMob()
					del(src.mob)
		..()

mob
	User
		Logout()
			if(src)	del src

			..()




