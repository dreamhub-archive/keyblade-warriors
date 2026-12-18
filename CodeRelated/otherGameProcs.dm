var
	list
		announcements = new
obj
	announcementBackground
		layer=8
		icon= 'announcementBar.dmi'
		alpha=200
		New(var/screenY, var/color)
			..()
			if(color == 1)
				icon= 'announcementBar2.dmi'
				screen_loc= "6:-10,[screenY]:-10"
			else
				icon_state = "[color]"
				screen_loc= "6,[screenY]:-10"
	announcement1
		layer=81
		maptext_width=1000

		New(client/C,Text as text, var/color="yellow", var/size=4, var/sleepTime=600 )
			..()
			if(C)
				if(C.mob)
					for(var/obj/announcement1/L in C.screen)del(L)
					var/obj/announcementBackground/B = new(19, 1)
					maptext="<b><font align= center face='Bubble' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= "1,19"
					C.screen+=src
					C.screen += B
					C<<sound(pick('alert.wav'), volume = 20)
					sleep(sleepTime)
					if(C)
						for(var/obj/announcementBackground/L in C.screen)
							if(L.icon_state == "1")
								C.screen -= L
						C.screen -= B
						C.screen -= src


	announcement2
		layer=81
		maptext_width=1000

		New(client/C,Text as text, var/color="yellow", var/size=3, var/sleepTime=300 )
			..()
			if(C)
				if(C.mob)
					for(var/obj/announcement2/L in C.screen)del(L)
					var/obj/announcementBackground/B = new(18, 2)
					maptext="<b><font align= center face='Bubble' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= "1,18"
					C.screen+=src
					C.screen += B
					C<<sound(pick('alert.wav'), volume = 20)
					sleep(sleepTime)
					if(C)
						for(var/obj/announcementBackground/L in C.screen)
							if(L.icon_state == "2")
								C.screen -= L
						C.screen -= B
						C.screen -= src

	announcement3
		layer=81
		maptext_width=1000
		New(client/C,Text as text, var/color="yellow", var/size=3, var/sleepTime=300 )
			..()
			if(C)
				if(C.mob)
					for(var/obj/announcement3/L in C.screen)del(L)
					var/obj/announcementBackground/B = new(17, 3)
					maptext="<b><font align= center face='Bubble' size=[size] color=[color] >[Text]</font></b>"
					screen_loc= "1,17"
					C.screen+=src
					C.screen += B
					C<<sound(pick('alert.wav'), volume = 20)
					sleep(sleepTime)
					if(C)
						for(var/obj/announcementBackground/L in C.screen)
							if(L.icon_state == "3")
								C.screen -= L
						C.screen -= src
						for(var/obj/announcement3/L in C.screen)del(L)


world
	New()
		..()
		announcements.Add("By playing the current alpha version of KBW you are subject to losing your save file."
		,"Tip: A \"Big Body\" heartless is best approached in teams.", "Tip: Items sold at shops are sold for half its original price."
		,"Quests that can be repeated, will not be added to your completed quests.", "Tip: To lock-on to a target use your TAB key."
	  	,"Pressing the numbers 1,2,3 will open up your hud.", "Please report all bugs/glitches found, in the bugs section of the hub."
	  	,"Every 5 levels you will receive a new ability or magic spell depending on your class."
	  	,"If the chat bubble letters are displayed in red, you are speaking in the world chat."
	  	, "Players who cause trouble will be permanently banned."
	  	, "Post all requests in the game's hub."
	  	, "If you see Travylleb, you are welcome to slap him."
	  	,"If you see DGS Keelan, be sure to thank him for his work and help."
	  	,"Save points set your spawn point and replenish your HP and MP. Use them wisely.")


	/*	spawn()
			while(src)
				var/count = 0
				for(var/mob/C in world)
					if(C.client)
						count++
				src.status = "Players: [count]/20 "
				sleep(200)
*/
		announcementLoop()




	proc
		announcementLoop()
			for(var/mob/User/U in world)
				if(U.client && U.allowSave)
					U.announcement2(U.client, pick(announcements))

			sleep(rand(600,3000))
			//sleep(rand(1200, 3000))
			announcementLoop()
