## Supplemental / Standalone Packs
Echo Alchemist / The Alchemist / Elixir+ / Imperyal Alchemy / Crucible
    - bunch of new potion effects / ways to obtain them?
    - this could be the thing that removes milk clearing effects
Echo Dancer / Duelist's Dance / Movement+
Firekeepers

## input tracking
- just a sort of note, you can check for double clicks by checking if the residual is under a certain amount when the buffer is 0

## epr update
- directional dashing has new behavior if multiple conflicting movement keys are held
    - if opposite movement keys are held, they just both cancel out
- dashing can no longer be done while on a climbable block

## Elixir+
Vanilla Effects
- Absorption
- Bad Luck
- Bad Omen
- Blindness
- Breath of the Nautilus
- Conduit Power
- Darkness
- Dolphin's Grace
- Fire Resistance
- Freezing
- Glowing
- Haste
- Health Boost
- Hero of the Village
- Hunger
- Infested
- Instant Damage
- Instant Health
- Invisibility
- Jump Boost
- Levitation
- Luck
- Mining Fatigue
- Nausea
- Night Vision
- Oozing
- Poison
- Raid Omen
- Regeneration
- Resistance
- Saturation
- Slowness
- Slow Falling
- Speed
- Strength
- Trial Omen
- Water Breathing
- Weakness
- Weaving
- Wind Charged
- Wither

New Effects - Move over all new effects from Elixir
- disorientation
    - jesus fucking christ
- bleeding
    - rework this one a lil bit
- frenzied
- unnerved / frightened / terrified
- hesitant
- hobbled
- incendiary (monolevel)
- invigorated
- rooted / webbed (monolevel)
    - you could just have a unified "stuck" function and then pass the particle macro to the function with each of the individual status definitions
- tormented
- ideas for new statuses
    - curserot - some kind of wither-esque effect? honestly maybe just rename wither to curserot at that point
    - blossoming - you spread flowers and mushrooms around you (monolevel)
        - could just be cosmetic, but maybe also heals you? or heals others around you?
    - immunity - you're cleared of all potion effects (monolevel) DONE
        - this is possible now! you just have to clear all vanilla effects, and apply the elixir.clear_statuses tag, which will clear everything else
        - have some sort of cool effect when you actually clear anything
    - enlightened - you gain xp at a much higher rate
        - echoes-exclusive: it increases your maximum xp cap
    - bounciness - makes you bouncy
    - slippery - gives you really low friction
    - something that gives you high air drag

Add new status clearing items
- bezoars? salves? poultices?
  - Milky bezoar: clears all positive statuses

Add new ways to apply statuses to others
- Enchantments?
  - Flash Freeze: inflicts freezing effect
  - Whispering: Causes fear buildup
  - Laceration / Bloodletter: Causes bleeding
  - Frenzy: Change so that it causes frenzy buildup on user and victim

Other General Changes
- Milk no longer clears effects or statuses
- partition elixir statuses library - move it into elixir+
- change elixir so that applications have specific ids, so that you can only clear a SPECIFIC application if you want
- maybe change it so that specific statuses can be "built up", for example in ds?
- you could just run a separate function along with the original custom status function, and that would just automatically apply it / increase the amplifier when the player surpassed a certain amount of buildup
- maybe partition all the advanced status configurations into a separate config file that you can just run once, so that you don't have like eleven different parameters for every single status load function
- monolevel/polylevel
- max amplifier, if polylevel
    - alternatively, just say that functions with a maximum amplifier of 1 are monolevel. would be easier
- positive/negative/neutral (whether the status is helpful or unhelpful)
- player-exclusive?

## Talisman
- Maybe rework talisman so that it also takes inputs for a source, and make it more compatible with any other datapack?
    - set it to use storage instead of a score
- this could let you add some basic talismans for homesteader maybe
- add in unequip files for talisman

## Homesteader
- fix scouring stones so that they actually get consumed and do kindling effects
- add different day titlecard styles. everything below is JUST ideas
    - default: "monarch", echoes-style
    - "modernist" - sleek and whatnot
    - maybe just like "DAWN 3" and "DUSK 7" or whatever
        - "arena" potentially - shows like player kill counts, deaths, stuff like that
        - maybe scary style, it says like "you have survived X days" or whatever
    - "citrus" - cutie, slice-of-life style
    - "majora" - majora's mask style
    - "hardwire" - cyberpunk style?
    - "local" - weather channel style, little forecast for the day maybe
    - "overgrowth" - very planty and worn-down
    - "meadow" - flowery but cutesy instead
    - "wayfarer" - depends on player's biome location!!! could be super fun!
        - Day 1 - Barrens
        - Day 35 - Wilds
        - Day 14 - Marsh
    - "sunfall" and "moonfall"?
