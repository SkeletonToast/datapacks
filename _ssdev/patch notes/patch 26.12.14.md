## Library Update
Documented
- changed elixir to use data path header
  - all elixir data is now tracked and will be copied over to new ssids
- changes to descending predicates (changed min vertical speed to max)
- update to gamerule defaults
- fixed gamerule bug
    - previously, manually changing the value of boolean gamerules with /trigger wouldn't work, only toggling it would
- ssid now creates storage location
- if somebody with a pre-existing SSID executes ssid:request, and it succeeds, it will now reset the pre-existing SSID and copy over all data (from SSID itself, at least)
- phantom parsing
- circle node counting change
- elixir advancement added
- interval functions
- distance function
- execute module (not done yet)
    - target urid
    - positioned_range gamerule
- new ssid api functions, renamed functions
- introduction of track_data function
- ssids 0-999 are now reserved when using ssid:request, not just 0-99
  - this is bypassed if the requesting entity has ssl permissions of 5 or higher
- please note: ssid:request should be executed by individuals, so it'll most likely only be invoked through the in-game text box, but ssid:reserve should be executed in the datapack itself, as a way to auto-reserve ssids for datapack creator(s) and friends

# Patch notes begin below
Apologies for the delay in getting this patch out. It is quite a large update, so please be patient if there are any bugs.

## Major Changes
**Elixir**
- With the changes in this update, it is very important that the `ss_lib:_load` function is called BEFORE all instances of `elixir:custom/load_status`, `elixir:custom/load_status_max_amplifier`, and `elixir:custom/monolevel/load_status`. It must be called before all custom load status functions. Otherwise, Elixir will not have the correct count of total statuses, which messes up calculations elsewhere.

**Score Parse Module**
- ALL FUNCTIONS HAVE BEEN RENAMED. This change is intended to make SPM more legible, more clear in its functionality, and generally better-organized. Summary:
    - Functions ending in "_with_macros" are now contained in their own `parse:macros/` directory, and no longer end with "_with_macros".
    - I would imagine nobody was referencing them directly, but the internal functions have been partitioned as well, into `parse:internal/`.
    - Functions no longer have "score" in their name. It's a bit redundant, and does nothing but make the function names longer. I am assuming that everybody who uses SPM knows that they're parsing a score.
    - `parse:score_unended` and sister functions have been renamed to follow the convention of `parse:simple`.
    - `parse:score` and sister functions have been renamed to follow the convention of `parse:complex`.
- A full list of changed function names is below:
    - `parse:score_unended` -> `parse:simple`
    - `parse:score_unended_with_macros` -> `parse:macros/simple`
    - `parse:score_append` -> `parse:append`
    - `parse:score_prepend` -> `parse:prepend`
    - `parse:score` -> `parse:complex`
    - `parse:score_with_macros` -> `parse:macros/complex`
    - `parse:score_increment` -> `parse:internal/increment`
    - `parse:score_recur` -> `parse:internal/recur`
- The old functions are no longer supported, but will be included in THIS PATCH ONLY in order to facilitate a smooth transition. This means that they're still in the code, they will just be removed next patch.

**Fetch Functions**
- `ss_lib:fetch/coordinates` now assigns the xcoord, ycoord, and zcoord scores.
- `ss_lib:fetch/coordinates_precise` has been added, which assigns the xcoord_precise, ycoord_precise, and zcoord_precise scores.
    - It takes an extra input: `$(scale)`, which is the scale of the scores.

### New Functions
This update adds a few new functions, namely:
    - `ss_lib:distance`
    - `ss_lib:interval/global`
    - `ss_lib:interval/entity`
    - `ss_lib:interval/score`

