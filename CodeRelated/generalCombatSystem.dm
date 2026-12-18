/*
here ima put general procs that will usually be called by both the player and Ai
*/

mob
	var
		enemyKilled
		wins // the amount of wins a player has
		defeats // the amount of defeats


mob
	proc
		checkDeath(mob/attacker, mob/victim)// this one checks if victim is dead, which will either be the player or enemy. if the playe calls it, then the enemy is victim
			if(victim.currentHP <= 0)
				if(istype(victim, /mob/Enemy))
					victim.alive=0
					walk(victim,0)
					dropOrbs(attacker, victim)
					activeEnemyList.Remove(victim)
					inactiveEnemyList.Add(victim)
					for(var/obj/hudMeters/enemyHealthBar/l in attacker.client.screen)// hudMeters/enemyHealthBar is located in the hud file
						attacker.client.screen-= l
						enemyHudList+=l
						l.alpha=100
					for(var/obj/hudMeters/enemyName/l in attacker.client.screen)// hudMeters/enemyHealthBar is located in the hud file
						attacker.client.screen-= l
						enemyHudList+=l
					if(attacker.client)
						if(istype(victim, /mob/Enemy/boss))
							attacker <<sound('victoryFanfare.ogg',0,0,3,30)
						updateQuest(attacker, victim)
						attacker.currentExp += victim.currentExp
						del(attacker.targetOverlay)
						attacker.lockedOn = 0
						spawn()
							levelUpCheck(attacker)

				else if(istype(victim, /mob/User))
					victim<<sound('adventuremusic1.wav',1,0,1,20)
					if(attacker.client)
						for(var/obj/hudMeters/enemyHealthBar/l in attacker.client.screen)// hudMeters/enemyHealthBar is located in the hud file
							attacker.client.screen-= l
							enemyHudList+=l
							l.alpha=100
						for(var/obj/hudMeters/enemyName/l in attacker.client.screen)// hudMeters/enemyHealthBar is located in the hud file
							attacker.client.screen-= l
							enemyHudList+=l
						del(attacker.targetOverlay)
						attacker.lockedOn = 0
						attacker.wins++
						victim.defeats++
						//anything else that will happen when a user kills another user
						if(victim.munny > 0)
							attacker.munny += 10
							victim.munny -= 10
							if(victim.munny <= 0 )
								victim.munny = 0
						attacker.onscreenText(attacker.client,"<b> [attacker.wins]-[attacker.defeats]</b>","15,10", "yellow", "2")
						victim.onscreenText(victim.client,"<b> [victim.wins]-[victim.defeats]</b>","15,10", "red", "2")
						if(attacker.level - victim.level <= 3)
							attacker.currentExp += 3
						else
							attacker.currentExp += 1


				victim.loc=locate(victim.respawnX, victim.respawnY, victim.respawnZ)
				attacker.currentTarget=null
				if(attacker.client)
					spawn()
						levelUpCheck(attacker)
				spawn(3)
					if(victim)
						victim.currentHP = victim.maxHP
						victim.currentMana = victim.maxMana

				for(var/mob/M in activeEnemyList) // this is to check all the enemies that are targetting that victim. then we reset their target
					if(M.currentTarget == victim)
						walk(M,0)
						M.currentTarget=null



		/*calcCpu(mob/User/U)
			cpuTest(U.client,"cpu: [world.cpu]","10,18")
			sleep(5)
			calcCpu(U)
*/



		damageCalc(mob/victim, mob/attacker, var/damage)
			if(istype(victim, /mob/Enemy))// if the victim is an mob/enemy
				victim.currentHP-=damage
				if(victim && attacker)
					checkDeath(attacker, victim)

			else if(istype(victim, /mob/User) && istype(attacker, /mob/Enemy))
				victim.currentHP-=damage
				if(victim && attacker)
					checkDeath(attacker, victim)


			else if(istype(victim, /mob/User) && istype(attacker, /mob/User))
				if(victim.pvpOn && attacker.pvpOn)
					victim.currentHP-=damage
					if(victim && attacker)
						checkDeath(attacker, victim)



obj
	attackTimer
		icon='chargeBarH.dmi'
		New(mob/M)
			..()
			if(M)
				if(M.firstDecision=="staff")
					icon='chargeBarM.dmi'
				else if(M.firstDecision=="shield")
					icon='chargeBarS.dmi'
				else
					icon='chargeBarW.dmi'


			//src.pixel_x = M.bound_width + 20
				M.attackTimer = src
				M.overlays += src
mob
	var
		obj
			attackTimer
	var/tmp/percentTimerCheck = 0
	proc
		pushBack(mob/M, var/hitDirection=0, var/amount=2) // USED to give a knoked back effect to the mobs
			for(var/i=0; i < amount; i++)
				step(M, hitDirection)
			M.dir = turn(hitDirection, 180)


		attackTimer()
			spawn()
				if(src.attackTimer == null)
					new/obj/attackTimer(src)
				var/countDown=0
				if(src.firstDecision == "staff")
					src.attackTimer.icon='chargeBarM.dmi'
				else if(src.firstDecision == "shield")
					src.attackTimer.icon='chargeBarS.dmi'
				else if(src.firstDecision == "sword")
					src.attackTimer.icon='chargeBarW.dmi'
				else
					src.attackTimer.icon = 'chargeBarH.dmi'

				while(countDown < src.attackSpeed)
					var/percent = round(countDown/src.attackSpeed*100,10)
					if(percent>100) percent=100
					if(percent<0) percent=0
					src.overlays -= src.attackTimer
					src.attackTimer.icon_state=num2text(percent)
					src.attackTimer.pixel_y = 4
					src.attackTimer.pixel_x = src.bound_width+20
					src.overlays += src.attackTimer
					countDown++
					sleep(1)
				sleep(40)
				src.overlays -= src.attackTimer


		percentTimer()
			if(src.percentTimerCheck == 0)// to check if its already upp
				src.percentTimerCheck = 1
				spawn()
					if(src.attackTimer == null)
						new/obj/attackTimer(src)

					if(src.firstDecision == "staff")
						src.attackTimer.icon='chargeBarM.dmi'
					else if(src.firstDecision == "shield")
						src.attackTimer.icon='chargeBarS.dmi'
					else if(src.firstDecision == "sword")
						src.attackTimer.icon='chargeBarW.dmi'
					else
						src.attackTimer.icon = 'chargeBarH.dmi'

					while(src.percentDamage < 100)
						var/percent = round(src.percentDamage,10)
					//	world<<"[src.percentDamage]"
						if(percent>100) percent=100
						if(percent<0) percent=0
						src.overlays -= src.attackTimer
						src.attackTimer.icon_state=num2text(percent)
						src.attackTimer.pixel_y = 4
						src.attackTimer.pixel_x = src.bound_width+20
						src.overlays += src.attackTimer
						src.percentDamage += src.attackSpeed
						sleep(1)
					spawn(10)
						src.overlays -= src.attackTimer
					src.percentTimerCheck = 0