- add "advents", regular intervals where you can expect something to happen
    - natural events will probably happen at these intervals
- add some kind of "vendetta" system? you can designate specific other players as friends or foes, and that value would be taken over your oath relationship to them when testing if somebody is an ally
- let players set their birthdays

## Armory
- maybe create some mathematical way to decrease effective armor? it would calculate how effective armor should actually be and just give you a flat reduction based on it

## Talisman
The current talisman system is good, and will work just fine for echoes, but it honestly might be good to make it into a solo library
- instead of relying on banks and numerical ids, it would just do the gamerule thing of having string ids, and it would use storage to check whether or not players have a certain talisman equipped
- part of the unequip process would be clearing their data for specific talismans, so you could either create a score that defines if they have it equipped, or just check storage
    - there should probably be some easier way to do it than to check for storage every single tick, especially if you're checking ALL talismans for EVERY character. that'd just nuke performance

## Echoes
Priority
- talismans
    - actually make them
- rallying
- elixir effects
- oath effects
- radiation
- exhaustion

base mind magic
- cool healing idea, expend one level (or a set amount of points) by double tapping right and left at the same time, and it heals like a heart
- double tap sprint to instantly go to max sprint speed, but costs a level
- draining xp to do skills has some kind of lasting effect, like if you use a lot of skills in quick succession, you get like "memory sickness" or something, and continue to hemhorrage xp for a time after that
    - make a unified xp drain function

Changes
- add cosmetic particles for super sprinting
- let skeletons mount nearby spiders
    - maybe just a new mob, like a zombie/skeleton cavalier? could mount a bunch of different stuff
- maybe think of fun new features for monarch mode
- why do guns do so little damage??? this is not correct
- let certain raiders use guns instead of crossbows lol
    - maybe captains?
- relatedly maybe have a random chance for raiders to attack you at sea
- look for opportunities to move things to post functions
    - as a general rule: things should be in post function if they do not affect other parts of the datapack. if any sort of attribute or anything is applied, and it doesn't feed into something else, put the whole calculation into post function
    - think of proficiency
- maybe add some kind of "inspiration" stat that would be like a general all-purpose buff thing
    - if it was over a certain amount, maybe it would enable surge sprinting for the user?
- figure out a system for oath relations / rallying
- finish oath effects
- track player "attendance" over a month, and use it to downscale stipends if they weren't online very much
    - alternatively, maybe they just have to do a certain amount of tasks for their oath to actually get their stipend
- rename items
    - rename cocoa beans to something else
        - something coffee-ish
    - rename mending to frail mending or something
- make some sort of mechanic or item that makes you immune to void damage
    - astyrian shadowshield
- make sure luck chance function actually works
- finish the creaking changes you were working on once upon a time
- FINISH NEW ELIXIR EFFECTS
    - honeyed: slows you if you aren't an Ardent, increases healing if you are
- have some sort of settings menu where you can more easily trigger things without having to know the variable names
    - also add in a way to change your aegis theme thru there
- why doesn't aegis self visibility work when it's disabled?
    - FIXED KIND OF: aegis nodes now only render if you're more than a certain distance away
        - this does have the side effect of also not rendering for other people who are very near to you
    - once circle module is polished, try with that. it now has capability to run things based on which node you're at, so you could actually do an effective multicolored theme
- make it so that when you use coal on a campfire, it also creates a trail to all nearby linked campfires
    - also just let campfires link lol
- change totems somehow
    - maybe make them so that you still die, you just don't lose anything?
    - i don't really remember why i thought it was so necessary to change totems
        - probably just because i think totems are cheap and lame in pvp
- CHECK ON BIOME PREDICATES REFERENCES!!!
    - at LEAST temperature is affected, probably more.
    - if you have to get rid of the terralith biomes, maybe just have an auxiliary datapack that has a bunch of updated function definitions including other worldgen biomes. you can set them to replace:true so that they override the default echoes tags
- add some way to store xp, maybe in knowledge books? even though you can store xp between characters, you do still lose that extra xp when you die, so having a way to intentionally store xp might be good
    - there would have to be some amount of cost involved. maybe you could just craft knowledge books with lapis or something, and that would let you store however much
    - lossless xp storage would just trivialize the whole dilemma
- add custom functional blocks
    - heater for hot springs
        - water that's detected to be a hot spring heals you better or something, think of botw
        - could just be a campfire tbh
            - though probably don't do this because that would make healing too easy when exploring
    - cultivator?
    - fermenter?
    - crucible?
        - used to make draughts
