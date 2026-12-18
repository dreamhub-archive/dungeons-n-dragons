mob/shops/verb
	blacksmith()
		set name = "Newbie's Weaponshop"
		set category = "Shops"
		switch(input("Welcome to the Blacksmith, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Dagger") in list("Dagger(2gp)","Spiked Gaunlet(5gp)","Light Mace(5gp)","Sickle(6gp)","Half Spear(10gp)","Club(5gp)","Heavy Mace(12gp)","Morning Star(8gp)","Quarterstaff(1gp)","Shortspear(2gp)","Bustersword(500gp)","None"))
					if("Dagger(2gp)")
						if(usr.gold > 2)
							usr.gold -= 2
							usr.contents+= new /obj/weapons/dagger
							usr << "<font color=red>Blacksmith</font>,\"There's your Fine Dagger.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Spiked Gaunlet(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/spikedgaunlet
							usr << "<font color=red>Blacksmith</font>,\"There's your Spiked Gaunlet.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Light Mace(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/lightmace
							usr << "<font color=red>Blacksmith</font>,\"There's your Light Mace.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Sickle(6gp)")
						if(usr.gold > 6)
							usr.gold -= 6
							usr.contents+= new /obj/weapons/sickle
							usr << "<font color=red>Blacksmith</font>,\"There's your Sickle.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Half Spear(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/weapons/halfspear
							usr << "<font color=red>Blacksmith</font>,\"There's your Half Spear.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Club(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/club
							usr << "<font color=red>Blacksmith</font>,\"There's your Club.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Heavy Mace(12gp)")
						if(usr.gold > 12)
							usr.gold -= 12
							usr.contents+= new /obj/weapons/heavymace
							usr << "<font color=red>Blacksmith</font>,\"There's your Heavy Mace.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Morning Star(8gp)")
						if(usr.gold > 8)
							usr.gold -= 8
							usr.contents+= new /obj/weapons/morningstar
							usr << "<font color=red>Blacksmith</font>,\"There's your Morning Star.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Quarterstaff(1gp)")
						if(usr.gold > 1)
							usr.gold -= 1
							usr.contents+= new /obj/weapons/quarterstaff
							usr << "<font color=red>Blacksmith</font>,\"There's your Quarterstaff.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Shortspear(2gp)")
						if(usr.gold > 2)
							usr.gold -= 2
							usr.contents+= new /obj/weapons/shortspear
							usr << "<font color=red>Blacksmith</font>,\"There's your Shortspear.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Bustersword(500gp)")
						if(usr.gold > 500)
							usr.gold -= 500
							usr.contents+= new /obj/weapons/bustersword
							usr << "<font color=red>Blacksmith</font>,\"There's your Bustersword.\""
							blacksmith()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("None")
						blacksmith()
			if("Leave Store")
				usr << "<font color=red>Blacksmith</font>,\"See ya soon.\""

	blacksmith2()
		set name = "Hobbit's Weapon Shop"
		set category = "Shops"
		switch(input("Welcome to the Blacksmith, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Throwing Axe(8gp)") in list("Throwing Axe(8gp)","Light Hammer(1gp)","Handaxe(6gp)","Light Lance(6gp)","Light Pick(4gp)","Sap(1gp)","Short Sword(10gp)","None"))
					if("Throwing Axe(8gp)")
						if(usr.gold > 8)
							usr.gold -= 8
							usr.contents+= new /obj/weapons/throwingaxe
							usr << "<font color=red>Blacksmith</font>,\"There's your Throwing Axe.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("Light Hammer(1gp)")
						if(usr.gold > 1)
							usr.gold -= 1
							usr.contents+= new /obj/weapons/lighthammer
							usr << "<font color=red>Blacksmith</font>,\"There's your Light Hammer.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("Handaxe(6gp)")
						if(usr.gold > 6)
							usr.gold -= 6
							usr.contents+= new /obj/weapons/handaxe
							usr << "<font color=red>Blacksmith</font>,\"There's your Handaxe.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("Light Lance(6gp)")
						if(usr.gold > 6)
							usr.gold -= 6
							usr.contents+= new /obj/weapons/lightlance
							usr << "<font color=red>Blacksmith</font>,\"There's your Light Lance.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith()
					if("Light Pick(4gp)")
						if(usr.gold > 4)
							usr.gold -= 4
							usr.contents+= new /obj/weapons/lightpick
							usr << "<font color=red>Blacksmith</font>,\"There's your Light Pick.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("Sap(1gp)")
						if(usr.gold > 1)
							usr.gold -= 1
							usr.contents+= new /obj/weapons/sap
							usr << "<font color=red>Blacksmith</font>,\"There's your Sap.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("Short Sword(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/weapons/shortsword
							usr << "<font color=red>Blacksmith</font>,\"There's your Short Sword.\""
							blacksmith2()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith2()
					if("None")
						blacksmith2()
			if("Leave Store")
				usr << "<font color=red>Blacksmith</font>,\"See ya soon.\""


	blacksmith3()
		set name = "Dwarven's Ironhammer Shop"
		set category = "Shops"
		switch(input("Welcome to the Blacksmith, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Dagger") in list(					"Battleaxe(10gp)","Light Flail(8gp)","Heavy Lance(10gp)","Longsword(15gp)","Heavy Pick(8gp)","Rapier(20gp)","Scimitar(15gp)","Trident(15gp)","Warhammer(12gp)","None"))
					if("Battleaxe(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/weapons/battleaxe
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Light Flail(8gp)")
						if(usr.gold > 8)
							usr.gold -= 8
							usr.contents+= new /obj/weapons/lightflail
							usr << "<font color=red>Blacksmith</font>,\"There's your Light Flail.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Heavy Lance(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/weapons/heavylance
							usr << "<font color=red>Blacksmith</font>,\"There's your Heavy Lance.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Longsword(15gp)")
						if(usr.gold > 15)
							usr.gold -= 15
							usr.contents+= new /obj/weapons/longsword
							usr << "<font color=red>Blacksmith</font>,\"There's your Longsword.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Heavy Pick(8gp)")
						if(usr.gold > 8)
							usr.gold -= 8
							usr.contents+= new /obj/weapons/heavypick
							usr << "<font color=red>Blacksmith</font>,\"There's your Heavy Pick.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Rapier(20gp)")
						if(usr.gold > 20)
							usr.gold -= 20
							usr.contents+= new /obj/weapons/rapier
							usr << "<font color=red>Blacksmith</font>,\"There's your Rapier.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Scimitar(15gp)")
						if(usr.gold > 15)
							usr.gold -= 15
							usr.contents+= new /obj/weapons/scimitar
							usr << "<font color=red>Blacksmith</font>,\"There's your Scimitar.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Trident(15gp)")
						if(usr.gold > 15)
							usr.gold -= 15
							usr.contents+= new /obj/weapons/trident
							usr << "<font color=red>Blacksmith</font>,\"There's your Trident.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("Warhammer(12gp)")
						if(usr.gold > 12)
							usr.gold -= 12
							usr.contents+= new /obj/weapons/warhammer
							usr << "<font color=red>Blacksmith</font>,\"There's your Warhammer.\""
							blacksmith3()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith3()
					if("None")
						blacksmith3()
			if("Leave Store")
				usr << "<font color=red>Blacksmith</font>,\"See ya soon.\""

	blacksmith4()
		set name = "Master Blacksmith Shop"
		set category = "Shops"
		switch(input("Welcome to the Blacksmith, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Dagger") in list("Falchion(75gp)","Heavy Flail(15gp)","Glaive(80gp)","Great Axe(20gp)","Great Club(25gp)","Greatsword(50gp)","Guisarme(40gp)","Halberd(50gp)","Longspear(15gp)","Ransuer(30gp)","Scythe(38gp)","None"))
					if("Falchion(75gp)")
						if(usr.gold > 75)
							usr.gold -= 75
							usr.contents+= new /obj/weapons/falchion
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Heavy Flail(15gp)")
						if(usr.gold > 15)
							usr.gold -= 15
							usr.contents+= new /obj/weapons/heavyflail
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Glaive(80gp)")
						if(usr.gold > 80)
							usr.gold -= 80
							usr.contents+= new /obj/weapons/glaive
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Great Axe(20gp)")
						if(usr.gold > 20)
							usr.gold -= 20
							usr.contents+= new /obj/weapons/greataxe
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Great Club(25gp)")
						if(usr.gold > 25)
							usr.gold -= 25
							usr.contents+= new /obj/weapons/greatclub
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Greatsword(50gp)")
						if(usr.gold > 50)
							usr.gold -= 50
							usr.contents+= new /obj/weapons/greatsword
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Guisarme(40gp)")
						if(usr.gold > 40)
							usr.gold -= 40
							usr.contents+= new /obj/weapons/guisarme
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Halberd(50gp)")
						if(usr.gold > 50)
							usr.gold -= 50
							usr.contents+= new /obj/weapons/halberd
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Longspear(15gp)")
						if(usr.gold > 15)
							usr.gold -= 15
							usr.contents+= new /obj/weapons/longspear
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Ransuer(30gp)")
						if(usr.gold > 30)
							usr.gold -= 30
							usr.contents+= new /obj/weapons/ransuer
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("Scythe(38gp)")
						if(usr.gold > 38)
							usr.gold -= 38
							usr.contents+= new /obj/weapons/scythe
							usr << "<font color=red>Blacksmith</font>,\"There's your Battleaxe.\""
							blacksmith4()
						else
							usr << "<font color=red>Blacksmith</font>,\"You do not seem to have enough gold coins.\""
							blacksmith4()
					if("None")
						blacksmith3()
			if("Leave Store")
				usr << "<font color=red>Blacksmith</font>,\"See ya soon.\""

	rangesmith()
		set name = "Newbie's Archery shop"
		set category = "Shops"
		switch(input("Welcome to the Archery Shop, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Light Crossbow") in list("Light Crossbow(35gp)","Darts(5gp)","Sling(5gp)","Heavy Crossbow(50gp)","Javelin(5gp)","None"))
					if("Light Crossbow(35gp)")
						if(usr.gold > 35)
							usr.gold -= 35
							usr.contents+= new /obj/weapons/lightcrossbow
							usr << "<font color=red>Shopkeeper</font>,\"There's your Light Crossbow.\""
							rangesmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							rangesmith()
					if("Darts(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/dart
							usr << "<font color=red>Shopkeeper</font>,\"There's your Darts.\""
							rangesmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							rangesmith()
					if("Sling(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/sling
							usr << "<font color=red>Shopkeeper</font>,\"There's your Sling.\""
							rangesmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							rangesmith()
					if("Heavy Crossbow(50gp)")
						if(usr.gold > 50)
							usr.gold -= 50
							usr.contents+= new /obj/weapons/heavycrossbow
							usr << "<font color=red>Shopkeeper</font>,\"There's your Heavy Crossbow.\""
							rangesmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							rangesmith()
					if("Javelin(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/weapons/javelin
							usr << "<font color=red>Shopkeeper</font>,\"There's your Javelin.\""
							rangesmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							rangesmith()
					if("None")
						rangesmith()
			if("Leave Store")
				usr << "<font color=red>Shopkeeper</font>,\"See ya soon.\""

	wizardshop()
		set name = "Wizard's Shop"
		set category = "Shops"
		usr << "\[#\]As you approach the door of the Wizard's Shop, You notice a sign hanging out on the door reading \"Wizard is out Fishing and probably wont be back\"."
	armoursmith()
		set name = "New Adventurer's Defence"
		set category = "Shops"
		switch(input("Welcome to the New Adventurer's Defence, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Padded Armour") in list("Padded Armour(5gp)","Leather Armour(10gp)","Stubbed Armour(25gp)","Chain Shirt(100gp)","None"))
					if("Padded Armour(5gp)")
						if(usr.gold > 5)
							usr.gold -= 5
							usr.contents+= new /obj/armours/paddedarmour
							usr << "<font color=red>Shopkeeper</font>,\"There's your Padded Armour.\""
							armoursmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							armoursmith()
					if("Leather Armour(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/armours/leatherarmour
							usr << "<font color=red>Shopkeeper</font>,\"There's your Leather Armour.\""
							armoursmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							armoursmith()
					if("Stubbed Armour(25gp)")
						if(usr.gold > 25)
							usr.gold -= 25
							usr.contents+= new /obj/armours/stubbedarmour
							usr << "<font color=red>Shopkeeper</font>,\"There's your Stubbed Armour.\""
							armoursmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							armoursmith()
							armoursmith()
					if("Chain Shirt(100gp)")
						if(usr.gold > 100)
							usr.gold -= 100
							usr.contents+= new /obj/armours/chainshirt
							usr << "<font color=red>Shopkeeper</font>,\"There's your Chain Shirt.\""
							armoursmith()
						else
							usr << "<font color=red>Shopkeeper</font>,\"You do not seem to have enough gold coins.\""
							armoursmith()
					if("None")
						armoursmith()
			if("Leave Store")
				usr << "<font color=red>Shopkeeper</font>,\"See ya soon.\""

	bartender()
		set name = "Bartender"
		set category = "Shops"
		switch(input("Welcome to the Bar, How may i serve you?","Choice","Buy") in list("Buy","Leave Store"))
			if("Buy")
				switch(input("Here are my current wares, Hope you like them.","Choice","Padded Armour") in list("Mug of Ale(2sp)","Banquet(10gp)","Loaf of Bread(2sp)","Hunk of Cheese(1sp)","Good Meal(5sp)","Common Meal(3sp)","Poor Meal(1sp)","Chunk of Meat(2sp)","Trail Ration(5sp)","Common Wine in Pitcher(2sp)","Fine Wine in Bottle(10gp)","Good Inn Stay(20gp)","Common Inn Stay(10gp)","Poor Inn Stay(5gp)","None"))
					if("Mug of Ale(2sp)")
						if(usr.gold > 0.2)
							usr.gold -= 0.2
							usr.contents+= new /obj/food/mugale
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Mug of Ale [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Banquet(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.contents+= new /obj/food/banquet
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Banquet [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Loaf of Bread(2sp)")
						if(usr.gold > 0.2)
							usr.gold -= 0.2
							usr.contents+= new /obj/food/bread
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Loaf of Bread [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Hunk of Cheese(1sp)")
						if(usr.gold > 0.1)
							usr.gold -= 0.1
							usr.contents+= new /obj/food/cheese
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Hunk of Cheese [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Good Meal(5sp)")
						if(usr.gold > 0.5)
							usr.gold -= 0.5
							usr.contents+= new /obj/food/goodmeal
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Good Meal [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Common Meal(3sp)")
						if(usr.gold > 0.3)
							usr.gold -= 0.3
							usr.contents+= new /obj/food/commonmeal
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Common Meal [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Poor Meal(1sp)")
						if(usr.gold > 0.1)
							usr.gold -= 0.1
							usr.contents+= new /obj/food/poormeal
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Poor Meal [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Chunk of Meat(2sp)")
						if(usr.gold > 0.3)
							usr.gold -= 0.3
							usr.contents+= new /obj/food/meat
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Padded Armour [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Trail Ration(5sp)")
						if(usr.gold > 0.5)
							usr.gold -= 0.5
							usr.contents+= new /obj/food/ration
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Trail Ration [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Common Wine in Pitcher(2sp)")
						if(usr.gold > 0.2)
							usr.gold -= 0.2
							usr.contents+= new /obj/food/commonwine
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Common Wine in Pitcher [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Fine Wine in Bottle(10gp)")
						if(usr.gold > 0.10)
							usr.gold -= 0.10
							usr.contents+= new /obj/food/finewine
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"There's your Fine Wine in Bottle [usr.name].\""
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Good Inn Stay(20gp)")
						if(usr.gold > 20)
							usr.gold -= 20
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Good Inn Stay [usr.name].\""
							usr.hp = usr.hpmax
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Common Inn Stay(10gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Common Inn Stay [usr.name].\""
							usr.hp += rand(10,24)
							if(usr.hp > usr.hpmax)
								usr.hp = usr.hpmax
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("Poor Inn Stay(5gp)")
						if(usr.gold > 10)
							usr.gold -= 10
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"Enjoy your Poor Inn Stay [usr.name].\""
							usr.hp += rand(5,12)
							if(usr.hp > usr.hpmax)
								usr.hp = usr.hpmax
							bartender()
						else
							usr.CRoom.who << "<font color=red>Barkeeper</font>,\"You do not seem to have enough gold coins [usr.name].\""
							bartender()
					if("None")
						bartender()
			if("Leave Store")
				usr << "<font color=red>Barkeeper</font>,\"See ya soon [usr.name].\""

	bank()
		var
			deposit
			retrieve
		set name = "Bank"
		set category = "Shops"
		switch(input("Welcome to the Bank, How may i serve you?","Choice","Deposit Gold") in list("Deposit Gold","Retrieve Gold","Leave Bank"))
			if("Deposit Gold")
				deposit=input("You have [usr.gold] Gp with you. Amount to Deposit into Bank:")as num
				if(deposit > usr.gold)
					usr << "<font color=red>Accountant</font>,\"You do not have that much gold to deposit.\""
				else
					usr.bankamount += deposit
					usr.gold -= deposit
			if("Retrieve Gold")
				retrieve=input("You have [usr.bankamount] Gp in bank. Amount to Retrieve from the Bank:")as num
				if(retrieve > usr.bankamount)
					usr << "<font color=red>Accountant</font>,\"You do not have that much gold to deposit.\""
				else
					usr.gold += retrieve
					usr.bankamount -= retrieve
			if("Leave Bank")
				usr << "<font color=red>Accountant</font>,\"Thank you for coming.\""
obj
	var
		damageRoll
		damageDice
		damage2Roll
		damage2Dice
		style
		critical
		lb
		weapontype
		attacktype
		handed

		armourbonus
		armourtype
		maxdexlimit
		arcanepenalty
