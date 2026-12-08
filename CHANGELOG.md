# Changelog

## 0.2.0

* Update for the new Terraria Archipelago world (1.4.4)
* Replace the achievements setting with the new Early / Normal / Grindy / Fishing options
* Add the new achievements

## 0.1.5

* Fix Slayer of Worlds achievement logical requirements

## 0.1.4

* Fix You and What Army? achievement considering Stardust Armor as a possibility when goal is not Zenith
* Add a set of out of logic rules (AKA yellow checks). List provided by Luna & on the AP Terraria Discord channel

## 0.1.3

* Add Hardmode requirement to Old One's Army Tier 2 and 3

## 0.1.2

* Fix goal and achievement settings not resetting after establishing an Archipelago connection
* Add achievement setting automatic tracking
* Add deathlink setting to tracker + automatic tracking

## 0.1.1

Add PopTracker auto-update support

## 0.1.0

Initial release

* Items: Tracking support for base game progression items
* Locations: Tracking support for base game boss, mini-boss, event and achievement locations
* Archipelago Settings: Tracking support for Archipelago goal and achievement settings
* Logic: Location visibility logic based on Archipelago settings
* Logic: Location accessibility logic based on game state
* Autotracking: Support for automatic tracking of items, locations and settings when connected to an Archipelago server

Note: Right now the achievements setting cannot be automatically tracked because the information is not available in the slot data of the player. This will be added to the Archipelago world at a later date. For now, the setting will be set to "Achievements: All" after connecting. If you are playing on a different setting, you can change it manually in the tracker by right-clicking the icon for "Achievements: All" and then left-clicking the icon for the setting you are playing on.
