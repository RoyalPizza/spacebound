# Spacebound
A prototype project to confirm if a NES style earthbound game could be built in a month.

## Goals
The goal of this project is to complete a MVP game loop in 24 hours. If I am able to do that, then I will consider it possible to build the full game within a month. Ideally, the core systems of the game will take around 5-7 days to develop. Then after that it would be all gameplay, art, audio, etc.. Ideally with days off here and there. Having said that, here are the goals of the prototype.
- Title Scene
	- main menu with game slot selection
	- picking a new game will show name selection
	- a hand drawn logo and some background music
- Game Scene
	- intro cutscene paning the camera to the player and some text
		- "In a land very very far away where Pizza is illegal"
	- simple up/down/left/right controls
	- object interaction with actions
		- actions would be need to be text with callbacks
		- each script would have its own code for what that action does (pickup, steal, etc..)
		- the goal would be two have two objects with different actions; to test this concept of custom actions
			- pizza: pickup, eat, inspect
			- bannanna: pickup, equip, inspect
	- dialogue
		- interacting with a sign would show text
			- action to read
			- "welcome to pizza town"
		- interacting with a trash can would have a/b options to prototype a simple dialogue tree
			- action to inspect
			- "You notice something that smells good from the trash can"
				- "eat it"
				- "take it"
	- combat
		- interacting with a (TBD) would show actions: fight, leave alone
		- fighting would trigger a battle scene
		- (see battle scene)
- Battle Scene
	- custom background music
	- shows a sprite of the enemy only
	- (to design)
- Background Systems
	- save system


## Visuals























## Tech Notes

I need to decide on inheritence vs composition, how interactions, save data, and all that other stuff will work. When I think about an object in the game, it is always nicer to think of it as a single script. Like, if I have a pizza on the ground that I want to interact with. It would simply have a Pizza script on it. And all the code important to pizza would be on that script. The thing is, that inheirtance is tricky. Because I can do Node2D -> Entity just fine. But then what if my root node needs to be a character body 2D. Then this wont work. If I did it as a child node, now I have these systems as seperate scritps. Nodes with entire functionalities that have to communicate with each other. Which can be aggravating. I dont want a node for Interactable, SaveData, etc... I just want pizza.gd.

Now I could have two entity classes: Entity & CharacterEntity. They would act exactly the same, but have different roots. This is all because I like it when the root object moves with the object. I dont want a child node to be the thing that actually mvoes and the root just be a Node2D at 0.0.

## Post Tim Talk

I discussed the interaction systems with Tim and came to the following conclusions. First of all, less system more spaghetti would be better here. By that, I mean that I do not want rigid systems that are less error prone, but unable to be flexible to build what I want. Additionally, we want to lean towards "let them do anything and have a default response" over providign custom responses. Thats the high level, now for the specifics.

First of all is the actions taken when interacting. In earthboudn you essentially press a buton to interact no matter where you are standing. So you can be in a field, in front of a plant, a person, etc... What this means is thatyou get some default response most of the time and you dont know what is actually interactable or not. The cons are that of course its not very "helping" but the pros are that attempting ludicrous combos may be rewarding. 

To give examples, lets talk about the basic actions: talk, check, bag (give, use, drop).
- talk 
	- lets the user attempt to talk with anything in the world, or nothing. Ideally, gameplay wise, we would provide a system that uses the first interactable or if none found, use the "area" based dialogue, and then finally use the default dialogue.
