This patch makes a LOT of changes, and while they're all changes that make the pack more robust and flexible, they are almost guaranteed to break your project if you don't update it accordingly. **PLEASE READ THE PATCH NOTES**.

## Major Changes
These will break your project if unaddressed. Includes changes to:
- All functions in the `math` module
- All functions in the `parse` module
- All functions in the `raycast` module

Additionally, the `#ss_lib:nonsolidblocks` block tag has been redefined as `#ss_lib:non_solid_blocks`, and the damage type tag `#ss_lib:blocked_by_armor` has been redefined as `#ss_lib:reduced_by_armor`.

### Math Module
Digit Counter
- The `math:digit_counter` function no longer requires an executor to run.
- Its macros have been changed.
  - `$(input_score)` has been redefined as `$(score)`.
    - `$(score)` now requires the selector AND name of the scoreboard objective. It no longer assumes the score belongs to the executor.
    - For example, if you previous wanted to reference the score `test_score`, you would now enter the `$(score)` input parameter as `@s test_score`, instead of just `test_score`.
  - `$(output_score)` no longer exists.
- This function now returns a value instead of assigning it to an output score.
  - To assign this to a score, you would use the command `execute store result score <target> <score> run return run function math:digit_counter {score:<input score>}`. The returned value can be assigned to whatever you want through `execute store ...`.
- The `digit_counter` scoreboard objective no longer initializes, and is no longer necessary for the pack to function.

Exponent Functions
- The `math:power/...` functions will now set the score to 0 if the exponent is less than zero, and 1 if the exponent is equal to zero. Previously, it would set the score to 1 if the exponent was less than or equal to 0.
- These functions also have their input parameters redefined.
  - `$(base_score)` -> `$(base)`
  - `$(exponent_score)` -> `$(exponent)`
  - `$(exponent)`, used by `math:power/integer`, is unchanged.
- The `$(base)` input parameter now must be a selector/target entity AND scoreboard objective, instead of just the name of a scoreboard objective.
- The `$(exponent)` input parameter, when used in `math:power/score`, now must be a selector/target entity AND scoreboard objective as well.

Chance Functions
- Some `math:chance/...` functions have been redefined.
  - `math:chance/score` -> `math:chance/run/score`
  - `math:chance/percentage` -> `math:chance/run/percentage`
- A few new functions exist:
  - `math:chance/run/scores`
  - `math:chance/percentage`
  - `math:chance/score`
  - `math:chance/scores`
  - The `math:chance/run/...` functions should be run when you want to immediately run a command if the chance succeeds, and the other functions should be used when you just want to roll a random chance and return the result.
  - The "scores" functions are used when the chance references two scores: one for the numerator, and one for the denominator. It takes two input parameters: `$(score)`, which is a selector AND scoreboard objective to be used for the numerator, and `$(max_score)`, which is a selector AND scoreboard objective used for the denominator.
  - For example, a `$(score)` score with a value of 10, and a `$(max_score)` score with a value of 100, will roll a 10/100 chance, or 10%.
- All `math:chance/...` functions now return values based on which function is called.
  - For the `math:chance/run/...` functions, whatever value `$(run)` returns is the value that the chance function returns.
  - For all other `math:chance/...` functions, they return `1` if the chance roll succeeded, and return `0` otherwise.
  - Since these functions require input parameters, the return values can't be referenced through `execute if function ...`, but can still be referenced in other ways.
- All `math:chance/...` functions have had input parameters redefined.
  - `$(base_score)` -> `$(base)`
  - `$(percentage_score)` -> `$(percentage)`
  - `math:percentage` now takes only one input parameter, `$(value)`.
  - The input parameters `$(base)` and `$(percentage)` now must be a selector/target entity AND scoreboard objective, instead of just the name of a scoreboard objective.

Other Functions
- The `math:absolute_value` function now requires the `$(score)` input parameter to be a selector/target entity AND scoreboard objective, instead of just the name of a scoreboard objective.
- The `math:percentage` and `math:percentage_score` functions have had their input parameters redefined.
  - `$(base_score)` -> `$(base)`
  - `$(percentage_score)` -> `$(percentage)`
