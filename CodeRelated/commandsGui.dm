mob
	User

		var
			tmp
				commandSelected=1
				subCommand=0
				subCommandSelected=1
				subCommandName=""

	var
		list
			itemSlots[4]
			magicSlots[4]



obj
	commandGui
		icon='CommandsGui1.dmi'
		icon_state="1"
		layer=97
		screen_loc="2,1"

	magicSubCommandGui
		layer=97
		maptext_width = 100
		maptext_height= 100
		pixel_x=50
		pixel_y=10
		firstSpell
			screen_loc="7:13,4:10"

			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "magicMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S
					//world<<"[S]"

					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.magicSlots[1]]</font></b>"
					if(U.magicSlots[1] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 1 </font></b>"

		secondSpell
			screen_loc="7:13,3:10"

			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "magicMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S

					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.magicSlots[2]]</font></b>"
					if(U.magicSlots[2] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 2 </font></b>"

		thirdSpell
			screen_loc="7:13,2:10"

			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "magicMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S

					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.magicSlots[3]]</font></b>"
					if(U.magicSlots[3] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 3 </font></b>"


		fourthSpell
			screen_loc="7:13,1:10"

			New(mob/User/U, var/color="white", var/size=1)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "magicMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S

					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.magicSlots[4]]</font></b>"
					if(U.magicSlots[4] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 4 </font></b>"


	itemSubCommandGui
		layer=97
		maptext_width = 100
		maptext_height= 100
		pixel_x=50
		pixel_y=10

		firstItem
			screen_loc="7:13,4:10"
			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "itemMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S
					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.itemSlots[1]]</font></b>"
					if(U.itemSlots[1] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 1 </font></b>"



		secondItem
			screen_loc="7:13,3:10"
			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "itemMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S
					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.itemSlots[2]]</font></b>"
					if(U.itemSlots[2] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 2</font></b>"


		thirdItem
			screen_loc="7:13,2:10"
			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "itemMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S

					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.itemSlots[3]]</font></b>"
					if(U.itemSlots[3] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color] >Empty Slot 3</font></b>"


		fourthItem
			screen_loc="7:13,1:10"
			New(mob/User/U, var/color="white", var/size=1,)
				..()
				if(U)
					var/obj/S= new() // the submenu icon
					S.icon='subCommandGui.dmi'
					S.layer= 96
					S.icon_state = "itemMenu"
					S.pixel_x= -13
					S.pixel_y= -10
					src.underlays += S
					maptext="<b><font face=\"Verdana\" size=[size] color=[color] >[U.itemSlots[4]]</font></b>"
					if(U.itemSlots[4] == null)
						maptext="<b><font face=\"Verdana\" size=[size] color=[color]>Empty Slot 4</font></b>"