- exhaustion?
    - when night falls, you start accruing stored exhaustion if you're not in bed. this stored exhaustion continues increasing throughout nights, and is only applied when you wake up (or if you just reach a certain amount, where you pass out.)
        - this just means that, the later you go to bed, the more exhausted you become in the morning.
        - sleeping will still decrease exhaustion, but 
    - exhaustion can't make you pass out in combat, but you'll pass out basically instantly afterward
    - passing out is essentially the same as dying, but you have a period of like 30 seconds before you "die" for real. if you aren't killed in those 30 seconds, you respawn, but keep most (or all) of your items.
- add new movement mechanics? idk what
- add "Regalia" enchantment, and just slap all the special per-item effects for regalia gear on there
    - maybe make this into split enchantments for the different item groups
    - obviously, this should not be obtainable in survival. even if you could obtain it, it wouldn't matter because you wouldn't be able to just create regalia items
- maybe the way to add feats and the like is to let you pay instructors to "teach" you certain skills or whatever
- consider having a "disciplined" stat. this could just be your highest stat, and since it's your highest, it gives you extra effective attributes with that stat or whatever. this would help decrease the gap between people who are focused on a certain build, and people who are just strong enough that they can have high scores in every stat.
    - consider this: you're running mainly a dexterity build. you want some mined materials, but you don't really want to do it yourself. however, somebody who's running mainly a strength build is able to mine really fast, so they sell things like that for decent prices, so you buy from them.
        - you could gather materials yourself, but it becomes worthwhile to pay somebody specialized to do it instead.
    - i think this would be better done by having some sort of more-permanent equivalent to Emblems, which lets you actually class into multiple professions
        - damn i really kind of made a perfect class system in cedarfell huh
- make collision module for raycasts
- make familiars module
- make characters module
- add soulsian subtitles for when you get a status effect
- add proficiency /damage dealing when you enter combat MAYBE
- add contagion enchantment
    - spreads negative potion effects when you attack others
    - maybe add this to elixir+ instead
- make monster duplication use luck rates from nearby players
- add morning and night autoteleporters, that send you back to wherever you activated them when the morning or night comes
    - maybe this is part of portal stones
- certain weapons do extra backstab weapons
- relatedly, add covert weapon property
    - in order for this to be useful in its own right, you'd have to also have some way to detect weapons on other players. maybe this is the assess skill?
    - not 100% sure what this would do. see concealed weapon talisman for alternatives

talismans
- "concealed weapon"? it's a talisman until you're entered into combat with no weapons in your hotbar
    - This could also just be like a combat art! you could equip any sidearm weapon (or maybe just any weight 1 weapon) with the "conceal" combat art, and then using it would equip it as a talisman
- add some way to disable talisman effects for other players (havoc themed?)

exhaustion
- sources:
    - not sleeping for a while
    - spending time at low food
    - spending time at low health / taking damage
    - spending time in extreme temperatures
    - sprinting or swimming for long periods
- remedies:
    - sleeping
    - (temporary) being at full food
        - reduces the effects of exhaustion while true, but does not actually reduce exhaustion
    - (temporary) being at full health
        - reduces the effects of exhaustion while true, but does not actually reduce exhaustion
    - being in a sanctuary location
- think of exhaustion as actually pretty similar to Fear in SS6. it doesn't outright discourage exploration, but it does punish carelessness while exploring.
    - if you find that exhaustion punishes exploration too heavily, and might actually discourage players from exploring, scrap it altogether.
    
funsies
- cook up some starting loadouts (see new armor section on doc)
    - definitely do this for the beta

## Echoes Concentration Stats
- The Concentration system would be a system that adds additional effects based on which of the player's stats is the HIGHEST (excluding resolve). This would grant an effective feat, regardless of their actual level in that stat (though it might be wise to say you have to have at least 30 or something in the concentration stat). This would better reward people who are pursuing focused builds.
    - Strength: Greatly increased mining speed
    - Dexterity: enhanced movement? idk
    - Vitality: Greatly increased overall endurance
    - Mind: Gain experience when using specially enchanted gear?
    - Tact: Your proficiency is shifted to match a better profile?
    - Soul: Extra maximum aegis?
- An alternative would just be to say that players get a flat bonus to their concentration stat. This would be less interesting, but could better achieve the goal of closing the gap between low-level focused players, and high-level players with spread-out stats.
    - For example, if a player who has 40 strength is focused on strength, maybe they'd just be given enough of a boost to get to 50, so they can get the benefits of having a higher stat without actually being there yet.
- THE CONCENTRATION SYSTEM ONLY WORKS IF THEIR CONCENTRATION STAT IS SIGNIFICANTLY HIGHER THAN THEIR OTHER STATS.

