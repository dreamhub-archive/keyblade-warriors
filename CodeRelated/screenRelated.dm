mob
	var
		tmp
			textActive=0// this is to check if the user already has a text overlay

//EnigmaticGallivanter's fade in and out simple demo
obj/HUD
	FadeIn
		layer=999
		icon='FadeIn.dmi'
		screen_loc="SOUTHWEST to NORTHEAST"//extends from the very bottom left corner of your screen, to the top right
	FadeOut
		layer=999
		icon='FadeOut.dmi'
		screen_loc="SOUTHWEST to NORTHEAST"

	FadeInWhite
		layer=999
		icon='FadeInWhite.dmi'
		screen_loc="SOUTHWEST to NORTHEAST"//extends from the very bottom left corner of your screen, to the top right
	FadeOutWhite
		layer=999
		icon='FadeOutWhite.dmi'
		screen_loc="SOUTHWEST to NORTHEAST"


mob/proc/UnFadeScreen() // This will be used to do a Fade-Out

	var/obj/HUD/FadeOut/f = new //creates HUD
	if(client)
		client.screen+=f // adds hud to screen
		sleep(30) //wait 3 seconds
		client.screen-=f // removes hud from screen
	.=..()

mob/proc/FadeScreen() //This is used for a Fade-In

	var/obj/HUD/FadeIn/f = new //creates HUD
	if(client)
		client.screen+=f // adds hud to screen
		sleep(30) //wait 3 seconds
		client.screen-=f // removes hud from screen

	.=..()
mob/proc/UnFadeScreenWhite() // This will be used to do a Fade-Out

	var/obj/HUD/FadeOutWhite/f = new //creates HUD
	if(client)
		client.screen+=f // adds hud to screen
		sleep(40) //wait 3 seconds
		client.screen-=f // removes hud from screen
	.=..()

mob/proc/FadeScreenWhite() //This is used for a Fade-In

	var/obj/HUD/FadeInWhite/f = new //creates HUD
	if(client)
		client.screen+=f // adds hud to screen
		sleep(40) //wait 3 seconds
		client.screen-=f // removes hud from screen

	.=..()
	/*for user screen text mostly - objs*/


obj
	Letters
		layer=8
		maptext_width=500
		maptext_height=500

		New(client/C,Text as text, var/location, var/color, var/size, var/sleepTime=90 )
			..()
			if(C)
				if(C.mob)
					for(var/obj/Letters/L in C.screen)del(L)
					maptext="<b><font face='bubble' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= location
					C.screen+=src
					sleep(sleepTime)
					if(C)
						C.screen-=src



	Letters2
		layer=9
		maptext_width=500
		maptext_height= 1000
		alpha=0
		New(client/C,Text as text, var/location, var/color, var/size, var/sleepTime=90 )
			..()
			if(C)
				if(C.mob)

					maptext="<b><font face='bubble' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= location
					C.screen+=src
					animate(src, alpha=255, time = 30, loop =1)
					sleep(sleepTime)
					animate(src, alpha=0, time = 30, loop =1)
					sleep(30)
					if(C)
						C.screen-=src


	mapAreaName
		layer=9
		maptext_width=500
		maptext_height= 1000
		alpha=0
		New(client/C,Text as text, var/location, var/color, var/size, var/sleepTime=90 )
			..()
			if(C)
				if(C.mob)
					maptext="<b><font face='Verdana' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= "22:-10,19"
					C.screen+=src
					animate(src, alpha=255, time = 30, loop =1)
					sleep(sleepTime)
					animate(src, alpha=0, time = 30, loop =1)
					sleep(30)
					if(C)
						C.screen-=src


	lvlUpOutput
		layer=9999
		maptext_width=335

		New(client/C,Text as text, var/location )
			if(C)
				if(C.mob)
					maptext="<b><font face='Bubble' color= #F5FFD1 >[Text]</font></b>"
					screen_loc= location
					C.screen+=src
					sleep(60)
					C.screen-=src
			..()

	cpuOutput
		layer=9
		maptext_width=335

		New(client/C,Text as text, var/location )
			for(var/obj/cpuOutput/O in C.screen)
				C.screen-=O
			maptext="<b><font style=\"color: #F5FFD1; background-color: #F5FFD1;font-size:12px; \">[Text]</font></b>"
			screen_loc= "10,20"
			C.screen += src

			..()
	testText
		layer=9
		maptext_width=335

		New(client/C,Text as text, var/location, var/color, var/size )
			for(var/obj/testText/L in C.screen)del(L)
			maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[Text]</font></b>"
			screen_loc = location
			C.screen += src
			..()

	newFadein
		screen_loc="SOUTHWEST to NORTHEAST"
		icon='newBlackFade.dmi'
		alpha=0
		layer=9999
		New(mob/User/U)
			..()
			if(U.client)
				if(U)
					U.client.screen+=src
					animate(src, alpha =255  ,time = 30, loop =1)
					sleep(50)
					animate(src, alpha =0  ,time =60, loop =1)
					spawn(70)
						if(U)
							U.client.screen-=src
							del src
	newFadeinWhite
		screen_loc="SOUTHWEST to NORTHEAST"
		icon='newWhiteFade.dmi'
		alpha=0
		layer=9999
		New(mob/User/U)
			..()
			if(U.client)
				if(U)
					U.client.screen+=src
					animate(src, alpha =255  ,time = 30, loop =1)
					sleep(50)
					animate(src, alpha =0  ,time = 40, loop =1)
					spawn(50)
						if(U)
							U.client.screen-=src
							del src


	timerCounter
		layer=9
		maptext_width=450
		var/time=0
		New(client/C, Text as text, var/location, var/color, var/size, var/variable)
			time=variable
			for(var/obj/timerCounter/Ac in C.screen)
				C.screen -= Ac

			maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[Text]: [time]s</font></b>"
			screen_loc= location
			C.screen+=src

			..()

			while(src)
				if(time== 240)color="red"
				maptext="<b>[Text]: <font face=\"Verdana\" size=[size] color=[color] >[time]s</font></b>"
				sleep(10)
				time++






	introLettersAnimation
		layer=9
		maptext_width=500
		maptext_height= 1000
		alpha=0
		New(client/C,Text as text, var/location, var/color, var/size, var/sleepTime=40 )
			..()
			if(C)
				if(C.mob)

					maptext="<b><font face='Verdana' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= location
					C.screen+=src
					animate(src, alpha=255, time = 5, loop =1)
					sleep(15)
					animate(src, alpha=0, pixel_x = rand(-40, 40), time = 20, loop =1)
					sleep(20)
					if(C)
						C.screen-=src


	npcText2
		layer=76
		maptext_width=190
		maptext_height=500
		screen_loc="19:30,1:-80"
		//icon='npcBubble2.dmi'
		New(mob/User/U, Text as text, var/location="15,10", var/sleepTime=90)
			..()
			if(U)
				screen_loc= location
				for(var/obj/npcText2/N in U.client.screen)
					if(N.screen_loc == src.screen_loc)
						U.client.screen -= N
						del(N)

				maptext="<b><font face=\"Verdana\" valign= top size=1 color=black > [Text]</font></b>"
				var/obj/textBubble2/T= new
				src.underlays += T
				var/matrix/Ma = matrix()
				Ma.Scale(0.1)
				animate(src, transform = Ma, alpha =0, time = 4, loop =1)
				U.client.screen+= src
				U<<sound('bbs menu.wav',volume=20)
				animate(src, transform = null, alpha =255, time = 2, loop =1)
				sleep(sleepTime)
				Ma.Scale(0)
				animate(src, alpha =0, time = 5, loop =1)
				sleep(10)
				U.client.screen-= src
				del(src)



	textBubble2
		icon='npcBubble2.dmi'
		pixel_y=406
		pixel_x=-5
		layer=76



