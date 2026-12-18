mob
	var
		list
			chatList[3]// that chat
			bubbleList[3]// to save the bubbles
		obj
			chatDisplay
		tmp
			inputOpen=0// this is to check if the input is open.
			worldChat=0  // this is to display the world output.

obj


	chatBubble
		layer=7

		pixel_y=-6
		var/size
		alpha = 110
		New(var/size)
			if(size=="tiny")
				src.icon='Tbubble.dmi'
				src.icon_state="bubble1"
				src.size="tiny"
				src.pixel_x=100


			else if(size=="small")
				src.icon='Sbubble.dmi'
				src.icon_state="bubble1"
				src.size="small"
				src.pixel_x=73

			else if(size=="medium")
				src.icon='Mbubble.dmi'
				src.icon_state="bubble1"
				src.size="medium"
				src.pixel_x=40

			else if(size=="big")
				src.icon='Bbubble.dmi'
				src.icon_state="bubble1"
				src.size="big"
				src.pixel_x=-10



			..()

	chatBox
		var/size
		layer=7
		maptext_width=300
		maptext_height=100
		pixel_x=-120
		pixel_y=71

		New(mob/User/U, Text as text)
			..()
			if(U)

				if(U.worldChat)
					if(lentext(Text) >= 500 )
						U.onscreenText(U.client,"Message is too long !","10,10", "Red", "2")
						return
					world<<"<font color=yellow>[U]:</font> [Text]" // if the user has the world chat open display his message to the world
					return
				if(lentext(Text) >= 70 )
					U.onscreenText(U.client,"Message is too long for say chat !","10,10", "Red", "2")
					return

				maptext="<b><font style=verdana align=center size=1 color=black > [Text] </font></b>"
				if(lentext(Text) < 14) // the old New() proc for the chatbox

					size="tiny"

					var/obj/chatBubble/B = new(src.size)


					//U.updateBubble(U, B)
					src.underlays+=B
					U.updateChat(U, src)


				else if(lentext(Text) >= 14 && lentext(Text) < 20)

					size="small"
					var/obj/chatBubble/B = new(src.size)

					//U.updateBubble(U, B)
					src.underlays+=B
					U.updateChat(U, src)


				else if(lentext(Text) >= 20 && lentext(Text) < 30)

					size="medium"
					var/obj/chatBubble/B = new(src.size)

					//U.updateBubble(U, B)
					src.underlays+=B
					U.updateChat(U, src)

				else if(lentext(Text) >= 30 && lentext(Text) < 70)

					size="big"
					var/obj/chatBubble/B = new(src.size)

					//U.updateBubble(U, B)
					src.underlays+=B
					U.updateChat(U, src)




	chatpoup
		chatName
			layer=9999
			maptext_width=335

			New(client/C,Text as text, var/location, var/color, var/size )
				..()
				if(C.mob)
					for(var/obj/Letters/L in C.screen)del(L)
					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[Text]</font></b>"
					screen_loc = location
					C.screen += src


		chatInputBox
			layer=9999
			icon='TextBubble.dmi'
			screen_loc = "8,2:13"
			New(client/C)
				..()
				if(C.mob)
					for(var/obj/chatpoup/chatInputBox/L in C.screen)del(L)

					C.screen += src

		enterToChat// the screen text that says press enter
			layer=97
			maptext_width=335
			maptext="<b><font face=\"Verdana\" size=1 color=white>press ENTER to chat</font></b>"
			screen_loc = "13,3:20"
			New(client/C)
				..()
				if(C.mob)
					for(var/obj/chatpoup/enterToChat/L in C.screen)del(L)

					C.screen += src