- As you may have guessed, the input parameter `$(base)` now must be a selector/target entity AND scoreboard objective. This is also true for `$(percentage)`, when used with `math:percentage_score`.
- Other functions have also had their input parameters changed, so that `$(score)` now requires a selector/target entity AND scoreboard objective. They are:
  - `math:even`
  - `math:round/...`
    - `math:divide/...`

### Score Parse Module
- All `$(score)` input parameters, for ALL parse functions, now must be a selector/target entity AND scoreboard objective.
    - All `parse` functions will now immediately return a failure if the `$(score)` input is invalid.
        - This can trigger both from an invalid selector or invalid score.
        - This also triggers if the score is undefined or unset.
- ALL `parse:phantom/...` functions are **no longer supported**.
    - They have also been removed from the library files, and cannot be referenced.
    - This is because, with the changes to the `$(score)` input parameter, any parse function can now be used to reference "phantom players".
- All parse functions will now pass along any `return` value from the final function, if applicable.
    - If the final function does not return a value, then a value of `1` will be returned (unless the parse function fails).
    - As mentioned above, if the `$(score)` input parameter is invalid or undefined, the parse function will return a failure.

### Raycast Module
- Raycast functions have had some input parameters redefined. These changes apply for all raycast functions that require these input parameters.
    - `$(run_on_success)` -> `$(run)`
    - `$(run_on_completion)` -> `$(run)`
    - `$(run_on_entity_success)` -> `$(run_block)`
    - `$(run_on_entity_success)` -> `$(run_entity)`
- All "specific" raycast functions (`raycast:block_specific`, `raycast:entity_specific`, and `raycast:either_specific`) have been redefined and moved to a new directory.
    - `raycast:block_specific` -> `raycast:specific/block`
    - `raycast:entity_specific` -> `raycast:specific/entity`
    - `raycast:either_specific` -> `raycast:specific/either`
- Raycast functions now return a value based on whether they succeeded, expired, or failed early due to something else. They also now have a specific order of priority, if they have multiple success/failure conditions, for which conditions are checked first. They are as follows:
    - `raycast:block`
        - Collision with any solid block: Function returns `1`
    - `raycast:either`
        - Collision with any solid block: Function returns `1`
        - Collision with any living entity: Function returns `2`
    - `raycast:entity`
        - Collision with any solid block if `$(solid_block_collision)` = `true`: Function returns `1`
        - Collision with any living entity: Function returns `1`
    - `raycast:specific/block`
        - Collision with a targeted block: Functions returns `1`
        - Collision with any solid block if `$(solid_block_collision)` = `true`: Function returns `-1`
    - `raycast:specific/either`
        - Collision with a targeted block: Functions returns `1`
        - Collision with any solid block if `$(solid_block_collision)` = `true`: Function returns `-1`
        - Collision with a targeted entity: Function returns `2`
    - `raycast:specific/entity`
        - Collision with any solid block if `$(solid_block_collision)` = `true`: Function returns `-1`
        - Collision with a targeted entity: Function returns `1`
    - `raycast:default`
        - Raycast reaches maximum lifetime: Function returns `1`
        - Collision with any solid block: Function returns `1`
    - If none of the above return conditions are triggered by the time the raycast reaches maximum lifetime, the function returns `0`.
    - Living entity means any entity that is an actual living (or undead, I guess) creature, not entities that are projectiles or furniture.
- If the raycast terminates due to collision with a block, targeted or non-targeted, the raycast's particles are not generated on that tick.
    - They are still generated on the final tick if the raycast terminates for any other reason.

