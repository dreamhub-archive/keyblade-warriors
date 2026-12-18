var
	list
		specialEffectsParticlesList = new


obj
	effects
		proc
			activate()

		particles
			icon='particle.dmi'
			step_y=100
			step_x=30
			pixel_y=35
			pixel_x=-20

			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, var/state="")
				src.icon_state=state
				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(rand(0.5, 1.5))
				pixel_x=rand(-10,-20)
				pixel_y=rand(10,35)
				src.loc=locate(newX,newY,newZ)
				specialEffectsParticlesList-=src
				animate(src, transform = M, pixel_y = rand(-30,70), pixel_x = rand(-50,50), alpha =0  ,time = 5, loop =1)
				spawn(5)
					if(src)
						animate(src, transform = null,  pixel_y = 35, pixel_x = -20)
						src.alpha=255
						src.loc=locate(src.X, src.Y, src.Z)
						specialEffectsParticlesList+=src


		dustEffect
			icon='dust.dmi'

			step_y=11
			step_x=27

			New()

				..()
				icon_state=pick("1","2")
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, var/stepX, var/stepY)
			//	world<<"2"
				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(rand(0.5, 1.3))
				src.step_x=stepX
				src.step_y=stepY

				src.loc=locate(newX,newY,newZ)
				specialEffectsParticlesList-=src
				animate(src, transform = M, pixel_y = rand(-50,50), pixel_x = rand(-50,50), alpha =0  ,time = 10, loop =1)
				spawn(10)
					if(src)
						animate(src, transform = null,  pixel_y = 0, pixel_x = 0)
						src.loc=locate(src.X, src.Y, src.Z)
						specialEffectsParticlesList.Add(src)
						src.alpha=255

		healingParticles
			icon='particle.dmi'
			icon_state="heal"
			step_y=90
			step_x=30
			pixel_y=80
			New( obj/I)

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, obj/I,var/state="heal")
				src.icon_state = state

				if(istype(I, /obj/item/potions/ether ) || istype(I, /obj/item/potions/megaEther ))src.icon_state= "bubbles"
				if(istype(I, /obj/item/potions/elixer ))src.icon_state= "elixer"
				if(istype(I, /obj/item/potions/megaLixir ))src.icon_state= "megaLixir"
				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(rand(0.5, 1.3))
				src.loc=locate(newX, newY, newZ)
				specialEffectsParticlesList-=src

				animate(src, transform = M, pixel_y = rand(-64,10), pixel_x = rand(-64,64), alpha =0  ,time = 15, loop =1)
				spawn(20)
					if(src)
						animate(src, transform = null,  pixel_y = 80, pixel_x = 0)
						src.loc=locate(src.X, src.Y, src.Z)
						specialEffectsParticlesList+=src
						src.alpha=255

		explosionParticles
			icon='particle.dmi'
			pixel_x=-10
			pixel_y=30
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, var/state="")
				src.icon_state=state
				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(rand(0.5, 1.5))
				src.loc=locate(newX,newY,newZ)
				specialEffectsParticlesList-=src
				animate(src, transform = M, pixel_y = rand(-100,100), pixel_x = rand(-100,100), alpha =0  ,time = 6, loop =1)
				spawn(10)
					if(src)
						animate(src, transform = null,  pixel_y=30, pixel_x=-10)
						src.loc=locate(src.X, src.Y, src.Z)
						specialEffectsParticlesList.Add(src)
						src.alpha=255
		explosionSmall
			layer=MOB_LAYER+1
			step_x=10
			step_y=20
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)


			activate(var/newX, var/newY, var/newZ, var/state="6", var/state2="")
				icon='smallFireExplosion.dmi'
				src.icon_state=state
				var/matrix/M = matrix()
				M.Turn(rand(360))





				if(src)
					src.loc=locate(newX,newY,newZ)
				//	world<<"here"
					specialEffectsParticlesList-=src
					var/count=0
					for(var/obj/effects/explosionParticles/P in specialEffectsParticlesList)
						if(P)
							P.activate(src.x,src.y, src.z, state2)
							count++
							if(count==20)break

					if(state== "big")
						src.icon='egorExplosion.dmi'
						src.icon_state=""
						M.Scale(2.5)

						animate(src, transform = M, alpha =0, time = 8, loop =1)

					else if(state== "4")
						src.icon='smallExplosion.dmi'
						src.icon_state=""
						M.Scale(2.5)

						animate(src, transform = M, alpha =0, time = 8, loop =1)

					else if(state!= "4")
						M.Scale(7)
						animate(src, transform = M, alpha =0, time = 5, loop =1)


					spawn(20)
						if(src)
							src.loc=locate(src.X,src.Y,src.Z)
							specialEffectsParticlesList+=src
							src.alpha=255
							animate(src, transform = null,  pixel_y = 0, pixel_x = 0)


		explosionBig
			icon='egorExplosion.dmi'
			layer=MOB_LAYER+1

			New()

				..()
				spawn(6)
					del(src)

		particlesCombat
			icon='hitAnimations.dmi'

			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, var/class="")
				src.icon_state= pick("1","2", "3","4","5","12","22", "32")
				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(1,1)
				src.loc=locate(newX,newY,newZ)
				specialEffectsParticlesList-=src
				animate(src, transform = M, pixel_y = rand(-30,30), pixel_x = rand(-30,30), alpha =0  ,time = 20, loop =1)
				spawn(23)
					if(src)

						src.loc=locate(src.X,src.Y,src.Z)
						specialEffectsParticlesList.Add(src)
						src.alpha=255
						animate(src, transform = null,  pixel_y = 0, pixel_x = 0)


		particlesCombatClass
			icon='hitAnimations.dmi'
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)

			activate(var/newX, var/newY, var/newZ, var/class="")
				if(class == "sword")
					src.icon = 'valorParticles.dmi'
				else if(class == "shield")
					src.icon = 'guardianParticles.dmi'
				else if(class == "staff")
					src.icon = 'wisdomParticles.dmi'
				src.icon_state= pick("1","2", "3","4")

				var/matrix/M = matrix()
				M.Turn(rand(360))
				M.Scale(1,1)
				src.loc=locate(newX,newY,newZ)
				specialEffectsParticlesList-=src
				animate(src, transform = M, pixel_y = rand(-30,30), pixel_x = rand(-30,30), alpha =0  ,time = 20, loop =1)
				spawn(23)
					if(src)

						src.loc=locate(src.X,src.Y,src.Z)
						specialEffectsParticlesList.Add(src)
						src.alpha=255
						animate(src, transform = null,  pixel_y = 0, pixel_x = 0)


		healingGlow
			icon='heal.dmi'
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)
			activate(mob/U, obj/I)
				specialEffectsParticlesList-=src
				src.color= rgb(102,255,102)
				if(istype(I, /obj/item/potions ) )src.color= rgb(102,255,102)
				if(istype(I, /obj/item/potions/ether ) || istype(I, /obj/item/potions/megaEther ))src.color= rgb(0,128,255)
				if(istype(I, /obj/item/potions/elixer) ||  istype(I, /obj/item/potions/megaLixir))src.color= rgb(255,255,102)
				src.pixel_x= 7
				src.pixel_y= 7

				var/matrix/M = matrix()
			//	M.Turn(rand(360))
				M.Scale(3)

				animate(src, transform = M, alpha =255, time = 20, loop =1)
				U.overlays+= src
				U.uselessOverlays +=src

				spawn(20)
					if(U.client)
						U.overlays-=src
						U.uselessOverlays-=src
						specialEffectsParticlesList+=src
						src.loc=locate(src.X, src.Y, src.Z)

		magicGlow
			icon='heal.dmi'
			New()

				..()
				src.X=src.x
				src.Y=src.y
				src.Z=src.z
				specialEffectsParticlesList.Add(src)
			activate(mob/U, var/glowColor)
				specialEffectsParticlesList-=src
				switch(glowColor)
					if("orange")
						src.color= rgb(255,0,0)

					if("green")
						color= rgb(255,255,102)
					if("yellow")
						src.color= rgb(255,255,0)
					if("blue")
						src.color= rgb(51,153,255)
					if("lightBlue")
						src.color= rgb(153,204,255)
				src.pixel_x= 7
				src.pixel_y= 7
				src.alpha =255
				var/matrix/M = matrix()
			//	M.Turn(rand(360))
				M.Scale(3)

				animate(src, transform = M, alpha =255, time = 0, loop =1)
				U.overlays+= src
				U.uselessOverlays +=src

				spawn(20)
					if(U.client)
						U.overlays-=src
						U.uselessOverlays-=src
						specialEffectsParticlesList+=src
						src.loc=locate(src.X, src.Y, src.Z)



	littleThings
		fireflies2
			layer=MOB_LAYER+2
			icon='fireflies.dmi'
			New()
				..()
				spawn(rand(0, 50))
					icon_state=pick("1","2")
					step_x=rand(-5,5)
					step_y=rand(-5,5)
					while(src)

						if(src)animate(src, pixel_x=rand(-15,15), pixel_y=rand(-20,20), time = 40, loop= 1)
						sleep(40)
						if(src)animate(src, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)

		fireflies
			layer=MOB_LAYER+2
			icon='fireflies.dmi'
			New()
				..()
				spawn(rand(0, 50))
					icon_state=pick("1","2")
					step_x=rand(-100,100)
					step_y=rand(-100,100)
					while(src)
						if(src)animate(src, pixel_x=rand(-50,50), pixel_y=rand(-50,50), time = 40, loop= 1)
						sleep(40)
						if(src)animate(src, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)
		firefliesFaded
			icon='fireflies.dmi'
			layer=MOB_LAYER+2
			alpha=80
			New()
				..()
				spawn(rand(0, 50))
					icon_state=pick("1","2")
					step_x=rand(-100,100)
					step_y=rand(-100,100)
					while(src)
						animate(src, pixel_x=rand(-50,50), pixel_y=rand(-50,50), time = 40, loop= 1)
						sleep(40)
						animate(src, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)

		coloredFireflies
			icon='fireflies.dmi'
			layer=MOB_LAYER+1
			New()
				..()
				color= rgb(0,51,51)
				spawn(rand(0, 50))
					//alpha=rand(50,255)
					icon_state=pick("1","2")
					step_x=rand(-100,100)
					step_y=rand(-100,100)
					while(src)
						animate(src, pixel_x=rand(-50,50), pixel_y=rand(-50,50), time = 40, loop= 1)
						sleep(40)
						animate(src, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)

		fog
			icon='fog.dmi'
			layer=MOB_LAYER+1
			New()
				..()
				color= rgb(0,51,102)
				spawn(rand(0, 50))
					alpha=rand(50,255)
					icon_state=pick("1","2")
					step_x=rand(-20,20)
					step_y=rand(-20,20)
					var/matrix/M = matrix()
					M.Turn(rand(360))
					M.Scale(rand(0.5, 2))
					while(src)

						animate(src, transform=M, pixel_x=rand(-10,10), pixel_y=rand(-10,10), time = 40, loop= 1)
						sleep(40)
						animate(src, transform= null, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)

		fogGreen
			icon='fog.dmi'
			layer=MOB_LAYER+1
			New()
				..()
				color= rgb(255,255,102)
				spawn(rand(0, 50))
					alpha=rand(50,255)
					icon_state=pick("1","2")
					step_x=rand(-20,20)
					step_y=rand(-20,20)
					var/matrix/M = matrix()
					M.Turn(rand(360))
					M.Scale(rand(0.5, 2))
					while(src)

						animate(src, transform=M, pixel_x=rand(-10,10), pixel_y=rand(-10,10), time = 40, loop= 1)
						sleep(40)
						animate(src, transform= null, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)



		clouds
			icon='clouds.dmi'
			layer=MOB_LAYER+1
			icon_state = "2"
			New()
				..()
				//color= rgb(0,51,102)
				spawn(rand(0, 50))
					alpha=rand(150,255)
					icon_state = pick("2", "3")
					while(src)
						animate(src, pixel_x = rand(-10,10), pixel_y=rand(-10,10), time = 40, loop= 1)
						sleep(40)
						animate(src, pixel_x=0, pixel_y=0, time = 40, loop=1)
						sleep(40)

