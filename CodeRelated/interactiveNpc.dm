turf
	eDisplayMob /// rarely used anymore, old method.
//	layer=8
		Entered(mob/User/U)
			..()
			var/tmp/image/I = image('interactionE.dmi', U)
			I.pixel_y = 50
			I.pixel_x= 26
			I.layer= 71
			for(var/mob/Interactive/S in view(1,U))
				if(S.name=="Goofy")
					I.pixel_y = 70
					I.pixel_x= 26

				I.loc=S.loc
				U<<I
			while(get_dist(U,src) < 3)
				sleep(2)
			if(U)
				for(var/image/S in U.client.images)
					U.client.images-=S
					del(S)

	DisplayJiminy
		var/firstTime=0
		Entered(mob/User/U)
			..()
			if(firstTime == 0)
				for(var/turf/DisplayJiminy/D in view(U))
					D.firstTime=1
				var/mob/Interactive/chatNPC/jiminyCricket/J= new(53,34,22)





				var/tmp/image/I = image('interactionE.dmi', U)
				I.pixel_y = 40
				I.pixel_x= 10
				I.layer= 71


				I.loc=J.loc
				U<<I

				while(get_dist(U,src) < 3)
					sleep(10)

				if(U)
					for(var/image/S in U.client.images)
						U.client.images-=S
						del(S)



			else


				var/tmp/image/I = image('interactionE.dmi', U)
				I.pixel_y = 40
				I.pixel_x= 10
				I.layer= 71
				for(var/mob/Interactive/S in view(1,U))

					I.loc=S.loc
					U<<I
				while(get_dist(U,src) < 3)
					sleep(10)

				for(var/image/S in U.client.images)
					U.client.images-=S
					del(S)


mob
	var
		list
			currentQuests= new //the list of current quest objs, i put it here because npcs will also use it to store the quests they have available
			completedQuests= new //the list of quests you have completed

	User
		var
			mob
				list
					activeNPClist= new// the list of pncs the user has talked to
			tmp
				interacting=0 // to check if the player is interacting already. not used yet

				mob
					lastNPC = new
obj
	popUp
		layer=76
		npcText
			maptext_width=190
			maptext_height=500
			screen_loc="19:30,1:-80"


			New(mob/User/U, Text as text, mob/Interactive/M)
				..()
				if(U)
					//world<<"blah2"
					for(var/obj/popUp/NT in U.client.screen)
						if(NT)
							U.client.screen-= NT


					maptext="<b><font face=\"Verdana\" valign= top size=1 color=black > [Text]</font></b>"
					var/obj/popUp/textBubble/T= new
					var/obj/popUp/npcPortraits/P= new(M)
					var/obj/popUp/eButton/E= new()
					src.underlays += T
					src.overlays += P
					src.overlays += E

					var/matrix/Ma = matrix()
					Ma.Scale(0.1)
					animate(src, transform = Ma, alpha =0, time = 4, loop =1)

					U.client.screen+= src

					animate(src, transform = null, alpha =255, time = 2, loop =1)


		eButton
			icon='interactionE.dmi'
			icon_state="animated"
			pixel_y=406
			pixel_x=164

		textBubble
			icon='npcBubble.dmi'
			pixel_y=406
			pixel_x=-5

		npcPortraits
			pixel_y=430
			pixel_x=-68

			icon='npcPortraits.dmi'
			New(mob/Interactive/M)
				..()
				if(M)
					icon_state="[M.name]"