mob
	User

		verb

			backMenu()
				src<<sound('bbs back.wav',volume=20)
				if(src.subCommand==1)
					src.subCommandName=""
					src.subCommand=0
					for(var/obj/magicSubCommandGui/F in src.client.screen)
						src.client.screen -= F
					for(var/obj/itemSubCommandGui/F in src.client.screen)
						src.client.screen -= F
					src.commandSelected = 1
					updateGui(src)

			activateSelected()

				if(src.subCommand == 1)
					if(src.subCommandName == "magic")
						for(var/obj/empty/E in emptyObjs)
							if(E)
								E = src.magicSlots[src.subCommandSelected]

								if(E && src)
									src<<sound('magicSpell.wav',volume=10)
									E.use(src)

								else
									src<<sound('errorButton.wav',volume=10)
								break

					else if(src.subCommandName == "items")
						var/obj/item/potions/tempI = new
						tempI = src.itemSlots[src.subCommandSelected]

						if(tempI && src)

							tempI.use(src, src.itemSlots[src.subCommandSelected])
						else
							src<<sound('errorButton.wav',volume=10)

				else
					switch(src.commandSelected)
						if(1)
							src.meleeAttack()
						if(2)
							src.subCommand=1
							src.subCommandName = "magic"
							src.subCommandSelected=1
							src.createSubGui(src)



						if(3)
							src.subCommand=1
							src.subCommandName="items"
							src.subCommandSelected=1
							src.createSubGui(src)
						if(4)
							src<<sound('errorButton.wav',volume=10)

			navigateCommandUP()
				src<<sound('commandsTry.wav',volume=10)
				if(src.subCommand == 1 )
					if(src.subCommandSelected == 1)
						src.subCommandSelected=4
					else
						src.subCommandSelected--
					src.createSubGui(src)

				else
					if(src.commandSelected == 1)
						src.commandSelected=4
					else
						src.commandSelected--
					updateGui(src)

			navigateCommandDown()
				src<<sound('commandsTry.wav',volume=10)
				if(src.subCommand == 1 )
					if(src.subCommandSelected == 4)
						src.subCommandSelected=1
					else
						src.subCommandSelected++

					src.createSubGui(src)

				else
					if(src.commandSelected == 4)
						src.commandSelected=1
					else
						src.commandSelected++

					src.updateGui(src)

		proc

			updateGui(mob/User/U)
				for(var/obj/commandGui/G in U.client.screen)
					G.icon_state="[U.commandSelected]"

			createSubGui(mob/User/U)
				U<<sound('commandsTry.wav',volume=10)
				if(src.subCommandName == "magic")
					for(var/obj/magicSubCommandGui/F in U.client.screen)
						U.client.screen -= F
				else if(src.subCommandName == "items")
					for(var/obj/itemSubCommandGui/F in U.client.screen)
						U.client.screen -= F
				updateSubGui(U)



			updateSubGui(mob/User/U)

				if(U.subCommandName == "magic")
					var/obj/magicSubCommandGui/firstSpell/F = new(U)
					U.client.screen += F

					var/obj/magicSubCommandGui/secondSpell/S = new(U)
					U.client.screen += S

					var/obj/magicSubCommandGui/thirdSpell/T = new(U)
					U.client.screen += T

					var/obj/magicSubCommandGui/fourthSpell/Fs = new(U)
					U.client.screen += Fs

					switch(U.subCommandSelected)
						if(1)
							F.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.magicSlots[1]]</font></b>"
							F.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "magicMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							F.underlays += S1
							//world<<"hey"
							if(U.magicSlots[1] == null)
								F.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 1</font></b>"
							return
						if(2)
							S.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.magicSlots[2]]</font></b>"
							S.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "magicMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							S.underlays += S1
							if(U.magicSlots[2] == null)
								S.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 2</font></b>"
							return

						if(3)
							T.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.magicSlots[3]]</font></b>"
							T.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "magicMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							T.underlays += S1
							if(U.magicSlots[3] == null)
								T.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 3</font></b>"
							return

						if(4)
							Fs.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.magicSlots[4]]</font></b>"
							Fs.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "magicMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							Fs.underlays += S1
							if(U.magicSlots[4] == null)
								Fs.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 4</font></b>"
							return

				else if(U.subCommandName == "items")

					var/obj/itemSubCommandGui/firstItem/F = new(U)
					U.client.screen += F

					var/obj/itemSubCommandGui/secondItem/S = new(U)
					U.client.screen += S

					var/obj/itemSubCommandGui/thirdItem/T = new(U)
					U.client.screen += T

					var/obj/itemSubCommandGui/fourthItem/Fs = new(U)
					U.client.screen += Fs

					switch(U.subCommandSelected)
						if(1)
							F.maptext="<b><font  align = center  face=\"Verdana\" size=2 color=yellow >[U.itemSlots[1]]</font></b>"
							F.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "itemMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							F.underlays += S1
							//world<<"hey"
							if(U.itemSlots[1] == null)
								F.maptext="<b><font align = center  face=\"Verdana\" size=2 color=red >Empty Slot 1</font></b>"
							return
						if(2)
							S.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.itemSlots[2]]</font></b>"
							S.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "itemMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							S.underlays += S1
							if(U.itemSlots[2] == null)
								S.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 2</font></b>"

							return

						if(3)
							T.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.itemSlots[3]]</font></b>"
							T.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "itemMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							T.underlays += S1
							if(U.itemSlots[3] == null)
								T.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 3</font></b>"
							return

						if(4)

							Fs.maptext="<b><font align = center face=\"Verdana\" size=2 color=yellow >[U.itemSlots[4]]</font></b>"
							Fs.underlays = null
							var/obj/S1= new() // the submenu icon
							S1.icon='subCommandGui.dmi'
							S1.layer= 96
							S1.icon_state = "itemMenuA"
							S1.pixel_x= -5
							S1.pixel_y= -10
							Fs.underlays += S1
							if(U.itemSlots[4] == null)
								Fs.maptext="<b><font align = center face=\"Verdana\" size=2 color=red >Empty Slot 4</font></b>"
							return