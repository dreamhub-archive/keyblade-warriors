var
	list
		enemyHudList= new

obj
	hudMeters
		HealthBar
			icon='hp.dmi'
			icon_state="100"
			layer=97
			alpha = 200
			screen_loc="22,2"
		ManaBar
			icon='mpBAR.dmi'
			icon_state="100"
			layer=98
			alpha = 200
			screen_loc="22,2"

		expHud
			icon='expBar2.dmi'
			layer=99
			alpha = 200
			screen_loc="22,2"
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src


		enemyHealthBar
			icon='enemyHP.dmi'
			icon_state="100"
			layer=97

			screen_loc="28,17"
			New()
				alpha= 250
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				enemyHudList.Add(src)
		enemyName
			layer=97
			maptext_width = 100
			maptext_height = 100

			screen_loc="27:27,16"
			New()
				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				enemyHudList.Add(src)


		closeButton
			icon='closeButton.dmi'
			icon_state="1"
			screen_loc="28,20"
			layer= 99999
			mouse_over_pointer = 'mouseOverCursor.dmi'
			MouseEntered(src)
				icon_state= "12"
				..()
			MouseExited(src)
				icon_state= "1"
				..()

			Click()
				..()
				winset(usr, null, "command=.quit")
			//	del usr.client


		minimizeButton
			icon='closeButton.dmi'
			icon_state="2"
			screen_loc="29,20"
			layer= 99999
			mouse_over_pointer = 'mouseOverCursor.dmi'
			MouseEntered(src)
				icon_state= "22"
				..()
			MouseExited(src)
				icon_state= "2"
				..()
			Click()
				winset(usr, "default", "is-minimized= true")

				..()

		closeButton
			icon='closeButton.dmi'
			icon_state="1"
			screen_loc="28,20"
			layer= 99999
			mouse_over_pointer = 'mouseOverCursor.dmi'
			MouseEntered(src)
				icon_state= "12"
				..()
			MouseExited(src)
				icon_state= "1"
				..()

			Click()
				winset(usr, null, "command=.quit")
				del usr.client

				..()
		worldChatButton
			icon='closeButton.dmi'
			icon_state="3"
			screen_loc="27,20"
			layer= 99999
			alpha=200
			mouse_over_pointer = 'mouseOverCursor.dmi'
			MouseEntered(src)
				alpha=255
				..()
			MouseExited(src)
				alpha=200
				..()
			Click()
				usr<<sound('select.wav',volume=20)
				usr.displayOutput()
				..()
		pvpToggleButton
			icon='closeButton.dmi'
			icon_state="4"
			screen_loc="26,20"
			layer= 99999
			alpha=200
			mouse_over_pointer = 'mouseOverCursor.dmi'
			MouseEntered(src)
				alpha=255
				..()
			MouseExited(src)
				alpha=200
				..()
			Click()
				usr<<sound('select.wav',volume=20)
				..()
				usr.togglePvp()

		userLvl
			layer=99
			maptext_width=100
			New(mob/User/U)
				..()
				if(U)
					for(var/obj/hudMeters/userLvl/L in U.client.screen)
						del(L)
					screen_loc= "28:-23, 3:7"

					maptext="<b><font size=1 color=white>lvl:</font><font face=\"Verdana\" size=4  color=#FBFF77>[U.level]</font></b>"
					U.client.screen += src


		userName
			layer=6
			pixel_x=-70
			pixel_y=52
			maptext_width= 200
			New(mob/User/U)
				..()
				if(U)
					maptext="<b><font face=\"Verdana\" align=center size=2  color=white>[U]</font></b>"
					U.overlays += src
					U.uselessOverlays += src







obj
	stats
		stats1
			icon='Status.dmi'
			icon_state="All"
			layer=97
			screen_loc="1,10"
		userStats
			icon='Status2.dmi'
			layer=97
			screen_loc="15,14"
		stats3
			icon='Status3.dmi'
			layer=97
			screen_loc="1,2"

		attackStat
			screen_loc="17,17"
			layer=99
			New(mob/User/U)


				maptext="<font style=\"color: #ff0000; background-color: #ff0000;font-size:3px; \">[U.attack]</font>"
				U.client.screen+=src
				..()






mob
	proc
		delHUD(mob/User/U)
			for(var/obj/hudMeters/userName/H in U.overlays)
				U.overlays -=H
			for(var/obj/hudMeters/H in U.client.screen)
				U.client.screen-=H

			for(var/obj/chatpoup/H in U.client.screen)
				U.client.screen-=H
			for(var/obj/commandGui/H in U.client.screen)
				U.client.screen-=H





		ApplyHUD(mob/User/U)//apppppppppppppppppppppppppppppppppppppppppppplying the simple stuff, name, shadow, healbar...etc.

			new/obj/chatpoup/enterToChat(U.client)
			new/obj/hudMeters/userLvl(U)
			new/obj/hudMeters/userName(U)
			new/obj/hudMeters/expHud(U)

			new/obj/shadow(U)
			var/obj/hudMeters/HealthBar/A = new
			U.client.screen += A
			var/obj/hudMeters/ManaBar/ManaBar = new
			U.client.screen += ManaBar
			var/obj/commandGui/Gui = new
			U.client.screen += Gui
			//var/obj/stats/stats1/S1 = new
			//var/obj/stats/UserStats/S2 = new
			//var/obj/stats/stats3/S3 = new
			var/obj/hudMeters/worldChatButton/Wb = new
			if(U.firstDecision)
				U.client.screen += Wb

			var/obj/hudMeters/pvpToggleButton/Tb = new
			if(U.firstDecision)
				U.client.screen += Tb

		ApplyClose(mob/User/U)

			var/obj/hudMeters/closeButton/Cb = new
			U.client.screen += Cb

			var/obj/hudMeters/minimizeButton/Mb = new
			U.client.screen += Mb


			//U.client.screen += S1
			//U.client.screen += S2
			//U.client.screen += S3


		updateHealthAndMagicBar(mob/User/U)
			if(U.client)
				if(U)

					var/percent=round(U.currentHP/U.maxHP*100,10)
					if(percent>100) percent=100
					if(percent<0) percent=0
					for(var/obj/hudMeters/HealthBar/l in U.client.screen)
						l.icon_state=num2text(percent)

					var/percent2=round(U.currentMana/U.maxMana*100,10)
					if(percent2>100) percent2=100
					if(percent2<0) percent2=0
					for(var/obj/hudMeters/ManaBar/l in U.client.screen)
						l.icon_state=num2text(percent2)

					var/percent3=round(U.currentExp/U.expNeeded*100,10)
					if(percent3>100) percent3=100
					if(percent3<0) percent3=0
					for(var/obj/hudMeters/expHud/l in U.client.screen)
						l.icon_state=num2text(percent3)


					spawn(3)
						src.updateHealthAndMagicBar(U)

		updateScreenStats(mob/User/U)
			new/obj/stats/attackStat(U)