**Distance**
`ss_lib:distance` is used to calculate and return the distance between two entities. It takes only two inputs: `$(target)` and `$(scale)`. The executing entity is assumed to be one of the two entities (since the function returns, so it's pretty easy to just execute this function as some entity), and `$(target)` is a selector for the SINGLE entity that is targeted by this function. It must only select on single entity.

As for `$(scale)`, it's a float representing the scale at which the coordinates are fetched. It is important to note that this behaves slightly differently than it might appear. This value is used as the scale when fetching the targets' coordinate scores, but it is then used as a DIVISOR for the remainder of calculations. For example, a `$(scale)` of 100 will fetch the scores at a 100x scale, but the returned value will be at (1/100)x scale.

I don't often actually return values from functions, so have fun with this one. The returned value exists as output, which can be captured by `execute store` or similar commands.

**Interval**
All `ss_lib:interval/...` functions take two input parameters: `$(interval)` and `$(run)`. `$(interval)` is an integer representing the amount of ticks between intervals, for example, a value of 20 would trigger the specified command on every 20 tick interval. `$(run)` is, of course, the command to be run on these intervals.

`ss_lib:interval/global` performs a command ONLY if it falls on a certain global tick interval. For example, an `$(interval)` of 40 would only run the function if the global tick timer was on a 40 tick interval, that is to say, it is a multiple of 40.

`ss_lib:interval/entity` does the same thing, but based on the Age score of the executing entity. This score is incremented every tick while the entity is alive, so it will accurately reflect the passing of time.

`ss_lib:interval/score` does the same basic thing, of course, but this function lets you reference any score for any entity. It takes two additional input parameters: `$(target)` and `$(score)`. `$(target)` is a selector, `$(score)` is a scoreboard objective. This is the value that's used for the interval check.

### Score Parse Module
**Please see the Major Changes section if you haven't already.**

Decimal with Macros
- Relatedly to last patch, another massive change has been made to SPM: The introduction of the `parse:macros/decimal` function. This function allows you to effectively pass macros through the `parse:decimal` function.
- As well as covering most use cases for `parse:macros/simple`, `parse:complex`, and `parse:macros/complex`, this also means that `parse:macros/simple` is DRASTICALLY more performance-intensive.
- `parse:macros/decimal` functions the same way as `parse:decimal`, it just now takes the `$(macros)` input parameter, which is the same as it's always been.
- This also means means that basically the only use case I had left for the original SPM code is gone. Which is good! This new code is significantly more flexible and performance-intensive. It is a bit sad to see that code, which was really the first notable datapack project I ever worked on, become mostly obsolete, though.
- Of course, the other functions will still be maintained. Even if I personally don't currently use them, they still definitely have use cases that aren't covered just by `parse:decimal` and `parse:macros/decimal`.

Phantom Player Parsing
- Equivalent functions now exist for parsing scores from "phantom players", as in, fake player usernames that don't refer to real players, that are just used to store scores. A good example for this is the `$moon_phase` phantom player. No player is named `$moon_phase` (since you can't start a valid Minecraft username with a dollar sign), so this "phantom player" just stores the value of the current moon phase.
- These functions are stored in a separate `parse:phantom/` directory. All new functions are below:
    - `parse:phantom/simple`
    - `parse:phantom/macros/simple`
    - `parse:phantom/complex`
    - `parse:phantom/macros/complex`
    - `parse:phantom/decimal`
    - `parse:phantom/macros/decimal`
    - `parse:phantom/prepend`
    - `parse:phantom/append`
- All of these functions take the same input parameters as their non-phantom counterparts, as well as `$(target)`. This is the "name" of the phantom player you want to draw from, for example, "`$moon_phase`".

### Elixir
**Please see the Major Changes section if you haven't already.**

- Elixir now adds a single advancement, called "Where The Hell Am I". This advancement is obtained by having ALL elixir statuses applied at the same time. This adjusts according to all statuses that are created through Elixir, so be aware that if you have multiple datapacks that add Elixir statuses, you will need to have all of them active to get the advancement.
    - This only counts statuses that have been initialized in the current session, so it will adjust appropriately every time datapacks are reloaded.
- Elixir data storage now uses the "data" prefix, so that it's easier to select all data. This means that, previously, data would be stored under, for example, `elixir:12345 elixir.lightweight.1.amplifier`. It is now stored under `elixir:12345 data.elixir.lightweight.1.amplifier`.
- An issue has been fixed, that was preventing `elixir:clear_all_statuses` from correctly functioning.
- A few new statuses have been added: Deep Wounds, Immunity, and Occlusion (`deep_wounds`, `immunity`, and `occlusion`, all under the `elixir` source.) All three are monolevel statuses.
    - Deep Wounds will prevent the affected entity from healing, from any source. It constantly reads their health, and if it has increased since the last tick, it will deal "true" (unavoidable) damage that brings them back down to their previous level of health.
    - Immunity prevents the affected entity from having any statuses or potion effects active, positive or negative.
    - Occlusion is like a more thorough Blindness effect, which almost fully covers the affected entity's screen.