## Other General Changes
Tag Groups
- Most block tags have been updated to reflect the most recent game version:
    - `#ss_lib:fence_gates`
    - `#ss_lib:fences`
    - `#ss_lib:flammable`
    - `#ss_lib:glass`
        - Note: Now includes Tinted Glass.
    - `#ss_lib:logs`
    - `#ss_lib:nonsolidblocks`
        - Note: Redefined as `#ss_lib:non_solid_blocks`
    - `#ss_lib:planks_that_burn`
    - `#ss_lib:stripped_logs_that_burn`
    - `#ss_lib:stripped_wood_that_burns`
    - `#ss_lib:vegetation`
    - `#ss_lib:wood_that_burns`
- Most entity tags have been updated to reflect the most recent game version:
    - `#ss_lib:hostile`
    - `#ss_lib:chest_boat`
    - `#ss_lib:illagers`
    - `#ss_lib:neutral`
    - `#ss_lib:not_alive`
    - `#ss_lib:passive`
    - `#ss_lib:tameable`
    - `#ss_lib:throwable`
- `#ss_lib:tameable` now only includes mobs that have a distinct "untamed" and "tamed" state. It no longer includes axolotls, camels, happy ghasts, and striders. Even though they are companions to the player, they can't actually be "tamed" per se.
- New entity tags have been added:
    - `#ss_lib:allies` includes all entities that will attack hostile mobs on behalf of the player. This includes frogs.
    - `#ss_lib:allies_and_players` is the same as the allies tag, but includes players.
    - `#ss_lib:catchable` includes all entities that can be picked up and put into the player's inventory. Right now, this just means all entities you can put in a bucket.
    - `#ss_lib:developer_tools` includes all entities that are primarily used to interact with commands. This includes all "displays", interactions, markers, and mannequins.
    - `#ss_lib:developer_tools_except_mannequin` is the same as the developer tools tag, without mannequins.
    - `#ss_lib:minecarts` includes all minecarts and all blocks that can be put in them.
    - `#ss_lib:rideable` includes all mobs that can be mounted and ridden in vanilla. This includes mobs that you don't have to tame to be able to ride.
    - `#ss_lib:companions` includes all mobs that actively assist the player, or can be collected/tamed. It includes:
        - `#ss_lib:allies`
        - `#ss_lib:catchable`
        - `#ss_lib:rideable`
        - `#ss_lib:tameable`
        - Copper Golems
        - Allays
        - Dolphins
- All "weapon" item tags have been updated to more accurately reflect the current game version.
- Sister tags to `#ss_lib:netherite_weapons` now exist for all other weapon materials.
- The item tag `#ss_lib:special_weapons` now exists, which includes maces and tridents, and will include all future weapons that only exist in a single form, and doesn't have material tiers.
- A new damage type has been added: `ss_lib:absolute`. It cannot be reduced from any source, and will deal damage even to invulnerable entities (such as players in creative mode).
- A new damage type tag has been added: `#ss_lib:true`. It includes `ss_lib:true` and `ss_lib:absolute`. All damage types will bypass all damage reduction except invulnerability (for example, from a player in creative mode).

Other Changes
- The function `null` is now defined, for if you ever want an empty function, or want to run an empty (but still valid) command.
    - This can be referenced just through `function null`. No namespace is required. The game will assume the correct namespace.
    - `function null` is also a valid command that does nothing, but will not cause any compilation errors. It's the shortest "empty" command, that has zero risk of affecting anything else, that I could find.
- Functions in the `run` module no longer require a living executor. They can be executed by the server or datapack and will function fine.
    - They no longer REQUIRE an executor, but will still function the same as before if they are executed by a living entity.
- The dependencies template file has been updated. Datapack compilation was recently changed, so I'm not certain the dependencies files actually work, but it's on my list.
- A few more constant scores are now defined by default.
    - `#const.1000 value`
    - `#const.10000 value`
    - `#const.100000 value`
    - `#const.1000000 value`
    - `#const.-1000 value`
    - `#const.-10000 value`
    - `#const.-100000 value`
    - `#const.-1000000 value`
- Changing a player's SSID with the `ssid:request` function no longer immediate moves over their data stored in `ssid:<ssid> data`. This data was already tracked by `ss_lib`, though, so the data will be updated one tick later, at the latest.