- check (inspect, interact, etc..)
	- lets the user attempt to check the object. This is a bit of a generic name for multiple interactions. Maybe its checking drawers. Maybe its an item you can pick up, maybe its a person and you are "checking them out" before talking to them.
	- the biggest issue with this system is that "take" is not seperated. I am considering adding a fourth root action of "take". Because check does not imply you are going to take something. Let me explain this with a few scenarios.
		- #1: there is a pizza on the table. You check the pizza and it says "I should not eat this pizza, it is your fathers". But, what I want to occur is to give the player the option to take or eat the pizza. If they eat it, then maybe the mother freaks out. If they take it, maybe the mother is just confused and makes another one. Essentially infinite pizza at that point.
			- here, I have mentioned two seperate actions: take & eat
			- these are not part of the standard actions. So the question is, how do they appear? You could have it always be a response to "check". So checking would provide the option to eat or take. 
			- alternativley you could make it to where there are more base options and now you can attempt to do: talk, check, take, eat, and bag in any scenario. So you could: take the hobo, eat the cat, etc...
			- the downside of this is that now every action you might ever consider (smell, slap, etc...) would be part of a big command list. The UI would have to be able to handle this well.
			- this means there are now two seperate solutions: a bunch of generic commands, or a couple generics and then check provides the extra.
			- in the discussion with Tim, what we liked the most was not pre providing the solutions but instead rewarding trying wild things. Lets continue this in the next scenario.
		- #2: there is a granny and a cat in her house. You talk to the granny and she talks about how wonderful her cats fur is and how she plans to go to the cat competition. You then go to the cat, and shave it.
			- so here, what was discussed, was that you would go to "bag/clippers/use" and then would try to use the clippers on the cat. Thus shaving the cat. Therefor also allowing you to use any item on the cat.
			- the downside is that people might not htink of that, or you would have to program alot of solutions. What if they used "pizza on the cat" or "shampoo on the cat" or "old tin can" on the cat. You would have the default responses, but only programming sciccors as a reaction to the cat would be kinda boring.
		- what is my gut thinking?
			- rely on item usage as much as possible. For example, in the pizza scenario if I had: talk, check, take as options. Then I could take the pizza. Then go to bag and eat the pizza. To trigger the moms reaction.
			- so that adds a single root action, and relies on item usage.
			- I personally feel that adding as many item usages as possible would be the best.
			- in the cat scenario now you could "take the cat". And have humor later.
- bag
	- ...

***Final Decision***
	- talk, check, take, bag (give, use, drop)
	- droping an item leaves some little sparkle item so you can pick it back up.

- to develop it, I need something along the lines of action_control. This would have the UI and script for an action occuring. Selecting an action here would inform some script (likely player) what the desired action is. They would then use the "interactor" to interact with things nearby and such.


***Post Review With Tim***
- I like idea of things being manually, but it still takes too much code to handle all the scenarios. Not only do you have to connect to all the signals every time, but you also have to do the if (or switch case) on each enum. At the end of the day, it is what it is.
- But it is worth taking a moment to review what could be simplified. I tried a base class where it supports setting up defaults MUCH better than what I was doing before. 


***developers block***





ActionPanel -> PressAction
	Interactor listens for signal
	Interactor checks for interactable
		if found, call interaction function
	Interactor checks area for interactable
		if found, call interaction function
	else
		use defaults

- I am going to keep the UI as signals because signals let me run the game without requiring the full scene setup


Core systems I need to add to prototype
- tools system
- hotbar for tools
- battle system
- save system


***Post talk with Tim***
- Tim liked the idea of the tool system, and understands that its to limit the number of unique interactions.
- Time also liked the idea of the new party system where you can add items to your party. We both kinda agreed that the point system would be cool, but there would be an issue with unlimited slots. Because it really depends on how the party deals damage.
- For now, all the rest of the systems can be built then we will have to prototype the battle system to see what is best.
- Tim talked about this item world system, and I think that is interesting. As a way of upgrading systems. This is where prototyping will go a long way.
- For now, these are the things that we know can be developed.
	- the hotbar system. Tim likes this idea and it makes sense. So that tools and consumables can be saved.
	- updated inventory system to seperate tools, party, and items. As of right now, the idea is that the bag holds everything.
- list of ideas we may try
	- bag has a portal world (where you can enter your bag)
	- dungeon style dimmension to battle and get high level stuff
	- some sort of device in towns to upgrade the level of the town (increasing difficulty too)


There is something that needs design thought. And that is the giving and using of items. In the new system we are basically saying "using a tool on an item" and you could do default text like "you used TOOL on item". And then after that there would be a custom dialogue. This means that we need to pass the dialogue control in the use item down, because the UI will be doing the dialogue creation.

So the issue with this default text, is that... it doesnt know what the interactables are because its a signal that gets emitted. This means that the using of a tool never knows what item its used on. The interactor decides that.

Should tools be a seperate item from enum? or everything just be an item....

So I need to think through the using of items.
Only tools can actually be used ON items. But you can "use" an item, in front of another "item". For example:
	- you used SOAP on the HOBO (tool)
	- you ate PIZZA in front of the HOBO (used item)
As of right now, using an item presumes its going to be "eaten" but I wanted to leave it as used incase I end up wanting to do something custom. 
The first is easy because I can just pass the enum of what item I am trying to use to the instantiated object. The second is harder because I cannot run code because there is no instantiated pizza when you are using something from inventory. This is kinda of why I seperated tools to begin with though. because I dont want custom dialogue for the item being used. But I do want the receiver to be able to detect it. Like eating a pizza in front of the hobo maybe makes him hungry.