- At some point soon, all of these effects will be moved to their own datapack, which will also create in-game ways to acquire these effects.

### SSIDs
API Functions
- A handful of API functions are now provided, to help developers interact with the SSID module. They are: `ssid:api/copy_data` and `ssid:api/track_data`.
    - `ssid:api/copy_data` is used when you want to copy over SSID-based storage between two locations. It takes only two input parameters: `$(source)` and `$(path)`. The source is your datapack's identifier, such as "elixir", and the path is the storage path you want to affect. The function will copy all data stored under the player's previous SSID into the new SSID storage, and clear the old data location.
    - `ssid:api/track_data` is a much easier way to achieve the above. This is a function that should be run every tick, that will automatically copy over players' SSID storage if their SSID changes.
    - PLEASE NOTE: These functions assume that your storage locations are in the format `<source>:<ssid> <path>`.

Other Changes
- SSID now creates a storage location by default, at `ssid:<ssid> data`. It's still encouraged that you use your own storage locations for your own datapacks, but please see the note above about storage location formatting.
- The `ssid:verify` function has been moved, and is now referenced by `ssid:internal/verify`. The `ssid:verify` function, which is invoked by `ssid:assign` and `ssid:request`, now writes the entity's UUID to storage, in the location `ssid:(ssid) data.UUID`.
- SSIDs from 0-999 are now ineligible for `ssid:request`, instead of just SSIDs from 0-99. However, this can be bypassed by a player with a `ssl.permissions_level` score of at least 5.
    - The `ssid:request` function should generally be executed by individuals through the in-game chat box. To reserve specific SSIDs for specific players, you should run `ssid:reserve` in your datapack's load function.

### Execute Module
SSL now has the Execute module, which is intended to expand on the vanilla capabilities of the /execute command, allowing for more complex command execution. It has three sub-modules:
- `execute:anchored/`
- `execute:on/`
- `execute:positioned/`

All functions take `$(run)` as an input parameter (along with others, dependent on the function). This should be the FULL command that is run after being put through the execute module.

**Subfunctions**\
Anchored
- `execute:anchored/body` executes the specified command anchored at a position halfway between the executor's eyes, and feet.

On
- `execute:on/target` executes the specified command AS the player most recently damaged by the player executing the function.
- `execute:on/targets` executes the specified command as ALL eligible players that have been damaged by the executor.
- `execute:on/nonplayer/target` and `execute:on/nonplayer/targets` do the same, but ONLY target non-player entities.
    - The reason it's split up between player and nonplayer is that it's more performance-intensive to calculate the target if it's not a player.

Please note: all of the "on" functions ONLY target entities that the executor has damaged in the last five seconds. This five-second limit is meant to help achieve parity with vanilla, as executing a command `on attacker` will only target entities that have attacked the executor in the last five seconds.

Positioned
- `execute:positioned/over/floor` executes the function at the y-value just above the closest solid block below the executing position. In other words, it finds the "floor" of wherever it's being executed from and executes on top of it.
- `execute:positioned/under/ceiling` executes the function, you guessed it, just below the "ceiling". It checks for the closest solid block above the executing position, and executes right under it.

More functions under the Execute module are in development.

### Gamerules
- The value of custom gamerules can now be changed by those with SSL permissions levels of 5 or higher.
    - This means that the ssl.permissions.level score now does have actually potentially dangerous effects if it's unregulated. By default, players never receive a permissions level score of any higher than 1, so if none of your datapacks change it, you should still be fine. Just MAKE SURE that it remains unchanged.
- Fixed an issue where range-based gamerules were not being initialized with the correct default value. They now initialize the phantom player `$<source>.gamerule.<gamerule>`'s `value` score with the value specified by `$(default)` in `gamerule:custom/load`.
- Fixed an issue where the value of boolean gamerules could not be manually set using /trigger.

### Other Changes
- The Circle module (still in very early development) now counts individual nodes differently. Instead of starting with the highest-numbered node and counting backwards, it starts at 0 and counts up. This means that you can reference the `circle.node` score to cause unique behavior based on which node is being created.
- The predicates `ss_lib:is/descending` and `ss_lib:is/rapidly_descending` have been updated to be more accurate.