/** here start the procs **/

mob
	proc
		onscreenText(client/m,Text as text, var/location, var/color, var/size, var/time )
			if(m.mob.textActive==1)return
			else
				spawn()
					new/obj/Letters(m, Text, location, color, size, time)

		onscreenNpcText(mob/m, Text as text, var/location, var/time )
			spawn()
				new/obj/npcText2(m, Text, location, time)

		lvlUpText(client/m,Text as text, var/location)
			spawn()

				new/obj/lvlUpOutput(m,Text, location)

		//cpuTest(client/m,Text as text, var/location)
		//	new/obj/cpuOutput(m,Text, location)



		forTesting(client/m,Text as text, var/location, var/color, var/size )
			spawn()
				new/obj/testText(m, Text, location, color, size)



		playerAlert(client/m,Text as text, var/location, var/color, var/size )
			spawn()
				new/obj/testText(m, Text, location, color, size)


		onscreenTextFadeIn(client/m,Text as text, var/location, var/color, var/size, var/time)
			spawn()
				new/obj/Letters2(m, Text, location, color, size, time)

		introText(client/m,Text as text, var/location, var/color, var/size, var/time)
			spawn()
				new/obj/introLettersAnimation(m, Text, location, color, size, time)

		newFadeInProc(mob/User/U)//new smooth fade in using animate

			new/obj/newFadein(U)

		newFadeInWhiteProc(mob/User/U)//new smooth fade in using animate

			new/obj/newFadeinWhite(U)

		timerCounter(client/m, Text as text, var/location, var/color, var/size, var/variable)
			spawn()
				new/obj/timerCounter(m, Text, location, color, size, variable)


		mapAreaName(client/m,Text as text, var/color, var/size, var/time)
			spawn()
				new/obj/mapAreaName(m, Text, color, size, time)


		announcement1(client/m,Text as text, var/color, var/size, var/time )
			if(m.mob.textActive==1)return
			else
				spawn()
					new/obj/announcement1(m, Text, color, size, time)


		announcement2(client/m,Text as text, var/color, var/size, var/time )
			if(m.mob.textActive==1)return
			else
				spawn()
					new/obj/announcement2(m, Text, color, size, time)

		announcement3(client/m,Text as text, var/color, var/size, var/time )
			spawn()
				new/obj/announcement3(m, Text, color, size, time)