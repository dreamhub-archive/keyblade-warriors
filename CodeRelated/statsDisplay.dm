obj
	userStats
		statsContainer
			icon='Status2.dmi'
			layer = 73
			screen_loc = "9,11"
			New(mob/User/U)
				..()
				if(U)
					for(var/obj/userStats/S in U.client.screen)
						U.client.screen -= S
					U.client.screen += src
					var/obj/userStats/statText/S1 = new()
					S1.maptext = "<b><font color =yellow>[U.attack]</b></font>"
					S1.screen_loc = "11,14:8"
					var/obj/userStats/statText/S2 = new()
					S2.maptext = "<b><font color =yellow>[U.maxMana]</b></font>"
					S2.screen_loc = "11,14:-8"
					var/obj/userStats/statText/S3 = new()
					S3.maptext = "<b><font color =yellow>[U.defense]</b></font>"
					S3.screen_loc = "11,13:7"
					var/obj/userStats/statText/S4 = new()
					S4.maptext = "<b><font color =yellow>[U.rank]</b></font>"
					S4.screen_loc = "11,13:-8"
					var/obj/userStats/statText/S5 = new()
					S5.maptext = "<b><font color =yellow>[U.currentExp]/[U.expNeeded]</b></font>"
					S5.screen_loc = "11:5,12:7"
					var/obj/userStats/statText/S6 = new()
					S6.maptext = "<b><font color =yellow>[U.criticalPercent]</b></font>"
					S6.screen_loc = "14:-5,14:8"
					var/obj/userStats/statText/S7 = new()
					S7.maptext ="<b><font color =yellow>[U.attack+U.attack]</b></font>"
					S7.screen_loc = "14:-5,14:-8"
					var/obj/userStats/statText/S8 = new()
					S8.maptext ="<b><font color =yellow>[U.firstDecision]</b></font>"
					S8.screen_loc = "13,13:7"
					U.client.screen += S1
					U.client.screen += S2
					U.client.screen += S3
					U.client.screen += S4
					U.client.screen += S5
					U.client.screen += S6
					U.client.screen += S7
					U.client.screen += S8

					new/obj/userStats/munnyBag(U)
					new/obj/userStats/munnyTotal(U)



		statText
			layer = 74
			maptext_width = 100
			maptext_height = 100

		munnyBag
			layer=99
			icon='Mpouch.dmi'
			screen_loc="26:7,7:10"
			alpha = 200
			New(mob/User/U)
				..()
				if(U)
					U.client.screen += src

		munnyTotal
			layer=99
			screen_loc="26:12,9:2"
			maptext_width = 100
			maptext_height = 100

			New(mob/User/U)
				..()
				if(U)
					maptext = "<b><font color = yellow size = 3 face ='bubble' align = center> [U.munny]G "
					U.client.screen += src
mob
	var
		tmp
			statsOpen = 0 // to check if the stat hud is already open

	verb
		openStats()
			if(src.statsOpen)
				src<<sound('BBs menu.wav',volume=20)
				src.statsOpen = 0
				for(var/obj/userStats/S in src.client.screen)
					src.client.screen -= S

			else
				src<<sound('BBs menu.wav',volume=20)
				src.statsOpen = 1
				new/obj/userStats/statsContainer(src)
