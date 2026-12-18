mob
	var
		tmp
			inParty = 0// 1 if player is in a party

			list

				allyList = new // list of players in your party.



obj
	partyInterface

		promptBox
			icon='promptBox.dmi'
			layer=981
			alpha=235
			New(mob/User/U)
				..()
				if(U)
					src.screen_loc="11,10"
					U.client.screen+=src
		promptText
			layer=981
			maptext_width= 300
			maptext_height = 100
			screen_loc= "11:20,12"
			New(mob/User/U, Text as text)
				..()
				if(U)
					maptext = "<b><font color =white face=bubble size = 2>[Text]</b>"
					U.client.screen += src
		yesButton
			icon='yesButton.dmi'
			icon_state= "yes"
			layer=982
			alpha=150
			screen_loc="13,10:20"
			var/clicked = 0
			var/mob/partyLeader = new
			New(mob/User/U, mob/L)
				..()
				if(U)
					src.partyLeader = L
					U.client.screen += src
			MouseEntered()
				alpha=255
				..()
			MouseExited()
				alpha= 150
				animate(src, transform= null, time = 3)
				..()
			Click()
				..()

				if(src)
					if(src.partyLeader.client)
						if(length(src.partyLeader.allyList) == 0)
							src.partyLeader.allyList += src.partyLeader
							src.partyLeader.allyList += usr
						usr.allyList = src.partyLeader.allyList

		noButton
			icon='yesButton.dmi'
			icon_state= "no"
			layer=982
			alpha=150
			screen_loc="18:-10,10:20"
			var/obj/container = new
			New(mob/User/U, obj/C, var/ok=0)
				..()
				if(U)
					if(ok)
						src.screen_loc = "15:10,10:20"
						src.icon_state = "ok"
					src.container = C
					U.client.screen+=src
			MouseEntered()
				alpha=255
				..()
			MouseExited()
				alpha= 150
				animate(src, transform= null, time = 3, loop=1)
				..()
			Click()
				..()
				if(src)
					if(usr)
						usr<<sound('select.wav',volume=20)
						for(var/obj/promptInterface/P in usr.client.screen)
							usr.client.screen -= P

mob
	proc
		partyYesNo(obj/I, Text as text)
			src<<sound('useMenu.wav',volume=20)
			new/obj/promptInterface/promptBox(src)
			new/obj/promptInterface/promptText(src, "[Text]")
			new/obj/promptInterface/yesButton(src, I)//yes button requiress the obj
			new/obj/promptInterface/noButton(src, I) // ^




		partyInvite(mob/M)
			if(M.client)
				if(M.inParty) src.onscreenText(src.client,"<b><font color= red>Player already in a party !","14,10", "#FF6666", "3")
				if(length(src.allyList) < 2)return