mob
	verb

		inputOpen()

			if(src.inputOpen == 0)
				for(var/obj/chatpoup/T in src.client.screen)
					src.client.screen -= T
				winset(src,"default.input1","is-visible=true; focus=true")
				src.inputOpen=1
				src.chatName(src.client,"[src]:","9:-10,5:-40", "white", "2")
				src.chatDisplay.icon = 'messageOpen.dmi'
				src.overlays += src.chatDisplay


			else
				winset(src,"default.input1","is-visible=false; focus=false")
				src.inputOpen=0
				for(var/obj/chatpoup/T in src.client.screen)
					src.client.screen -= T
				new/obj/chatpoup/enterToChat(src.client)

		inputSay(Text as text)
			if(src.inputOpen==1)
				if(Text)

					var/count=0
					for(var/i=1; i< length(Text); i++)

						if(text2ascii(Text, i ) == 32)
							count=0

						if(count==17)
							src.onscreenText(src.client,"Word is too long !","15,10", "Red", "2")
							return
						count++

					new/obj/chatBox(src, Text)

					winset(src,"default.input1","is-visible=false; focus=false")
					src.inputOpen=0
					for(var/obj/chatpoup/T in src.client.screen)
						src.client.screen -= T
					new/obj/chatpoup/enterToChat(src.client)
					view(src)<<sound('chatSound.wav',volume=20)
				else
					winset(src,"default.input1","is-visible=false; focus=false")
					src.inputOpen=0
					for(var/obj/chatpoup/T in src.client.screen)
						src.client.screen -= T
					new/obj/chatpoup/enterToChat(src.client)




	proc
		displayOutput()
			if(src.worldChat)
				src.worldChat = 0
				winset(src,"default.output1","is-visible=false; focus=false")
				for(var/obj/hudMeters/worldChatButton/Wb in src.client.screen)
					Wb.icon_state= "3"
			else
				src.worldChat = 1
				winset(src,"default.output1","is-visible=true; focus=true")
				for(var/obj/hudMeters/worldChatButton/Wb in src.client.screen)
					Wb.icon_state= "31"


		chatName(client/C,Text as text, var/location, var/color, var/size )
			spawn()
				new/obj/chatpoup/chatName(C, Text, location, color, size)
				//new/obj/chatpoup/chatInputBox(C)

		updateChat(mob/User/U, obj/chatBox/CB) // this is the new chat, with 1 bubbles.
			var/obj/chatBox/C

			for(C in U.chatList)
				U.overlays -= C
			U.chatList[1] = CB
			U.overlays += CB
			spawn(200)
				if(CB && U)
					U.overlays -= CB


	/*	updateChat(mob/User/U, obj/chatBox/CB) // this is the original chat, with 3 bubbles.
			var/obj/chatBox/C

			for(C in U.chatList)
				U.overlays -= C

			del(U.chatList[3])
			U.chatList[3] = U.chatList[2]
			U.chatList[2] = U.chatList[1]
			U.chatList[1] = CB

			var/obj/chatBox/second = U.chatList[2]
			var/obj/chatBox/third = U.chatList[3]


			U.overlays += CB

			if(second)
				var/obj/chatBubble/Underlay = new(second.size)
				Underlay.icon_state= "bubble2"
				second.underlays= null
				second.underlays += Underlay



				if(CB.size == "tiny")
					second.pixel_y= CB.pixel_y+40
					U.overlays += second


				else if(CB.size == "small")

					second.pixel_y= CB.pixel_y+60
					U.overlays += second

				else if(CB.size == "medium")

					second.pixel_y= CB.pixel_y+80
					U.overlays += second

				else if(CB.size == "big")

					second.pixel_y= CB.pixel_y+100
					U.overlays += second

				spawn(200)
					if(second && U)
						U.overlays -= second

			if(third)
				var/obj/chatBubble/Underlay = new(third.size)
				Underlay.icon_state= "bubble3"
				third.underlays= null
				third.underlays += Underlay

				if(second.size == "tiny")
					third.pixel_y= second.pixel_y+40
					U.overlays += third


				else if(second.size == "small")

					third.pixel_y= second.pixel_y+60
					U.overlays += third

				else if(second.size == "medium")

					third.pixel_y= second.pixel_y+80
					U.overlays += third

				else if(second.size == "big")

					third.pixel_y= second.pixel_y+100
					U.overlays += third

				spawn(200)
					if(third && U)
						U.overlays -= third


			spawn(200)
				if(CB && U)
					U.overlays -= CB
*/

/*			if(lentext(Text) < 20) // the old New() proc for the chatbox

				size="tiny"
				maptext_width=10
				maptext_height=50

				var/obj/chatBubble/B = new(src.size)


				//U.updateBubble(U, B)
				src.underlays+=B
				U.updateChat(U, src)


			else if(lentext(Text) >= 20 && lentext(Text) < 60)

				size="small"
				maptext_width=300
				maptext_height=20
				var/obj/chatBubble/B = new(src.size)

				//U.updateBubble(U, B)
				src.underlays+=B
				U.updateChat(U, src)


			else if(lentext(Text) >= 60 && lentext(Text) < 80)

				size="medium"
				maptext_width=152
				maptext_height=74
				var/obj/chatBubble/B = new(src.size)

				//U.updateBubble(U, B)
				src.underlays+=B
				U.updateChat(U, src)

			else if(lentext(Text) >= 80 && lentext(Text) < 115)

				size="big"
				maptext_width=152
				maptext_height=89
				pixel_x=-42
				var/obj/chatBubble/B = new(src.size)

				//U.updateBubble(U, B)
				src.underlays+=B
				U.updateChat(U, src)*/