## Armory
- test attack speed cap to ensure functionality
- come up with more efficient properties system
    - actually the nbt format is basically as efficient as i could hope for
    - maybe the only change would be just get rid of the properties sub-heading?
        - before: `weapon:{properties:{properties:['property1','property2'],active:['mainhand','hotbar']}}`
        - after: `weapon:{properties:{type:['property1','property2'],active:['mainhand','hotbar']}}`
            - no idea if it would actually be any more efficient but it might look slightly cleaner? who knows
            - maybe you could also change the properties.active list to be actual inventory slots. so you could just check to see if the weapon has the active data component, then execute a check function with the provided inventory slots
                - `weapon:{properties:{type:['property1','property2'],active:['weapon.mainhand','hotbar.*']}}`

## Library
- holy shit??? environment attribute number providers???? that's huge are you kidding me

- change as many helper functions as you can so that they don't require a living executor to run
    - it is also worth considering, though, that some of these functions would be used to run a function as an entity, so it might be useful to keep the executor
        - this would be pretty guaranteed though. just run the helper function as an entity and whatever the output function is will run as the executor
- relatedly, change functions to use the return function, so you can just return them to whatever data value you want
    - and change all current instances of return fail to return a success if applicable, just for good practice
- change parameter names to be simpler, for example, change output_score to just output where applicable
    - i am assuming that anybody using this developer library can figure out what to do.
- relatedly, maybe add little blurbs in functions that notes what the input parameters do, so even if people aren't sure/don't have access to the documentation, they can figure out what they need to pass and what they need to be aware of
- actionbar queueing

- NEW PARSE FUNCTION!!!
    - lets you specify the amount of inputs, and will recur and output those one by one into the final function as "value1", "value2", etc.
    - the input of amount of inputs will recur upon itself and append
    - or. i mean. if it's unended you could just assign scores to data storage and run the function with that. but that wouldn't let you use macros super easily
        - until you find a use for this new function, probably just do that
    - this would be hard because i'm not sure if you could pass numbers to be used as macros in later functions
        - one alternative would maybe be putting everything in an array?
- have some equivalent function that lets you compute accurate attribute multipliers, instead of adding flat values
- make interval function, that you run every tick, and will run your specified command if GameTime is on a certain interval
- add decimal multiplication function
    - scale must be the same for all inputs
    - inputs: base, factor, and "e" (10^(e)), so 0 means it's a scale of 1, 1 means a scale of 10, -1 means a scale of 0.1
        - this is the scale at which the scores are represented. if the score value is 15 and it represents 1.5, the scale is 10, so e is 1
    - formula would be: base * factor / 10e$(e)
- add general scores that store ssids, that allow you to store entity relationships beyond what is stored in vanilla (like player targets) (maybe call these urids? come up with some name for it)
    - target
        - when the player deals damage, execute as all players on attacker. if attack has ssid equal to damage dealer ssid, then damage dealer gets that person's ssid as their target ssid
    - (homesteader) best friend awww
    - (homesteader) town leader?
- see if you can find some places where advancements made more sense than tags
- make sure all called actionbars still work with the changes i made to the quotation marks
- add contingency for making sure ssl doesn't run twice in one tick / doesnt reload twice
    - most subfunctions already have contingencies in place for this
    - this is really just so that it's easier to distribute datapacks like Homesteader without installing SSL as well
        - just remember that all datapacks have dependency functions now, so if you don't have SSL installed, it's really easy to figure out how to do it. it literally links you to the download page if you try to run any other pack without SSL
        - you can probably also just set it so that downloading a version downloads that version and its dependencies, and you just drop them both in datapacks
- Circle calculation module
- Collisions obv
- more math functions that just use the built in storage math functions, but for scores
- use math functions to add a distance calculation module, which returns the distance between two points / entities
  - you can pretty easily do this just by using sqrt and finding hypotenuse between two sets of coordinates
- add some kind of pulse healing? could just be neat, idk if i'd ever use it
    - i mean a function that instantly heals a certain amount, but it'd allow increments less than instant_health
- add actionbar system to github feature breakdown
- add dev functions to pulse remove components and then restore them, like glider or interactable, so people can like force-stop them. for interactable, if you can, only restore it when the interact key is no longer being input
- maybe add something to the actionbar system where you can specify score display formats? or like you can specify that scores should all be a specific amount of digits

NOTE ABOUT THE CIRCLE PROBLEM!!!! it appears to be specifically related to running the function through other functions! invoking a circle by calling a function works fine, but NOT when calling it through a parse function, even if the final circle does not even use the parsed score. calling it through multiple functions also works fine, so either it's something with the parse function specifically, or maybe just something else about passing macros. no idea. LOOK INTO THIS!!!
    - Another note: It seems to be something with the nodes. Running multiple instances of circle draw doesn't give any error unless the node counts are DIFFERENT. maybe the nodes are just not getting cleared between instances?