mob

	Interactive
		var
			questDescription// the description of the quest assigned

		//	maxLines=10// total lines the character has ima make the most at 10 right now, this is INCLUDNIG THE "lastLine"
			currentLine=0// the current line on the screen
			list
				dialogue= new

			lastLine // last line is used in quests
		proc
			interactNPC(mob/User/U)
				//world<<"fock3"


		chatNPC
			density= 1
			interactNPC(mob/User/U)
				//world<<"fock3"
				var/tmp/check=0
				var/mob/Interactive/F = new src.type

				if(length(U.activeNPClist) == 0)
					//world<<"[U]"
					U.activeNPClist += F
				else
					for(var/mob/Interactive/J  in U.activeNPClist )
						if(J.type == src.type)
							check=1

					if(check==0)
						U.activeNPClist += F
					//	world<<"[F]"

				for(var/mob/Interactive/J in U.activeNPClist)

					if(J.type == F.type)
					//	world<<"[F]"
						U.frozen=1
						U.interacting=1
						if(J.type== U.lastNPC.type)
							if(J.currentLine == length(J.dialogue))
								U<<sound('bbs menu.wav',volume=20)
								new/obj/popUp/npcText(U, F.dialogue[length((J.dialogue))], src)
								J.currentLine--
								return
						else
							J.currentLine=0
						J.currentLine++
						U.lastNPC = J

						for(var/i=1; i<=length(J.dialogue); i++  )
						//	world<<"[J.dialogue[i]]"
						//	new/obj/popUp/npcText(U, J.dialogue[i], src)
							if(i == J.currentLine)
								U<<sound('bbs menu.wav',volume=20)

								new/obj/popUp/npcText(U, J.dialogue[i], src)



							if(J.currentLine == length(J.dialogue))
								for(var/obj/popUp/NT in U.client.screen)
									U.client.screen-= NT
								U.interacting=0
								U.frozen=0

						break


			jiminyCricket
				name="Jiminy"
				icon='jiminy.dmi'
				bound_y=20
				bound_x=20
				bound_width=14


				interactNPC(mob/User/U)
					//world<<"fock"

					..()
				New(var/locationX, locationY, locationZ)
					..()
					src.dialogue+= "Hello ! I'm Jiminy Cricket, and you're here because you want to get into the <font color=white>Keyblade Academy</font>, Am I right?"
					src.dialogue+="<font size =1>Jiminy</font>: You're here because you want to join <font color=red>The Keyblade Academy</font>, am I right ? "
					src.dialogue+="<font size =1>Jiminy</font>: Well it's not that easy, not just anyone gets in.  As you may already know, The Academy is only open to the purest of hearts.</font>"
					src.dialogue+="<font size =1>Jiminy</font>: Before you join, you have to pass <font color=red>three rigorous tests</font>. Luckily for you, that's why I'm here ! I'll be your personal guide."
					src.dialogue+="<font size =1>Jiminy</font>: You'll see what I mean in a bit. So let's get started ! <font color=red>Proceed to the right</font>."

					src.dialogue+= "I'll be waiting here."

				//	world<<"fock"
					var/matrix/Ma = matrix()
					Ma.Scale(0.1)
					animate(src, transform = Ma, pixel_y=0, alpha =0, time = 2, loop =1)
					src.loc=locate(locationX, locationY, locationZ)
					spawn()
						var/count=0
						for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y, src.z,13,7)

								count++
								if(count==20)break

					animate(src, transform = null, alpha =255, pixel_y=0, time = 5, loop =1, easing= SINE_EASING)

			mickey
				name="Mickey"
				icon='AcademyNpc.dmi'
				icon_state="mickey"
				bound_x=31
				bound_y=16
				bound_width=26
				bound_height=40
				New()
					..()
					src.dialogue+="<font size =1><Mickey color=red>???</font>: Hiya! I'm <font color=red>Mickey</font>.  "
					src.dialogue+="<font size =1>Mickey</font>: I'm the head professor of the <font color=red>Valor School</font> at The Academy. "

					src.dialogue+="<font size =1>Mickey</font>: To the right we have set up a series of <font color=red>simulation rooms</font>. You will encounter several <font color=red>enemies</font> in there."
					src.dialogue+="<font size =1>Mickey</font>: Of course, none of these enemies you will face are real. We wouldn't put you in any serious danger ! "
					src.dialogue+="<font size =1>Mickey</font>: However, they are still dangerous and if you're not careful you will get hurt ! "
					src.dialogue+="<font size =1>Mickey</font>: Here is your first Keyblade, it's nothing like the real one, but it'll do for now. "
					src.dialogue+="<font size =1>Mickey</font>: We will be watching every move you make and taking notes. Good luck !"

					src.dialogue+= "<font size =1>Mickey</font>: Make sure you have all your slots properly equipped !"
				interactNPC(mob/User/U)
					..()

			goofy
				name="Goofy"
				icon='AcademyNpc.dmi'
				icon_state="goofy"

				bound_x=31
				bound_y=33
				bound_width=26
				bound_height=40
				New()
					..()
					src.dialogue+="<font size =1><font color=red>???</font>: Ua-Hyuck ! Name's <font color=red>Goofy</font> !  "
					src.dialogue+="<font size =1>Goofy</font>: I'm the head professor of the <font color=#30802E>Guardian School</font> at The Academy. "
					src.dialogue+="<font size =1>Goofy</font>: This year's arriving students look very promising !"

			donald
				name="Donald"
				icon='AcademyNpc.dmi'
				icon_state="donald"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				New()
					..()
					src.dialogue+="<font size =1><font color=red>???</font>: Donald's the name. Professor of the <font color=blue>Wisdom School</font> !  "
					src.dialogue+="<font size =1>Donald</font>: If you think it'll be get any easier from here on, you got another thing coming ! "
					src.dialogue+="<font size =1>Donald</font>: If you want to learn everything there is about magic, I am your duck."



			yensid

				name="Yensid"
				icon='AcademyNpc.dmi'
				icon_state="yensid"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				pixel_x=-5
				New(var/locationX, locationY, locationZ)
					..()

				//	world<<"fock"
					var/matrix/Ma = matrix()
					Ma.Scale(0.1)
					animate(src, transform = Ma, pixel_y=0, alpha =0, time = 2, loop =1)
					src.loc=locate(locationX, locationY, locationZ)
					spawn()
						var/count=0
						for(var/obj/effects/dustEffect/P in specialEffectsParticlesList)
							if(P)
								P.activate(src.x,src.y, src.z,13,7)

								count++
								if(count==15)break

					animate(src, transform = null, alpha =255, pixel_y=0, time = 50, loop =1)

			oldMan
				name="Old Man"
				icon='twilightTown.dmi'
				icon_state = "1"
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				New()
					..()
					src.dialogue+="<font size =1><font color=red>Old Man</font>: (Heavy Breathing) A Heart.. A warrior.. A Blade.. (Quiet grumbling)  "
					src.dialogue+="<font size =1><font color=red>Old Man</font>: Hello there! I feel your heart, it reminds me of a strong warrior! (Coughing) Keep getting stronger! "
					src.dialogue+="<font size =1><font color=red>Old Man</font>: I used to be a warrior like you... Before I took a Keyblade to the knee. "


			oldMan2
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="???"
				icon='twilightTown.dmi'
				icon_state = "2"
				New()
					..()
					src.dialogue+="<font size =1><font color=red>Young Man</font>: I wanted to become a Keyblade warrior when I was younger, but an Old Man told me about my heart not being worthy, who knows huh. "
					src.dialogue+="<font size =1><font color=red>Young Man</font>: You're not from around here are you.  "
			oldMan3
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="???"
				icon='twilightTown.dmi'
				icon_state = "3"
				New()
					..()
					src.dialogue+="<font size =1><font color=red>???</font>: It's always busy in town. New warriors fighting to get stronger, you shouldn't be wasting your time with me! "
					src.dialogue+="<font size =1><font color=red>???</font>: ...  "

			oldMan4
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="???"
				icon='twilightTown.dmi'
				icon_state = "4"
				New()
					..()
					src.dialogue+="<font size =1> You can always find rewarding jobs here !  "

			oldMan5
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Olette"
				icon='twilightTown.dmi'
				icon_state = "5"
				New()
					..()
					src.dialogue+="<font size =1> Hiya !  "
					src.dialogue+="<font size =1> Is it just me or is there a dark presence around?  "

			oldMan6
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Pence"
				icon='twilightTown.dmi'
				icon_state = "6"
				New()
					..()
					src.dialogue+= "<font size =1> Hey, I heard there's a group called 'organization 13', I wonder what they want? "
					src.dialogue+= "<font size =1> Say, where can I get myself one of those? "

			oldMan7
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Hayner"
				icon='twilightTown.dmi'
				icon_state = "7"
				New()
					..()
					src.dialogue+= "<font size =1> Keyblade Warrior.. Hmph..  "


			academyStudent1
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Terry"
				icon='Academy.dmi'
				icon_state = "Terry"
				New()
					..()
					src.dialogue+= "<font size =1> Hey! If you're here to attend The Academy...  "
					src.dialogue+= "<font size =1> You will find it if you keep heading west from here. "
					src.dialogue+= "<font size =1> Good luck! You will need it, some of the students are very competitive and they dont like new students. "
			academyStudent2
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Jared"
				icon='Academy.dmi'
				icon_state = "Jared"
				New()
					..()
					src.dialogue+= "<font size =1> I see you checking out my jacket.  "
					src.dialogue+= "<font size =1> You get it once you achieve the rank of Apprentice, in The Academy. "
			academyStudent3
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Twi"
				icon='Academy.dmi'
				icon_state = "Twi"
				New()
					..()
					src.dialogue+= "<font size =1> Us Valor students are obviously much more superior than the rest.  "
					src.dialogue+= "<font size =1> The professors say for a successful team you need at least one student from every Class... "
					src.dialogue+= "<font size =1> I say that's balogne, you just need a team full of Valor students(Smirks). "
			academyStudent4
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Luiz"
				icon='Academy.dmi'
				icon_state = "luiz"
				New()
					..()
					src.dialogue+= "<font size =1> Hey so you're new around here...  "
					src.dialogue+= "<font size =1> Some of the older students are very rough on the new ones. We all went through that.  "
					src.dialogue+= "<font size =1> But let me tell you now, the key to succeeding here is teamwork. "
			academyStudent5
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Jacob"
				icon='Academy.dmi'
				icon_state = "Jacob"
				New()
					..()
					src.dialogue+= "<font size =1> Ugh, not another one... The Academy accepts just anyone now adays.  "
					src.dialogue+= "<font size =1> It used to be different, you had to be top of the class like me to make it here. "
					src.dialogue+= "<font size =1> Now The Academy is full of little dweebs like you...(Looks away) "
			academyStudent6
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Ki"
				icon='Academy.dmi'
				icon_state = "Ki"
				New()
					..()
					src.dialogue+= "<font size =1> Hey there ! Welcome to the Real Academy...  "
					src.dialogue+= "<font size =1> This place is protected by a powerful wizard, the heartless don't even know it exists ! "
					src.dialogue+= "<font size =1> The Fake Academy is used as a decoy to keep the real one from any danger. "

			academyStudent7
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Shavonta"
				icon='Academy.dmi'
				icon_state = "Shavonta"
				New()
					..()
					src.dialogue+= "<font size =1> I don't have anything to say to you.  "

			academyStudent8
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Jasmine"
				icon='Academy.dmi'
				icon_state = "Jasmine"
				New()
					..()
					src.dialogue+= "<font size =1> Hey! Can I tell you a secret...   "
					src.dialogue+= "<font size =1> I heard some of the professors talking about a dark presence drawing near... "
					src.dialogue+= "<font size =1> They said something about a world near us being engulfed in it. "
					src.dialogue+= "<font size =1> I guess that's why there's so many new students now. "

			goatNigga
				bound_x=16
				bound_y=20
				bound_height=27
				bound_width=31
				name="Phil"
				icon='YesGoat.dmi'
				New()
					..()
					src.dialogue+= "<font size =1>Pay attention kid.  "

		quest
			interactNPC(mob/User/U)
				//world<<"[src]"

				var/tmp/check2 = 0
				var/mob/Interactive/F = new src.type
				if(length(U.activeNPClist) == 0)

					U.activeNPClist += F
					//	return
				else
					var/tmp/check = 0
					for(var/mob/Interactive/J  in U.activeNPClist )
						if(J.type == src.type)
							check=1

					if(check==0)
						U.activeNPClist += F

				for(var/obj/quests/Quest in U.currentQuests)
					if(Quest.npcAssigned.name == src.name)
						check2 = 1
						U.frozen=1
						U.interacting=1
						if(Quest.status == 1) // if the quest is completed
							U.currentQuests -= Quest
							if(Quest.repeat == 0)
								U.completedQuests += Quest
							new/obj/popUp/npcText(U, src.lastLine, src)
							U.displayCompletedQuest(U, Quest)
							return
						if(Quest.currentLine == length(Quest.dialogue))
						//	world<<"hey"
							U<<sound('bbs menu.wav',volume=20)
							new/obj/popUp/npcText(U, Quest.dialogue[length((Quest.dialogue))], src)
							Quest.currentLine--
						else
							Quest.currentLine++
							U.lastNPC = src

							for(var/i=1; i<=length(Quest.dialogue); i++  )
							//	world<<"[Q.dialogue[i]]"
							//	new/obj/popUp/npcText(U, J.dialogue[i], src)
								if(i == Quest.currentLine)
									U<<sound('bbs menu.wav',volume=20)

									new/obj/popUp/npcText(U, Quest.dialogue[i], src)



									if(Quest.currentLine == length(Quest.dialogue))
										for(var/obj/popUp/NT in U.client.screen)
											U.client.screen-= NT
										U.interacting=0
										U.frozen=0
						return

				if(check2 == 0)
					var/obj/quests/Q = new
					var/obj/quests/Copy =   src.currentQuests[rand(1, length(src.currentQuests))]
					Q= Copy.Copy()

				//	world<<"[Q.enemyCurrentAmount]"
					if(Q in U.completedQuests)
						if(Q.npcAssigned.name == src.name)
							for(var/obj/popUp/npcText/N in U.client.screen)
								if(N)
								//	world<<"YO"
									U.client.screen -= N
									U.interacting=0
									U.frozen=0
									return

							U.interacting=1
							U.frozen=1
							new/obj/popUp/npcText(U, src.lastLine, src)
							return

					for(var/obj/popUp/npcText/N in U.client.screen)
						if(N)
						//	world<<"YO"
							U.client.screen -= N
							U.interacting=0
							U.frozen=0
							return


					if(Q.repeat == 0)
						for(var/obj/quests/Quest in U.completedQuests)
							if(Q.type == Quest.type)
								if(Quest.npcAssigned.name == src.name)
									U.interacting=1
									U.frozen=1
									new/obj/popUp/npcText(U, src.lastLine, src)
									return
					U.currentQuests += Q
					U.displayNewQuest(U, Q) // this proc is located in questHandling.dm
					Q.currentLine = 0
					Q.currentLine++
					U.lastNPC = src
					U.interacting=1
					U.frozen=1

					for(var/i=1; i<= length(Q.dialogue); i++ )
						if(i == Q.currentLine)
							U<<sound('bbs menu.wav',volume=20)
							new/obj/popUp/npcText(U, Q.dialogue[i], src)
							if(Q.currentLine == length(Q.dialogue))
								for(var/obj/popUp/NT in U.client.screen)
									U.client.screen-= NT
								U.interacting=0
								U.frozen=0


			candyLady
				name="Candy Lady"
				New()
					..()
					var/questDesc
					var/mob/Enemy/small/melee/lvl1HeartLess/S = new
					var/obj/item/potions/potion/P = new


					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: Hello there I see you're one of those academy students... </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: I understand you students have to prove yourself before you can advance in The Academy. "
					//status = 1
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: Well, I have just the task for you. There have been several sightings of Heartless..."
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: They say some of them have been showing up in the Woods, around that creepy mansion.  "
					src.dialogue+= "<font face='Bubble' color=red size =1>[src.name]</font>: See if you can take care of this problem for us. Good luck !  "
					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Find and kill 15 [S.name] enemies "
					lastLine = "<font size =1> Thank you for your help ! I see you have a great future ahead. Come back any time ! "

					var/obj/quests/killEnemy/Quest= new(src,15, S, P, 4, 50,questDesc)
					src.currentQuests += Quest


			donald
				name="Donald"
				icon='AcademyNpc.dmi'
				icon_state="donald"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				New()
					..()
					var/questDesc
					var/mob/Enemy/boss/harmonyBossLvl15/S = new
					var/obj/magic/cure/C = new



					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: It looks like you're actually shaping up to be a decent warrior... </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: I have a very important magic spell to teach you. However, I don't think you're strong enough for it."
					//status = 1
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: If you are able to take down the boss of magic enemies... The Harmony Boss. I will reconsider and teach you this spell."
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: We have a specialized room here in The Academy that holds all sorts of heartless. Maybe you'll find one there. "
					questDesc= "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat the Harmony Boss."
					lastLine = "<font size =1> What?!! You did it !? Aww phooey (Taps his wand twice). You will now be able to heal yourself and allies."

					var/obj/quests/killEnemy/Quest= new(src,1, S, C, 40, 200,questDesc,0)
					src.currentQuests += Quest


				interactNPC(mob/User/U)
					if(U.level >=10)
						if(U.rank == "Student")
							for(var/obj/quests/Quest in U.completedQuests)
								if(Quest.npcAssigned.name == src.name)
									U.rank = "Apprentice"
									U.dialogueOk(U, "<font color = white align = center> You have made the rank of <font color = green>Apprentice</font> ! ") // located in characterCreation


						..()

					else
						U.onscreenNpcText(U,"\"Come back when you're at least level 10.\"- Donald","10,1", 70)


			goofy
				name="Goofy"
				icon='AcademyNpc.dmi'
				icon_state="goofy"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				New()
					..()
					var/questDesc
					var/mob/Enemy/boss/darkBallBoss/S = new
					var/obj/magic/goofyTornado/C = new


					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: Hi there ! I'm Goofy, your Guardian class professor. </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: As you already know, to rank up in The Academy you have to pass certain tests from your professors."
					//status = 1
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: So here's my test for ya: Defeat a Dark Ball Boss and you'll have my vote."
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: If you can do this, I'll even teach ya a lil spell I invented myself."
					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat the Dark Ball Boss."
					lastLine = "<font size =1> Ua-Hyuck ! I knew you had it in ya! Congrats, Here ya go ! (teaches you the Goofy Tornado)"

					var/obj/quests/killEnemy/Quest= new(src,1, S, C, 50, 200,questDesc,0)
					src.currentQuests += Quest


				interactNPC(mob/User/U)
					if(U.level >=15)
						if(U.rank == "Apprentice")
							for(var/obj/quests/Quest in U.completedQuests)
								if(Quest.npcAssigned.name == src.name)
									U.rank = "Enforcer"
									U.dialogueOk(U, "<font color = white align = center> You have made the rank of <font color = green>Enforcer</font> ! ")
						..()

					else
						U.onscreenNpcText(U,"\"Come back when you've achieved the ranks of Apprentice and at least level 15.\"- Goofy","10,1", 70)

			jiminy
				icon='jiminy.dmi'
				bound_y=20
				bound_x=20
				bound_width=14
				name="Jiminy"
				New()
					..()
					var/questDesc
					var/mob/Enemy/boss/shadowBoss/S = new
					var/obj/item/potions/academyKey/P = new
					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: Happy to see you made it ! This here is our wonderful Academy. </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: Before you can be accepted as a student, you must first go through a small trial. "
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: In a cave to the right lies a mighty heartless, you will find a <b>Heartless Shadow Boss</b> there."
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: To prove you have learned what we've taught you, you must defeat this heartless.  "
					src.dialogue+= "<font face='Bubble' color=red size =1>[src.name]</font>: But be careful, not all who go there return.  "
					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Find and slay 1 Shadow Boss. "
					lastLine = "<font size =1> Congrats you did it ! Here, take this key and proceed to the room behind me. Any questions will be answered in time. Go on !"

					var/obj/quests/killEnemy/Quest= new(src,1, S, P, 4, 50,questDesc, 0)// assigning npc, amount of target,the target, the reward, the exp, money, description, repeat
					//world<<"[P]"
					src.currentQuests += Quest

				interactNPC(mob/User/U)
					if(U.rank == "?")
						for(var/obj/quests/Quest in U.completedQuests)
							if(Quest.npcAssigned.name == src.name)
								U.rank = "Student"
								U.dialogueOk(U, "<font color = white align = center> You have made the rank of <font color = green>Student</font> ! ")
					..()

			mickey
				name="Mickey"
				icon='AcademyNpc.dmi'
				icon_state="mickey"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				New()
					..()
					var/questDesc
					var/mob/Enemy/boss/bigBodyBoss/S = new
					var/obj/magic/cure/C = new



					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: It's been a while since a student makes it this far so fast. </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: Happy to see you've come along so nicely, many join The Academy but few make it this far."
					//status = 1
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: Are you ready for your final test ? The journey has been long but you are finally here and one step closer to your dreams."
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: The Big Body Boss is the strongest of heartless that we have here in The Academy. Prove you have what it takes to defeat him. "
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: This is the last test we have for you here. Good luck ! "
					questDesc= "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat the Big Body Boss."
					lastLine = "<font size =1> Oh Boy! You did it! You passed all our tests. There is someone you must go talk to, he's in the room down the hall."

					var/obj/quests/killEnemy/Quest= new(src,1, S, C, 100, 500,questDesc,0)
					src.currentQuests += Quest


				interactNPC(mob/User/U)
					if(U.level >=20)
						..()

					else
						U.onscreenNpcText(U,"\"Come back when you've made it to the ranks of Enforcer and are at least level 20.\"- Mickey","10,1", 70)

			yensid
				name="Yensid"
				icon='AcademyNpc.dmi'
				icon_state="yensid"
				bound_x=31
				bound_y=21
				bound_width=22
				bound_height=30
				New()
					..()
					var/questDesc
					var/mob/Enemy/boss/harmonyBossLvl15/S = new
					var/obj/magic/cure/C = new



					src.dialogue+="<b><font face='Bubble' color=red  size =1>[src.name]</font></b>: It's been a while since a student makes it this far so fast. </font>   "
					src.dialogue+="<font face='Bubble' color=red size =1>[src.name]</font>: Happy to see you've come along so nicely, many join The Academy but few make it this far."
					//status = 1
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: Are you ready for your final test ? The journey has been long but you are finally here and one step closer to your dreams."
					src.dialogue+="<font face='Bubble' color=red  size =1>[src.name]</font>: The Big Body Boss is the strongest of heartless that we have here in The Academy. Prove you have what it takes to defeat him. "
					src.dialogue+= "<font face='Bubble' color=red  size =1>[src.name]</font>: If you pass this test you will prove that you are ready to protect other worlds from darkness. "
					questDesc= "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat the Big Body Boss."
					lastLine = "<font size =1> Oh Boy! You did it! You passed all our tests. There is someone you must go talk to, he's in the room down the hall."

					var/obj/quests/killEnemy/Quest= new(src,1, S, C, 10, 200,questDesc,0)
					src.currentQuests += Quest


				interactNPC(mob/User/U)
					if(U.level >=20)

						if(U.rank == "Enforcer")
							if(U.frozen)return
							U.frozen = 1

							U.onscreenNpcText(U," \"Ahh... [U]... Never imaged I'd see you here in such a small amount of time. \"  ","10,1", 90)
							sleep(90)
							U.onscreenNpcText(U," \"So you've mastered all the challenges our Academy has to offer, and here you are at last. \"  ","10,1", 90)
							sleep(90)
							U.onscreenNpcText(U," \"I suppose you think you are ready to face any challenge now. \"  ","20,1", 90)
							sleep(90)
							U.onscreenNpcText(U," \"And perhaps you are right... But first, there is something you will need... \"  ","10,1", 90)
							sleep(90)
							U.FadeScreenWhite()

							U.client.perspective = EYE_PERSPECTIVE

							var/obj/eyeLocator/eyeLoc=new()
							eyeLoc.loc = locate(41,14,26)
							U.client.eye= eyeLoc

							new/obj/characterCreation/objectKeyCreator(usr)
							return


						//..()


					else
						U.onscreenNpcText(U,"\"Come back when you've made it to the ranks of Enforcer.\"- Yensid","10,1", 70)


			randomJobs
				bound_y=20
				bound_x=20
				bound_width=14
				name="Jobs"
				New()
					..()
					var/questDesc
					var/mob/Enemy/small/magic/redNocturne/S = new

					var/mob/Enemy/small/melee/lvl1HeartLess/S1 = new
					var/mob/Enemy/small/melee/lvl5HeartLess/S2 = new
					var/mob/Enemy/small/magic/blueRhapsodyLvl5/S3 = new
					var/obj/item/potions/potion/P = new
					var/obj/item/potions/megaEther/P2 = new


					src.dialogue+="Various jobs available.   "

					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Collect 20 Shadow:1 essence. "
					lastLine = "<font size =1> Well done, here's your reward. Come back any time !"

					var/obj/quests/killEnemy/Quest= new(src,20, S1, P, 5, 100,questDesc)
					src.currentQuests += Quest

					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat 20 Nocturnes. "
					var/obj/quests/killEnemy/Quest1= new(src,20, S, P2, 20, 200,questDesc)
					src.currentQuests += Quest1

					questDesc= "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat 10 Shadow:5 heartless. "
					var/obj/quests/killEnemy/Quest2= new(src,10, S2, P2, 10, 150,questDesc)
					src.currentQuests += Quest2


					questDesc = "<b><font valign= right face='Bubble' color=yellow >� [src.name]<b><font valign= right  color=#FBFF77 >: Defeat 15 Blue Rhapsody heartless. "
					var/obj/quests/killEnemy/Quest3= new(src,15, S3, P2, 25, 250,questDesc)
					src.currentQuests += Quest3
