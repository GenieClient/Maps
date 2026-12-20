#debug 10
# POWER TRAVEL SCRIPT FOR GENIE 4 ~ TRAVEL TO / FROM ANYWHERE IN DRAGONREALMS
# START SCRIPT FROM ANYWHERE IN THE GAME *(OR SHOULD BE ABLE TO IN THEORY)
#
# REQUIRES EXPTRACKER PLUGIN! MANDATORY!
#
# Inspired by the OG Wizard Travel Script - But made 1000x better w/ the power of GENIE
# Originally written by Achilles - Revitalized and robustified by Shroom
#
# Updated: 12/20/26
var version 5.6.5
#
# MAIN FEATURES:
# - START SCRIPT FROM ANYWHERE IN GAME - TRAVEL TO ANY MAJOR LOCATION
# - SIMPLY CHOOSE YOUR DESTINATION ex: .travel cross
# - SHOULD WORK TO TRAVEL TO / FROM ANY MAJOR AREA / CITY OF THE GAME
# - AUTO HANDLES ALL FERRY / BARGE / MAMMOTH TRAVEL LOGIC BETWEEN LOCATIONS
# - KNOWS HOW TO AUTO-NAVIGATE OUT OF ALMOST ANY MAZE AREA / PUZZLE AREAS ETC
# - TAKES CERTAIN SHORTCUTS IF YOU HAVE THE NECESSARY RANKS (ATHLETICS)
# - AUTOMATICALLY USES GUILD BUFFS THAT BOOST ATHLETICS / USES CLIMBING ROPES IF YOU HAVE THEM
# - USES PLATINUM PORTALS TO TRAVEL BETWEEN CITIES IF PLATINUM ACCOUNT
# - USES THIEF TUNNEL SHORTCUTS
# - SPECIAL LOGIC FOR TF - TAKES HARAJAAL SHORTCUT FROM FC (ONLY IN TF)
# - HANDLES DARK ROOMS WITH GUILD DARKVISION / CHECKS FOR GATHZENS ITEMS / Lanterns etc..
#
# USAGE:
# .travel <destination>
# OR
# .travel <destination> <room number>
#
# EXAMPLE:
# .travel shard  - Travel to Shard
# .travel cross - Travel to Crossing
#
# YOU DO NOT HAVE TO TYPE THE FULL CITY NAME - USUALLY THE FIRST 3-4 LETTERS IS ENOUGH
# YOU CAN ALSO USE "NICKNAMES" OR SHORT NAMES ie: HAVEN / HIB / THRONE / FC
#
# ADVANCED:
# .travel shard 40  - Travel to SHARD - THEN move to ROOM 40 in Shard
# .travel boar 25  - Travel to BOAR CLAN - THEN move to ROOM 25 in Boar Clan
#
# TO MOVE TO AN EXACT ROOM NUMBER/LABEL IN A CERTAIN MAP
# YOU MUST KNOW THE "DESTINATION" MAP THEN CHOOSE AN EXACT ROOM NUMBER / LABEL IN THAT MAP
# OR SIMPLY CHOOSE A FINAL CITY / DESTINATION AND SCRIPT WILL TAKE YOU THERE
#
#############################################################################
# FINAL DESTINATIONS YOU CAN CHOOSE: (Choose any of the following)
#
# Crossing | Arthe Dale | West Gate | Tiger Clan | Wolf Clan | Dokt | Knife Clan | Kaerna
# Stone Clan | Caravansary | Dirge | Ushnish | Sorrow's | Beisswurms | Misenseor | Leucros
# Vipers | Malodorous Buccas | Alfren's Ferry | Leth Deriel  | Ilaya Taipa | Acenemacra
# Riverhaven | Rossmans | Langenfirth | El'Bains | Therenborough | Rakash | Fornsted
# Zaulfung |  Throne City | Kerleor | Hvaral | Haizen | Oasis | Yeehar | Muspar'i
# Shard | Horse Clan | Fayrin's Rest | Steelclaw Clan | Spire | Corik's Wall
# Ylono | Granite Gargoyles | Gondola | Bone Wolves | Germishdin | Fang Cove | Wyvern Mountain
# Raven's Point | Ain Ghazal| Outer Hib | Inner Hib | Hibarnhvidar | Boar Clan
# Aesry Surlaenis'a | Ratha | M'riss | Mer'Kresh | Hara'jaal | Taisgath
#
############################################################################
#
# THIS SCRIPT PARSES  YOU ARRIVED!    when finished
# If calling travel via another script, you can match off of:
# ^YOU ARRIVED\!
# ie;
#
#  put .travel cross
#  waitforre ^YOU ARRIVED\!
#
##########################################
#                                        #
#       ADJUSTABLE VARIABLES             #
#                                        #
##########################################
##########################################
##    ARE YOU A CITIZEN OF SHARD?       ##
##        CHOOSE yes or no              ##
##     FOR SHARD GATE AT NIGHT          ##
##   NOT NECESSARY TO SET AS SCRIPT     ##
##  WILL CLIMB SHARD WALLS IF IT CAN    ##
     var shardcitizen yes
##########################################
## MULTIPLE CHARACTER SUPPORT FOR SHARD CITIZEN VARIABLE
## (IF using this on multiple characters and want DIFFERENT shardcitizen variables for each)
## YOU MUST CREATE GENIE GLOBAL VARIABLES - char1 / char2 / char3 / char4 etc.. IN GENIE FOR THIS FEATURE TO WORK
## EX. type into genie:  #var char1 Bob  - to create global variable for char1 - then repeat for each character
## type: #var save - when finished to SAVE variables
## Then just set the variables below according to what each character's status should be
if ("$charactername") == ("$char1") then var shardcitizen yes
if ("$charactername") == ("$char2") then var shardcitizen yes
if ("$charactername") == ("$char3") then var shardcitizen yes
if ("$charactername") == ("$char4") then var shardcitizen yes
if ("$charactername") == ("$char5") then var shardcitizen yes
if ("$charactername") == ("$char6") then var shardcitizen yes
if ("$charactername") == ("$char7") then var shardcitizen no
if ("$charactername") == ("$char8") then var shardcitizen no
if ("$charactername") == ("$char9") then var shardcitizen no
if ("$charactername") == ("$char10") then var shardcitizen no
##########################################
##  ADJUST THE ATHLETICS RANKS BELOW    ##
##      TO USE CERTAIN SHORTCUTS        ##
##  THESE ARE PRE-SET TO CONSERVATIVE   ##
##  NUMBERS TO BE ON THE SAFER SIDE     ##
##   AND ACCOUNT FOR BURDEN/STRENGTH    ##
## ADJUST THEM LOWER AT YOUR OWN RISK!  ##
##  CERTAIN AREAS CAN BE UNFORGIVING    ##
##   IF YOU END UP STUCK SOMEWHERE      ##
##                                      ##
## TELLS THE SCRIPT WHAT SHORTCUTS      ##
## YOU CAN TAKE AT CERTAIN ATHLETICS    ##
##                                      ##
##  IF you are joined in a ~GROUP~,     ##
##  You WILL take public transportation ##
##########################################
############################################
## RANKS TO USE ROSSMAN'S SHORTCUTS       ##
## TO SWIM THE JANTSPYRE RIVER            ##
## NORTH IS ~SAFE~ AROUND ~200+ RANKS     ##
## NORTH possible ~180 w/ NO BURDEN/ARMOR ##
## SOUTH IS ~MUCH~ EASIER, SAFE AT ~90    ##
    var rossmannorth 200
    var rossmansouth 100
###########################################
##  RANKS TO SWIM THE FALDESU RIVER      ##
##  HAVEN TO NTR OR VICA VERSA           ##
##  SAFE = 190 - 200                     ##
##  POSSIBLE = ~160+ w/ NO BURDEN/ARMOR  ##
    var faldesu 190
############################################
##  RANKS TO SWIM THE SEGOLTHA RIVER     ##
##  TIGER CLAN TO STR OR VICA VERSA      ##
##  THIS IS VERY TOUGH SWIM! CAREFUL!    ##
##  DON'T SET TOO LOW - CAN GET STUCK!   ##
##  SAFE= 560+ | BUFFED & STRONG= ~540   ##
    var segoltha 570
##########################################
## RANKS TO CLIMB UNDERGONDOLA SHORTCUT ##
## POSSIBLE AT ~480+ W/ BUFFS & ROPE    ##
## ~510 - 530 IS GENERALLY 'SAFE'       ##
## IF ENOUGH STRENGTH / LOW BURDEN      ##
## AUTO-CHECKS TO USE A ROPE UNDER ~620 ##
    var undergondola 520
##########################################
##########################################
## RANKS TO USE UNDER-SEGOLTHA TUNNEL   ##
## THIEF ONLY TUNNEL FROM XING TO STR   ##
## 35 MIN w/ 0 BURDEN - 50+ is SAFE     ##
    var undersegoltha 50
##########################################
##########################################################
## RANKS FOR VELAKA DESERT SHORTCUT TO MUSPARI          ##
## THIS IS THE HARDEST SHORTCUT IN THE GAME BY FAR!!    ##
## IT HAS BEEN TESTED AND WORKS BUT NOT ALL THE TIME!   ##
## YOU ~WILL~ DIE IN THE DESERT IF YOU GET LOST!        ##
## 780+ ATHLETICS ~BARE MININUM~ NEEDED FOR THIS!!      ##
## 900+ ATHLETICS IS "SAFER" - 1000+ SAFEST             ##
## EVEN WITH CAPPED ATHLETICS THIS IS STILL DANGEROUS!! ##
## EXTREMELY HIGH RISK! CHANCE AUTOMAPPER MAY GET LOST  ##
## MAZE-LIKE AREA, DESERT WIND CAN BLOW YOU AROUND      ##
## AUTOMAPPER CAN POTENTIALLY GET LOST                  ##
## WHILE YOU DIE FROM HEAT STROKE                       ##
## SCRIPT ATTEMPTS TO AUTO-RECOVER BUT NOT FOOLPROOF!   ##
## SET TO 2000+ TO SKIP DESERT SHORTCUT AND USE FERRIES ##
## USE THIS AT YOUR OWN RISK! VERY DANGEROUS!!!!        ##
## USER HAS BEEN WARNED!! WATCH CLOSELY USING DESERT    ##
## SET TO 2000+ TO SKIP USING THIS SHORTCUT COMPLETELY  ##
    var muspari.shortcut 2500

###########################################
#### END OF VARIABLES!!!
#### DONT TOUCH ANYTHING BELOW THIS LINE
###########################################
###########################################
# CHANGELOG - Latest Update: 12/20/26
#
# - Fixed another bug in STOW logic with no WEAR gosub, now uses the PUT gosub
# - Also fixed bug opening containers if it tries stowing but container is closed
# - Found a "goto retry", retry does not exist, removed label from retreat2
# - changed all #log calls to %scriptname.cmd (found two references to ubercombat in those callouts)
#
# - Fixed bug in STOW logic and added missing UNLOAD sub
# -   Found 2 missing close parens while reviewing the PR ~Hanryu
# -   There's no such label as USHNISH_AT_ZONE it's USHNISH_GO_ZONE ~Hanryu
#
# - Fixed bug in checking Plat / Premium time
# - Fixed bug in Plat Portal travel (case sensitivity)
#
# - Fixed bugs in Traveling Segoltha River NORTH and SOUTH, in case mapper glitches out showing wrong roomid
# - Fixed multiple bugs with Ferry Logic
# - Fixed bug with Destination var being reset by AUTOMOVE function causing script errors
# - Fixed some formatting for Genie 5
# - Fixed Stowing Logic when "stow right" is used and main bag is full,
# - will convert 'right' to $righthandnoun so no issue with "put 'right' in my bag"
#
# - Fixed bug with script sometimes thinking you were already on a ferry when just waiting at the dock
#
# - Added case-insensitive for Destination
# - Fixed bugs with not recognizing the Destination sometimes
# - Added support for starting from multiple "Submaps" that travel didn't recognize before
# - ie map 8a, 2a, 90a, 98a, 7c, 7a, etc - So should now work from almost any map in game
# - Fixed bugs traveling on mammoths from FC / Ratha / Acenamacra
#
# - Now does #mapper reset at startup in case current automapper map is not the map we are actually on
# - Fixed bug traveling through Mistwood Forest mini-maze from Haven WGate into Rossman causing script crash
# - Fixed bug traveling on the long dusty road west of Theren into Ker'leor
#
# - Robustified Ferry / Mammoth travel logic
# - Added missing description for Alfren's Ferry that could cause ferry logic to bug out
#
# - Fixed Logic traveling to and from M'riss in TF (There is no airship)
#
# - Robustified FERRY Logic - should fix bug sometimes getting on ferry and immediately getting off in a loop
# - Should stow anything in hands before ending script

# - Re-Added trying to pull out a heavy/braided rope when climbing undergondola under 600 ranks
#
# - Fixed several bad checks for NOT TF which would cause infinite loops for PLAT users in some areas
#
# - Changed most leftover PUT <DIRECTION> commands to GOSUB MOVE <DIRECTION>
# - Changed "FORD" label to "FORF"
# - Robustified several checks for GAME = DR so it doesn't false positive on other game instances
# - Various other tweaks and code cleanup
#
# - Robustified FERRY travel FROM Ratha TO MAINLAND for NON-PREMIUM PRIME users
# - FIRST - Will check for MAMMOTHS - IF MAMMOTHS ARE UP WILL TAKE MAMMOTHS - FC - ACENAMACRA
# - IF NO MAMMOTHS FOUND - WILL RUN TO DOCK AND CHECK FOR SKIRR'LOLASU
# - IF NO SKIRR'LOLASU - WILL PAUSE THEN CHECK FOR MAMMOTH AGAIN
# - WILL RUN BACK FORTH BETWEEN DOCKS - AND TAKE THE FIRST TRANSPORT THAT ARRIVES
#
# - Heavily Robustified Ferry (NPC Transportation) Travel
# - SHOULD now support starting Travel when ~already on a ferry~
# - Should work whether Auto-Disembark is ON or OFF
# - When traveling on a ferry, which now echo the name of the Transport you are on
#
# - Robustified PLAT PORTAL usage
# - Streamlined and further robustified Light Source checks
#
# - Fixed bug in Light Source checks - Some subs were still using OLD random movement routine which didn't account for dark rooms
# - Robustified Gaezthen Checks - Should now check for multiple different gaezthen types when searching for a Light Source
#
# - Fixed bug in starting script from 'Zaulfung, Crooked Treetop' causing infinite loop
# - Robustified Travel INTO Zaulfung
# - Added feature for TRAVEL DRAGON at end to show where script was started from
#
# - Fixed intermittent bug in travel when moving from Map 69 to 123
# - Should now micro pause and mapper reset to fix issues with sometimes showing Map == 0
#
# - Added Escape from Shard Favor Area detection (if script is started in there)
# - Added Burden check to beginning info check (sets your current Burden level 0 - 11)
# - Added Burden check for FALDESU RIVER
# - If BURDEN IS TOO HIGH at lower ranks (<200) - will auto TAKE FERRY (Even if you set the Faldesu var low)
# - Will probably expand on this in future updates - mainly for SEGOLTHA RIVER
#
# - Added micro pauses to AUTOMOVE_RETURN - In attempt to fix intermittent problematic issue
# - In some cases, AUTOMOVE would return TOO FAST after moving into a NEW MAP and automapper would still be registering the OLD zone id
# - The script would think it was still on the OLD map and try firing a roomid for the old map, then automove would get confused by an invalid roomid
# - So far this fix seems to be working well. But maybe a #mapper reset could be used in some instances
#
# - Robustified Travel to Rossman / Swimming Faldesu River
#
# - Added check for Athletics.Ranks at start of script
#   - If not present should attempt to reset it and throw a message
# - HEAVILY Robustified Random Movement Engine
# - Added item checks for dark vision Sub (items that produce light)
# - Speedups across many subs - Script should run a bit faster overall
#
# - Fixed travel issue from Shard to Stone Clan
#
# - Fixed issue in taking Thief tunnels into Shard
# - Speedups in different parts of script
# - Fixed several different bugs
#
# - Robustified Random Movement engine so script can recognize/escape from more obscure exits when first starting script in an unknown room
# - Fixed bug when starting Travel from inside the Raven's Court
#
# - Fixed several issues with PLAT PORTAL travel
# - Specifically when traveling to Rossman and Mriss - that could cause an infinite portal loop
# - Cleaned up echoes in several areas
# - Fixed bugs in Random Movement engine
#
# - Cleaned up STOP_INVIS label - Added several more checks and removed unnecessary labelsS
# - Speedups in several areas
#
# - FIXED SHORTCUT TO MUSPARI THROUGH THE DESERT
#
# - ADDED LOGIC FOR ROSSMAN'S ROPE / BRIDGE
# - WILL NOW AUTO-DETECT WHETHER THE BRIDGE OR ROPE IS UP AND TAKE EITHER ONE
# ( SINCE THERE ARE STILL MAP DIFFERENCES BETWEEN TF / PRIME )
#
# - Overall Speedups to Script
# - Better auto recovery from automapper fuckups
#
# - AUTO-SETTING CONTAINER VARIABLES
# - Removed hardcoded container variables in script for stowing (Stow Backpack etc)
# - Script will now do a quick 'inv container' at startup to see what containers you have
# - Will Auto-Set up to 3 main containers variables it sees
# - Will recognize any common 'big container' like backpack, duffel, rucksack, carryall, et
# - This removes the need for users having to worry about setting container variables or use for different characters etc.
#
# - Fixed bug in setting Guild
#
# - Fixed a bug causing a lockup/genie crash when taking public transport
#
# - Will Climb walls to enter Shard from the West/South/North if you have 350+ Athletics
# - Robustified Travel from Muspari/Fornsted area
#
# - Script should now run faster overall
# - Streamlined Travel from Map 68 (South of Shard) - Should Climb Walls into Shard if enough Athletics
# - Fixed a couple various bugs
# - Tweaked Log echo
#
# - Fixed bug in Travel back from Aesry
# - Added new Destinations - Oasis / Haizen
# - Added Shortcut to/from Muspari if you have enough Athletics
# - Fixed several bugs in the Info Check for coins for taking ferry
# - Fixed bug with Travel to Throne City
#
# - Removed Info check at very beginning, will only check if needing to know guild or traveling on ferry to check coins
# - Fixed bug with Travel from Shard to Cross from recent map update
#
# - Added Destination: Ushnish (Temple of Ushnish past Gate of Souls maze)
# - Added Destination: West/WestGate (west gate of Crossing)
#
# - MAJOR UPDATE - ADDED SUPPORT FOR STARTING SCRIPT FROM PRETTY MUCH ANYWHERE IN ELANTHIA
# - SHOULD NOW AUTOMATICALLY ESCAPE FROM MAZE AREAS / PUZZLE AREAS AND OTHER HARD TO ESCAPE FROM PLACES!
# - Includes Gate of Souls/Fangs of Ushnish - Maelshyve's Fortress - Abyssal Descent - Muspari Maze and more
# - Meaning you can start the script while completely lost even in a maze or puzzle area and it should still get where you need to go
#
# - ADDED PORTAL TRAVEL FOR PLAT - AUTO CHECKS if you have enough time for portals and if so should take portals to travel between major cities
# - Heavy robustification to Segoltha and Faldesu River travel - both North and South
# - MAJOR update to Random Movement Logic - And complete overhaul of Movement routines
# - Added support to check for Passport and go get a passport if you don't have one, when traveling to Muspar'i
# - Added Support for Starting inside the Gondola
# - Robustified all matches for towns and cleaned up a bunch of code
# - Added checking current coin you have on you and only going to bank if needed for ferries
# - Should now check for/withdraw double the amount needed for ferries (to account for return trips/thieves)
# - Added remove invisible checks when visiting the teller
# - Added support for Necros to check and keep up EOTB/ROC when using ferries
# - Fixed travel from Shard to Alfren
# - Merged all changes from recent updates
# - Added Khri Harrier for Thieves when climbing
# - Added travel to/from Boar Clan and Muspari via the wizard
# - Added option for %2 to move a roomid or name when arriving at the location
# - Added travel to and from Muspar'i via new Airship in Crossing area
# - Smashed bug involving travel between M'riss, Mer'Kresh, Hara'Jaal
# - Added travel to and from Islands! - Aesry, Ratha, M'riss, Mer'Kresh, Hara'Jaal, Fang Cove
# - Added Destination Wyvern Mountain
# - Fixed random hangups after withdrawing coins.  Other robustifications.
# - Added Destinations: Throne City, Beisswurms, Caravansary, Hvaral, Alfren's Ferry, Gondola
# - Added ASCII Art :)
# - Robustified undergondola check - Added buffs for thieves/rangers
# - Updated help log and updated labels for more matches
# - Fixed logic issue when starting from Map 50
# - Fixed issue traveling between Fornsted area and Theren
# - Changed all single movements to gosubs to avoid stalls
# - Added currency conversion before checking for coin
# - Will now attempt to exchange coin for ferry before withdrawing
# - Fixed problem traveling to P5
# - Fixed several bad nodes
# - Added multi-character support for shardcitizen variable
# - Added travel  to and from Muspari
# - Added Passport check / Sand Barge to Muspari
##########################################
INIT:
# debug 5
# action goto START when ^Just when it seems you will never reach the end of the road
action goto NOPASSPORT when No one proceeds through this checkpoint without a passport
action goto NOCOIN when You haven't got enough (.+) to pay for your trip\.|You reach your funds, but realize you're short\.|\"Hey,\"\s+he says,\s+\"You haven't got enough Lirums to pay for your trip\.
## action goto START when \"What in tarnation
action (moving) var Moving 1 when Obvious (path|exits)|Roundtime
action var OffTransport platform when a barge platform
action var OffTransport pier when the Riverhaven pier
action var OffTransport beach when You also see the beach|mammoth and the beach
action var OffTransport ladder when You also see a ladder|mammoth and a ladder
action var OffTransport wharf when the Langenfirth wharf
action var OffTransport dock when \[\"Her Opulence\"\]|\[\"Hodierna's Grace\"\]|\[\"Kertigen's Honor\"\]|\[\"His Daring Exploit\"\]|\[The Evening Star\]|\[The Damaris' Kiss\]|\[A Birch Skiff\]|\[A Highly Polished Skiff\]|\[\"Imperial Glory\"\]|\[\"The Riverhawk\"\]|Baso Docks|a dry dock|the salt yard dock|covered stone dock|\[The Galley Sanegazat\]|\[The Galley Cercorim\]|\[Aboard the Warship, Gondola\]|\[The Halasa Selhin, Main Deck\]
action send fatigue when ^You can see a ferry approaching on the left side\.|^The ferry|^A kingfisher|^A burst of|^The Elven|^The skiff|^The polemen|^Small waves|^The sturdy stone|^You are about a fourth of the way across\.|^The ferry moves away, nearly out of view\.|ferry passing you on the left\.|^You are nearing the docks\.|^A swarm of eels passes beneath the keel, probably on their way to the river's fresh water to spawn\.|followed by the clatter of wood on wood\.|^A family of dolphins leaps from the water beside the galley\.|^Some geese in a perfect V fly north high overhead\.|^Some small blue sharks slide past through the water\.|^A sailor walks by with a coil of rope\.|^A green turtle as large as a tower shield swims past
action send fatigue when ^You are nearing the docks\.|A drumbeat sounds through the ship\.|^You are about a fourth of the way across\.|^A galley comes into sight, its oars beating rhythmically\.|^The galley moves away, the beat of its drum slowly fading\.|^For a few minutes, the drumbeat from below is echoed across the water by the beat from the galley passing on the left\.|^The door swings shut of its own accord, and the gondola pushes off\.|^The platform vanishes against the ridgeline\.|^The gondola arrives at the center of the chasm, and keeps heading (north|south)\.|^The cab trundles on along as the ropes overhead creak and moan\.|^The ropes creak as the gondola continues (north|south)\.|^The gondola creaks as a wind pushes it back and forth\.|^You hear a bell ring out three times|^The barge|^Several oars pull|^All that is visible|^The opposite bank|^A few of the other passengers|^The shore disappears
action send fatigue when ^A desert oasis|^The oasis|^The endless expanse of the desert|^The dock disappears from view quickly|sand-bearing winds buffet|^Several skilled yeehar-handlers|^The Sand Elf|^The harsh winds|^The Gemfire Mountains|^The extreme heat causes|^The sand barge|^The large yeehars|^The murderous shriek|dark-skinned elf|Dark-skinned Elves|^As the barge is pulled|^As the dirigible continues|^The thick canopy of|^The dirigible|^The sinuous Southern Trade Route|^The Reshal Sea|^The peculiar sight|^A long moment of breathless suspense
action send fatigue when ^A Gnomish mechanic|^As the dirigible|^A breathtaking panorama|^The Gnomish operators|^The river quickly gives|^A massive peak|^A large flock|^Far below, you see|^The Greater Fist|^A clangorous commotion|^Passing over land|^A human who had been|^A cowled passenger peers|^The balloon|^A few scattered islands|^The mammoth's fur|^The sea mammoth|^The air cools|^Scarcely visible in|^Another sea mammoth|^Steadily climbing,|^As the airship leaves the mountain range|^With a swift turn of the|^With another yank on the|^The pilot adjusts his controls|^Turning his wheel, the pilot points the airship|^With a confident spin of the|^Coming down from the mountain|^A whoosh of steam escapes|^The warship (rumbles|continues)|^The tropical island|(crewmen|crewman) (works|rush|swabs)|^Sputtering loudly, the cast-iron stove|^Gnomish (crew|pilot|crewman)|warship (proceeds|continues)
action send look when ^Your destination
action put #tvar spellEOTB 0 when ^Your corruptive mutation fades, revealing you to the world once more\.
action put #tvar spellEOTB 1 when ^You feel a rippling sensation throughout your body as your corruptive mutation alters you and your equipment into blind spots invisible to the world\.
action put #tvar spellEOTB 1 when ^Your spell subtly alters the corruptive mutation upon you, creating a blind spot once more\.
action put #tvar spellEOTB 1 when ^You sense the Eyes of the Blind spell upon you, which will last .*\.
action put #tvar spellROC 0 when ^The Rite of Contrition matrix loses cohesion, leaving your aura naked\.
action put #tvar spellROC 0 when eval ($SpellTimer.RiteofContrition.active == 0)
action put #tvar spellROC 1 when ^You weave a field of sublime corruption, concealing the scars in your aura under a layer of magical pretense\.
action put #tvar spellROC 1 when ^You sense the Rite of Contrition spell upon you, which will last .*\.
action put #tvar spellROG 1 when ^You project your self-image outward on a gust of psychic miasma
action put #tvar spellROG 1 when eval ($SpellTimer.RiteofGrace.active == 1)
action put #tvar spellROG 0 when eval ($SpellTimer.RiteofGrace.active == 0)
put #tvar spellROG 0
put #tvar spellROC 0
put #tvar spellEOTB 0

action var burden 0 when ^\s*Encumbrance\s*\:\s*None
action var burden 1 when ^\s*Encumbrance\s*\:\s*Light Burden
action var burden 2 when ^\s*Encumbrance\s*\:\s*Somewhat Burdened
action var burden 3 when ^\s*Encumbrance\s*\:\s*Burdened
action var burden 4 when ^\s*Encumbrance\s*\:\s*Heavy Burden
action var burden 5 when ^\s*Encumbrance\s*\:\s*Very Heavy Burden
action var burden 6 when ^\s*Encumbrance\s*\:\s*Overburdened
action var burden 7 when ^\s*Encumbrance\s*\:\s*Very Overburdened
action var burden 8 when ^\s*Encumbrance\s*\:\s*Extremely Overburdened
action var burden 9 when ^\s*Encumbrance\s*\:\s*Tottering Under Burden
action var burden 10 when ^\s*Encumbrance\s*\:\s*Are you even able to move\?
action var burden 11 when ^\s*Encumbrance\s*\:\s*It's amazing you aren't squashed\!

var destination %1
var OffTransport dock
var burden 0
var passport 0
var premium 0
var kronars 0
var dokoras 0
var lirums 0
var portal 0
var moved 0
var randomloop 0
var ported 0
var lastmoved NULL
var detour NULL
var TherenCoin 300
var BoarNeeded 300
var ToRatha 0
var SkirrChecked 0
var starting MAP:$zoneid | ROOM:$roomid
if ("%destination" == "") then goto NODESTINATION
eval destination toupper("%destination")
TOP:
put #echo >Log #DAF7A6 * TRAVEL START: $zonename (Map:$zoneid | Room:$roomid)
echo
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo * Travel Script v%version
echo * Start: $zonename (%starting)
echo * Destination: %destination
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo
put #mapper reset
put exp 0
wait
pause 0.2
if !def(Athletics.Ranks) then
     {
          echo
          echo * Athletics.Ranks not set! Attempting to Auto-Fix...
          echo * Do you have the EXPTracker Plugin installed??
          echo
          pause 0.5
          put #tvar Athletics.Ranks 0
          put exp 0
          waitforre EXP HELP|Overall state
          pause 0.1
          pause 0.1
     }
if (!def(Athletics.Ranks) || ($Athletics.Ranks < 1)) then
     {
          echo
          echo * Still not registering Athletics.Ranks!!! Make sure you have the EXPTracker Plugin!!
          echo * Going for it anyway - But this will cause you to skip Athletics Shortcuts!
          echo
     }
gosub INFO_CHECK
gosub BAG_CHECK
gosub PREMIUM_CHECK
# put #mapper reset
# put #var save
if ($hidden) then send unhide
timer clear
timer start
if ($joined == 1) then
     {
          var rossmannorth 2000
          var rossmansouth 2000
          var faldesu 2000
          var segoltha 2000
          var undergondola 2000
          var undersegoltha 2000
          var shardcitizen no
          echo ### You are in a group!  You will NOT be taking the gravy short cuts today! ###
     }
START:
action (moving) on
echo
echo
echo ** TRAVEL DRAGON~!
echo
echo                 \||/
echo                 |  @___oo ------------ Pew Pew Pew
echo       /\  /\   / (__,,,,|
echo      ) /^\) ^\/ _)
echo      )   /^\/   _)
echo      )   _ /  / _)
echo  /\  )/\/ ||  | )_)
echo <  >      |(,,) )__)
echo  ||      /    \)___)\
echo  | \____(      )___) )___
echo   \______(_______;;; __;;;
echo
echo *** LET'S GO!!
echo
echo ~~~~~~~~~~~~~~~~~~~~~~~~~
echo * STARTING AREA:
echo * $roomname
echo * MAP: $zoneid | ROOM: $roomid
echo
echo * DESTINATION: %destination
echo ~~~~~~~~~~~~~~~~~~~~~~~~~
echo
## DESTINATION
## SPECIAL ESCAPE SECTION FOR MAZES/HARD TO ESCAPE AREAS BY SHROOM
## THIS CHECKS IF WE ARE STARTING FROM A KNOWN MAZE / MESSED UP AREA THAT AUTOMAPPER GETS LOST IN
## THEN USES SPECIAL ESCAPE LOGIC TO GET TO A KNOWN LOCATION THAT AUTOMAPPER CAN USE BEFORE STARTING SCRIPT
if matchre("$roomname","The Raven's Court") then gosub AUTOMOVE 74
if (("$zoneid" == "47") && ($Athletics.Ranks >= %muspari.shortcut) && !matchre("%destination", "(?i)\b(musp?a?r?i?)")) then gosub VELAKA_SHORTCUT
if matchre("$roomname", "(Velaka, Slot Canyon|Yeehar's Graveyard|Heru Taipa)") then gosub AUTOMOVE 66
if matchre("$roomname", "(Wyvern Mountain, Cavern|Wyvern Mountain, Dragon Shrine|Wyvern Mountain, Raised Dais)") then gosub SHARD_FAVOR_ESCAPE
if matchre("$roomname", "(Cavern of Glass|Aldauth's Lair)") then gosub ALDAUTH_ESCAPE
if matchre("$roomname", "Ehhrsk Highway") then gosub EHHRSK_ESCAPE
if (matchre("$roomname", "Zaulfung, Swamp") && matchre("$roomdesc", "Rancid mire")) then gosub ZAULFUNG_ESCAPE
if matchre("$roomname", "Zaulfung, Trackless Swamp") then gosub ZAULFUNG_ESCAPE_2
if matchre("$roomname", "Velaka Desert") then gosub VELAKA_ESCAPE
if matchre("$roomname", "Undershard") then gosub WARRENS_ESCAPE
if matchre("$roomname", "The Marsh, In The Water") then gosub CROC_ESCAPE
if matchre("$roomname", "Maelshyve's Ascent") then gosub MAELSHYVE_ASCENT_ESCAPE
if matchre("$roomname", "(Abyssal Descent|Abyssal Seed)") then gosub ABYSSAL_ESCAPE
if matchre("$roomname", "Deadman's Confide, Beach") then gosub DEADMAN_ESCAPE
if matchre("$roomname", "Adder's Nest") then gosub ADDERNEST_ESCAPE
if matchre("$roomname", "Temple of the North Wind, Catacombs") then gosub NORTHWIND_ESCAPE
if matchre("$roomname", "Temple of the North Wind, High Priestess' Sanctum") then gosub ASKETI_ESCAPE
if matchre("$roomname", "Temple of the North Wind, Dark Sanctuary") then gosub ASKETI_ESCAPE
if matchre("$roomname", "Temple of the North Wind, Last Sacrifice") then gosub ASKETI_ESCAPE
if matchre("$roomname", "Asketi's Mount") then gosub ASKETI_ESCAPE
if matchre("$roomname", "The Fangs of Ushnish") then gosub USHNISH_ESCAPE
if matchre("$roomname", "Temple of Ushnish") then gosub USHNISH_ESCAPE_2
if matchre("$roomname", "Beyond the Gate of Souls") then gosub USHNISH_ESCAPE_3
if matchre("$roomname", "Clover Fields") then gosub BROCKET_ESCAPE
if matchre("$roomname", "Maelshyve's Fortress, Inner Sanctum") then gosub MAELSHYVE_FORTRESS_ESCAPE
if matchre("$roomname", "(Maelshyve's Fortress, Hall of Malice|Glutton's Rest|Fallen Altar|Great Dais|Inner Sanctum)") then gosub MAELSHYVE_FORTRESS_ESCAPE
if matchre("$roomname", "(Charred Caverns|Beneath the Zaulfung|Maelshyve's Threshold)") then gosub BENEATH_ZAULFUNG_ESCAPE
if matchre("$roomname", "(Zaulfung, Dense Swamp|Kweld Gelvdael|Zaulfung, Urrem'tier's Spire|Zaulfung, Crooked Treetop)") then gosub ZAULFUNG_ESCAPE_0
if matchre("$roomname", "Zaulfung, Swamp") && matchre("$roomdesc", "Rancid mire") then gosub ZAULFUNG_ESCAPE
if matchre("$roomname", "Zaulfung, Trackless Swamp") then gosub ZAULFUNG_ESCAPE_2
if matchre("$roomname", "Velaka, Dunes") then gosub VELAKADUNES_ESCAPE

## CHECK TO SEE IF SCRIPT IS STARTED ON BOARD CERTAIN FERRIES - IF SO INITIATE FERRY LOGIC
if matchre("$roomname", "Aboard the Mammoth") then gosub ONMAMMOTH
if matchre("$roomname", "Gondola") then gosub FERRYLOGIC
if matchre("$roomname", "\[\"Her Opulence\"\]|\[\"Hodierna's Grace\"\]|\[\"Kertigen's Honor\"\]|\[\"His Daring Exploit\"\]|\[\"Northern Pride\", Main Deck\]|\[\"Theren's Star\", Deck\]|\[The Evening Star\]|\[The Damaris' Kiss\]|\[A Birch Skiff\]|\[A Highly Polished Skiff\]|\[\"The Desert Wind\"\]|\[\"The Suncatcher\"\]|\[\"The Riverhawk\"\]|\[\"Imperial Glory\"\]\"Hodierna's Grace\"|\"Her Opulence\"\]|\[The Galley Cercorim\]|\[The Jolas, Fore Deck\]|\[Aboard the Warship, Gondola\]|\[The Halasa Selhin, Main Deck\]|\[Aboard the Mammoth, Platform\]") then gosub FERRYLOGIC

## IF SCRIPT IS STARTED IN A ROOMID == 0 - DOUBLE CHECK TO SEE IF WE ARE ON ANY FERRY
## IF NOT ON A FERRY - MOVE IN RANDOM DIRECTIONS AND ATTEMPT TO GET AUTOMAPPER TO REGISTER THE ROOM NUMBER
if (("$zoneid" == "0") || ("$roomid" == "0")) then
     {
          gosub FERRY_CHECK
          echo ### Unknown map or room id - Attempting to move in random direction to recover
          gosub RANDOMMOVE
     }
## SECOND ATTEMPT - IF AUTOMAPPER IS IN ROOMID=0 CONTINUE TO MOVE IN RANDOM DIRECTIONS AND ATTEMPT TO FIND ROOM NUMBER
if (("$zoneid" == "0") || ("$roomid" == "0")) then gosub RANDOMMOVE

## IF ROOMID IS STILL 0 THEN ABORT SCRIPT
if ("$roomid" == "0") then
     {
          echo ### You are in a spot not recognized by Genie, please start somewhere else! ###
          echo ### ROOMID == 0 ! THIS MEANS THE MAP DOESN'T KNOW WHERE YOU ARE!! ##
          echo ### TRY MOVING IN RANDOM DIRECTIONS UNTIL THE MAP REGISTERS LOCATIONS ###
          exit
     }

## CHECK COMMON 'SUB' MAP AREAS WE MIGHT GET STUCK IN AND MOVE TO THE MAIN MAP
if ("$zoneid" == "98a") then gosub AUTOMOVE 97
if ("$zoneid" == "98b") then gosub AUTOMOVE shard
if ("$zoneid" == "90a") then gosub AUTOMOVE ratha
if ("$zoneid" == "68a") then gosub AUTOMOVE shard
if ("$zoneid" == "62b") then gosub AUTOMOVE leth
if ("$zoneid" == "47a") then gosub AUTOMOVE 1
if ("$zoneid" == "40a") then gosub AUTOMOVE lang
if ("$zoneid" == "31a") then gosub AUTOMOVE 122
if ("$zoneid" == "2d") then gosub AUTOMOVE temple
if ("$zoneid" == "8a") then gosub AUTOMOVE cross
if ("$zoneid" == "1j") then gosub AUTOMOVE cross
if ("$zoneid" == "1l") then gosub AUTOMOVE cross
if ("$zoneid" == "1m") then gosub AUTOMOVE cross
if ("$zoneid" == "1n") then gosub AUTOMOVE cross
if ("$zoneid" == "1a") then gosub AUTOMOVE cross
if ("$zoneid" == "2a") then gosub AUTOMOVE cross
if ("$zoneid" == "4a") then gosub AUTOMOVE cross
if ("$zoneid" == "7a") then gosub AUTOMOVE NTR
if ("$zoneid" == "7c") then gosub AUTOMOVE NTR
if ("$zoneid" == "9b") then gosub AUTOMOVE NTR
if ("$zoneid" == "12a") then gosub AUTOMOVE NTR
if ("$zoneid" == "14b") then gosub AUTOMOVE NTR
if ("$zoneid" == "14c") then gosub AUTOMOVE cross
if ("$zoneid" == "14d") then gosub AUTOMOVE 1

## IF IN FOREST GRYPHONS - TAKE THE EASIEST PATH OUT (Avoid Automapper getting stuck on a hard climb)
if (("$zoneid" == "34") && ($roomid > 89) && ($roomid < 116)) then
     {
          gosub AUTOMOVE 90
          gosub AUTOMOVE 49
     }

##FC CHECK
if matchre("%destination", "(?i)\bfang") then
	{
	if (matchre("$game", "(?i)(DRF|DRX)") || (%premium == 1)) then
		{
			if matchre("$zoneid", "\b(1|30|40|42|47|61|66|67|90|99|107|108|114|116)\b") then
				{
					gosub TO_SEACAVES
					goto ARRIVED
				}
		}
	}
## TO RATHA / HARAJAAL / TAISGATH LOGIC - PLAT/PREMIUM/TF ONLY
RATHA_CHECK:
if (matchre("%destination", "(?i)\b(ratha|hara?j?a?a?l?|tais?g?a?t?h?)") && matchre("$zoneid", "\b(1|30|42|47|61|66|67|90|99|107|108|116|150)\b")) then
     {
## PLAT USERS - IF PORTALS ACTIVE - TAKE PLAT PORTALS
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
          {
               if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
          }
## TF / PREMIUM ONLY - TAKE FC FOR RATHA/TAISGATH
     if (matchre("$game", "(?i)DRF") && matchre("%destination", "(?i)\b(rath?a?|tais?g?a?t?h?)") || (%premium == 1) && matchre("%destination", "(?i)\b(rath?a?|tais?g?a?t?h?)")) then
               {
                    echo
                    echo * TF - GOING TO FC FOR RATHA/TAISGATH TRAVEL
                    echo
                    pause
                    gosub TO_SEACAVE
                    gosub AUTOMOVE 2
                    var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 252
                    if matchre("%destination", "\bratha") then goto ARRIVED
               }
## TF ONLY - TRAVEL TO HARAJAAL VIA FC
      if (matchre("$game", "(?i)DRF") && matchre("%destination", "(?i)\b(haraj?a?a?l?|mriss|merk)")) then
          {
               echo
               echo * TF - GOING TO FC FOR HARAJAAL TRAVEL
               echo
               pause
               gosub TO_SEACAVE
               gosub AUTOMOVE 3
               gosub JOINLOGIC
               if matchre("%destination", "haraj?a?a?l?") then goto ARRIVED
          }
    }
## BACK TO MAINLAND AREA (DESTINATION: SOUTH OF HAVEN)
## IF IN RATHA AND IN PLAT TAKE PLAT PORTALS
## OTHERWISE TAKE MAMMOTHS TO FC - THEN BACK TO MAINLAND
RATHA_CHECK2:
if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?|ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)")) then
    {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
               {
                    if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
               }
## PRIMARY METHOD FOR NON-PREMIUM USERS - TAKE MAMMOTHS FROM RATHA TO FC - THEN TALL MAMMOTHS BACK TO MAINLAND (ACENAMACRA)
        var ToRatha 0
        gosub AUTOMOVE 24
        pause 0.5
        put go rocks
        pause
        put look
        pause 0.5
	   if !matchre("$roomobjs", "mammoth") then
		{
			echo * No Mammoth Found.. pausing....
			pause 20
		}
        if (!matchre("$roomobjs", "mammoth") && (%SkirrChecked == 0)) then
          {
               echo
               echo * NO MAMMOTH FOUND!
               echo * CHECKING FOR SKIRR'LOLASU
               echo
               pause
               pause 0.5
               send go beach
               pause 0.8
               goto SKIRR_CHECK
          }
        # JOINLOGIC INTENTIONALLY HERE TWICE FOR FASTER TRAVEL BACK TO MAINLAND FOR NON-PREMIUM
        # 1ST JOINLOGIC - RATHA MAMMOTHS TO FANG COVE
        # 2ND JOINLOGIC - FC MAMMOTHS TO ACENAMACRA
        gosub JOINLOGIC
        pause
	   var ToRatha 0
        gosub JOINLOGIC
        gosub AUTOMOVE 2
    }
    goto RATHA_CHECK3

SKIRR_CHECK:
     echo
     echo * TYPE '1' TO ~SKIP~ TRYING TO USE SKIRR'LOLASU
	echo * USE THE MAMMOTHS INSTEAD ONLY
	echo * (SKIR CAN HAVE ~EXTREMELY~ LONG WAIT TIMES)
     echo
	matchre SKIRR_CHECKED 1
	matchwait 4
	goto RATHA_CHECK3

SKIRR_CHECKED:
	var SkirrChecked 1
	goto RATHA_CHECK

RATHA_CHECK3:
## IF IN RATHA AND GOING TO RIVERHAVEN/THEREN AREA - TAKE THE KREE'LA
     if (("$zoneid" == "90") && (!matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?)"))) then
          {
               if matchre("%destination", "(?i)\b(ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaulfun?g?)\b") then
                    {
                         gosub AUTOMOVE 1
                         gosub FERRYLOGIC
                    }
          }
## BACKUP METHOD TO CROSS - TAKE SKIRR'LOLASU
     if (("$zoneid" == "90") && (!matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?|ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaulfun?g?)\b"))) then
          {
               var ToRatha 0
               gosub AUTOMOVE 2
               pause 0.5
               send look
               pause 0.5
               if !matchre("$roomobjs", "the Skirr'lolasu") then
                    {
                         echo
                         echo * NO FERRIES BACK TO MAINLAND FOUND!
                         echo * PAUSING - THEN CHECKING AGAIN
                         echo
                         var SkirrChecked 1
                         pause 10
                         goto RATHA_CHECK
                    }
               gosub FERRYLOGIC
          }
## RATHA TO TAISGATH
if (("$zoneid" == "90") && matchre("%destination", "(?i)\btais?g?a?t?h?")) then
    {
        gosub AUTOMOVE 398
        pause 0.5
        put go moongate
        pause
        goto ARRIVED
    }
## IF IN FC FOR SOME REASON AS NON-PREMIUM - TAKE MAMMOTHS OUT
if (("$zoneid" == "150") && (%premium == 0)) then
     {
         gosub AUTOMOVE 2
         pause 0.3
	    var ToRatha 0
         gosub JOINLOGIC
         pause 0.5
     }
## IF STARTING IN FC AND ARE PREMIUM - AND DESTINATION IS ~NOT~ RATHA/LETH - TAKE EXIT PORTAL OUT
if (("$zoneid" == "150") && !matchre("%destination", "(?i)\b(rath?a?|acen?e?m?a?c?r?a?|leth)")) then
     {
         gosub AUTOMOVE 85
         pause 0.3
         send go exit portal
         pause 0.5
         pause 0.2
         send look
         pause 0.5
     }
## IF ~STILL~ IN FC (EXIT PORTAL DIDN'T WORK) - TAKE MAMMOTHS OUT
if ("$zoneid" == "150") then
     {
         gosub AUTOMOVE 2
         pause 0.3
	    var ToRatha 0
         gosub JOINLOGIC
         pause 0.5
     }
if matchre("$zonename", "Aesry") then gosub AESRYBACK
cheatstart:
if matchre("%destination", "(?i)\b(cros?s?i?n?g?s?|xing?)") then goto CROSSING
if matchre("%destination", "(?i)\b(wolfc?l?a?n?)") then
     {
          var detour wolf
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(west?g?a?t?e?)") then
     {
          var detour knife
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(ushni?s?h?)") then
     {
          var detour dirge
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(knif?e?c?l?a?n?)") then
     {
          var detour knife
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(tige?r?c?l?a?n?)") then
     {
          var detour tiger
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(dirg?e?)") then
     {
          var detour dirge
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(arth?e?d?a?l?e?)") then
     {
          var detour arthe
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(kaer?n?a?)") then
     {
          var detour kaerna
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(ilay?a?t?a?i?p?|illa?y?a?t?a?i?p?a?|taipa)") then
     {
          var detour taipa
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(leth?d?e?r?i?e?l?)") then
     {
          var detour leth
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(acen?a?m?a?c?r?a?)") then
     {
          var detour acen
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(vipe?r?s?|guar?d?i?a?n?s?|leuc?r?o?s?)") then
     {
          var detour viper
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(malod?o?r?o?u?s?|bucc?a?)") then
     {
          var detour bucca
          goto CROSSING
     }
if matchre("%destination", "(?i)\b(dokt?)") then
     {
          var detour dokt
          goto CROSSING
     }
if matchre("%destination", "(?i)\bsorr?o?w?s?") then
     {
          var detour sorrow
          goto CROSSING
     }
if matchre("%destination", "(?i)\bmisens?e?o?r?") then
     {
          var detour misen
          goto CROSSING
     }
if matchre("%destination", "(?i)\bbeis?s?w?u?r?m?s?") then
     {
          var detour beisswurms
          goto CROSSING
     }
if matchre("%destination", "(?i)\bston?e?c?l?a?n?") then
     {
          var detour stone
          goto CROSSING
     }
if matchre("%destination", "(?i)\bshar?d?") then
     {
          var detour shard
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(yolo?|ye{2,}t)") then
     {
          var detour yeet
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(bone?w?o?l?f?|germ?i?s?h?d?i?n?)") then
     {
          var detour bone
          goto ILITHI
     }
if matchre("%destination", "(?i)\balfr?e?n?s?") then
     {
          var detour alfren
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(gond?o?l?a?)") then
     {
          var detour gondola
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(grani?t?e?|garg?o?y?l?e?)") then
     {
          var detour garg
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(spir?e?)") then
     {
          var detour spire
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(horse?c?l?a?n?)") then
     {
          var detour horse
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(fayr?i?n?s?)") then
     {
          var detour fayrin
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(steel?c?l?a?w?)") then
     {
          var detour steel
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(cori?k?s?)") then
     {
          var detour corik
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(ada?n?f?)") then
     {
          var detour adan'f
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(ylo?n?o?)") then
     {
          var detour ylono
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(wyve?r?n?)") then
     {
          var detour wyvern
          goto ILITHI
     }
if matchre("%destination", "(?i)\b(cara?v?a?n?s?a?r?y?)") then
     {
          var detour caravansary
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(rive?r?h?a?v?e?n?|have?n?)") then
     {
          var detour haven
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(ross?m?a?n?s?)") then
     {
          var detour rossman
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(ther?e?n?b?o?r?o?u?g?h?)") then
     {
          var detour theren
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(lang?e?n?f?i?r?t?h?)") then
     {
          var detour lang
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(el'?b?a?i?n?s?|elb?a?i?n?s?)") then
     {
	      var detour el'bain
		  goto THERENGIA
	 }
if matchre("%destination", "(?i)\b(raka?s?h?)") then
     {
          var detour rakash
          goto THERENGIA
     }
if matchre("%destination", "(?i)\bthro?n?e?") then
     {
          var detour throne
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(musp?a?r?i?)") then
     {
          var detour muspari
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(forn?s?t?e?d?|kerle?o?r?)") then
     {
          var detour fornsted
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(hvar?a?l?)") then
     {
          var detour hvaral
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(oasi?s?|haize?n?|yeehar?)") then
     {
          var detour oasis
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(zaul?f?u?n?g?)") then
     {
          var detour zaulfung
          goto THERENGIA
     }
if matchre("%destination", "(?i)\b(aing?h?a?z?a?l?)") then
     {
          var detour ain
          goto FORF
     }
if matchre("%destination", "(?i)\b(rave?n?s?)") then
     {
          var detour raven
          goto FORF
     }
if matchre("%destination", "(?i)\b(hib?a?r?n?h?v?i?d?a?r?|out?e?r?)") then
     {
          var detour outer
          goto FORF
     }
if matchre("%destination", "(?i)\b(inne?r?)") then
     {
          var detour inner
          goto FORF
     }
if matchre("%destination", "(?i)\b(boar?c?l?a?n?)") then goto FORF
if matchre("%destination", "(?i)\b(aes?r?y?|sur?l?a?e?n?i?s?)") then
    {
            var detour aesry
            goto ILITHI
    }
if matchre("%destination", "(?i)\b(mri?s?s?)") then
    {
            var detour mriss
            goto THERENGIA
    }
if matchre("%destination", "(?i)\b(merk?r?e?s?h?|kre?s?h?)") then
    {
            var detour merk
            goto THERENGIA
    }
if matchre("%destination", "(?i)\b(tais?g?a?t?h?)") then
    {
            var detour ratha
            if ("$zoneid" == "150") then
                {
                    gosub AUTOMOVE 2
                    var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 398
                    goto ARRIVED
                }
    }
if matchre("%destination", "(?i)\b(har?a?j?a?a?l?)") then
    {
            var detour hara
            goto THERENGIA
    }
if matchre("%destination", "(?i)\b(rath?a?)") then
    {
            var detour ratha
            if ("$zoneid" == "150") then
                {
                    gosub AUTOMOVE 2
                    var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 252
                    goto ARRIVED
                }
            goto CROSSING
    }
if (("$zoneid" == "150") && ("$game" != "DRF") && ("%detour" != "ratha")) then
    {
            gosub AUTOMOVE 2
            var ToRatha 0
            gosub JOINLOGIC
            gosub AUTOMOVE 2
            goto cheatstart
    }
if matchre("%destination", "(?i)\b(fan?g?|cov?e?)") then
    {
            var detour fang
            goto CROSSING
    }
goto NODESTINATION

AESRY_LONG:
     echo
     echo ** NO SHORTCUT TO AESRY IN TF - TAKING LONG ROUTE
     echo
     if ("$zoneid" == "90") then goto AESRY_LONG_2
     var detour aesry
     gosub INFO_CHECK
     if (%lirums < 300) then goto NOCOIN
     if ("$zoneid" == "67") then gosub AUTOMOVE east
     gosub AUTOMOVE portal
     pause 0.2
     put go meeting portal
     pause 0.5
     pause 0.3
     gosub AUTOMOVE 2
     var ToRatha 1
     gosub JOINLOGIC
     AESRY_LONG_2:
     pause 0.1
     gosub AUTOMOVE 234
     gosub FERRYLOGIC
     goto ARRIVED

# TRAVEL
CROSSING:
var label CROSSING
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(30|40|47|67|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
## IF IN RATHA - HEAD BACK TO MAINLAND
if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?|ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)")) then
    {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
               {
                    if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
               }
## TAKE MAMMOTHS FROM RATHA TO FC - THEN BACK TO MAINLAND (ACENAMACRA)
        var ToRatha 0
        gosub AUTOMOVE 24
        pause 0.5
        put go rocks
        pause
        gosub JOINLOGIC
        pause
        gosub JOINLOGIC
        gosub AUTOMOVE 2
    }
## IF IN RATHA AND GOING TO RIVERHAVEN/THEREN AREA - TAKE THE KREE'LA
     if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?)")) then
          {
               if matchre("%destination", "(?i)\b(ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)\b") then
                    {
                         gosub AUTOMOVE 1
                         gosub FERRYLOGIC
                    }
               gosub AUTOMOVE 2
               gosub FERRYLOGIC
          }
if ("$zoneid" == "48") then
     {
          gosub AUTOMOVE 1
          gosub FERRYLOGIC
          pause
     }
if matchre("$zonename", "(Hara'jaal|Mer'Kresh|M'Riss)") then
     {
          var backuplabel CROSSING
          var backupdetour %detour
          var detour mriss
          var tomainland 1
          goto QITRAVEL
     }
if (("$zoneid" == "150") && !matchre("%destination", "(?i)\b(rath?a?|acen?e?m?a?c?r?a?|haraj?a?a?l?)")) then
     {
         gosub AUTOMOVE 85
         pause 0.1
         send go exit portal
         pause 0.5
         pause 0.2
     }
if matchre("%detour", "fang") then
	{
	if (matchre("$game", "(?i)(DRF|DRX)") || (%premium == 1)) then
		{
			if matchre("$zoneid", "\b(1|30|40|42|47|61|66|67|90|99|107|108|114|116)\b") then
				{
					gosub TO_SEACAVES
					goto ARRIVED
				}
		}
	}
if ("$zoneid" == "35") then
     {
          gosub INFO_CHECK
          if (%lirums < 240) then goto NOCOIN
          gosub AUTOMOVE 166
          gosub FERRYLOGIC
          pause
     }
if ("$zoneid" == "7a") then gosub AUTOMOVE NTR
if ("$zoneid" == "2") then gosub AUTOMOVE cross
if ("$zoneid" == "1a") then gosub AUTOMOVE cross
if ("$zoneid" == "2a") then gosub AUTOMOVE cross
if (("$zoneid" == "47") && (matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0))) then gosub PORTAL_TIME
if (("$zoneid" == "47") && ($Athletics.Ranks >= %muspari.shortcut)) then gosub VELAKA_SHORTCUT
if ("$zoneid" == "47") then
     {
          gosub AUTOMOVE 117
          gosub FERRYLOGIC
          pause
     }
if ("$zoneid" == "41") then
     {
          gosub AUTOMOVE 53
          pause 0.5
          send east
		echo
		echo *** Traveling the long dusty road to Theren
		echo *** Don't type anything - takes 30+ seconds...
		echo
          waitforre ^Just when it seems
          pause
		send go wall
		pause 0.5
          put #mapper reset
     }
if ("$zoneid" == "42") then gosub AUTOMOVE 2
if ("$zoneid" == "59") then gosub AUTOMOVE 12
if ("$zoneid" == "114") then
     {
          gosub INFO_CHECK
          if (%dokoras < 120) then goto NOCOIN
          gosub AUTOMOVE 1
          gosub FERRYLOGIC
          send go oak doors
          pause
     }
if (("$zoneid" == "113") && ("$roomid" == "1")) then gosub AUTOMOVE 5
if ("$zoneid" == "40a") then gosub AUTOMOVE 125
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "40") && ($Athletics.Ranks >= %rossmansouth)) then gosub AUTOMOVE 213
if (("$zoneid" == "40") && ($Athletics.Ranks < %rossmansouth)) then
     {
          echo ** Athletics NOT high enough for Jantspyre - Taking Ferry!
          gosub INFO_CHECK
          if (%lirums < 140) then goto NOCOIN
          gosub AUTOMOVE 36
          gosub FERRYLOGIC
     }
if ("$zoneid" == "34a") then gosub AUTOMOVE 134
if ("$zoneid" == "34") then
     {
          if (($roomid > 120) && ($roomid < 153)) then
               {
                    gosub AUTOMOVE 121
                    if matchre("$roomdesc", "pair of ropes tied to trees") then
                         {
                              gosub STOWING
                              send climb rope
                              pause 0.5
                              gosub SHUFFLE_SOUTH
                         }
               }
          gosub AUTOMOVE 15
     }
if ("$zoneid" == "33a") then gosub AUTOMOVE 46
if ("$zoneid" == "33") then gosub AUTOMOVE 1
if ("$zoneid" == "32") then gosub AUTOMOVE 1
if ("$zoneid" == "31") then gosub AUTOMOVE 1
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "30") then
     {
          ### CHECK HERE TO MAKE SURE BURDEN IS NOT TOO HIGH AT LOWER RANKS
          if ((($Athletics.Ranks < 170) && (%burden > 2)) || (($Athletics.Ranks < 190) && (%burden > 3))) then
               {
                    echo * BURDEN TOO HIGH FOR FALDESU RIVER @ CURRENT RANKS!
                    goto FALDESU_FERRY
               }
          if ($Athletics.Ranks >= %faldesu) then goto CROSSING_1
     }
if ("$zoneid" != "30") then goto CROSSING_1
if ($Athletics.Ranks >= %faldesu) then goto CROSSING_1
FALDESU_FERRY:
     {
          if ("$zoneid" != "30") then goto CROSSING_1
          echo
          echo ** Athletics (+burden) NOT high enough for Faldesu River - Taking Ferry!
          echo
          gosub INFO_CHECK
          if (%lirums < 140) then goto NOCOIN
          gosub AUTOMOVE 103
          pause
          gosub FERRYLOGIC
     }
CROSSING_1:
if (("$zoneid" = "30") && ($Athletics.Ranks >= %faldesu)) then
     {
          echo ** Athletics high enough for Faldesu - Taking River!
          gosub AUTOMOVE 203
          gosub AUTOMOVE 79
     }
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "127") then gosub AUTOMOVE 510
if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 49
	}
if ("$zoneid" == "116") then gosub AUTOMOVE 3
if ("$zoneid" == "123") then gosub AUTOMOVE 175
if ("$zoneid" == "67a") then gosub AUTOMOVE shard
if ("$zoneid" == "69") then gosub AUTOMOVE 1
if ("$zoneid" == "68a") then gosub AUTOMOVE 29
if ("$zoneid" == "68b") then gosub AUTOMOVE 44
if ("$zoneid" == "68") then
     {
     if (matchre("$roomname", "(Blackthorn Canyon|Corik's Wall|Stormfells|Shadow's Reach|Reach Forge|Darkling Wood, Trader Outpost)") || (($roomid > 67) && ($roomid < 75))) then
          {
               gosub AUTOMOVE 68
               gosub AUTOMOVE 65
               gosub AUTOMOVE 62
               pause 0.1
          }
     if ($Athletics.Ranks > 250) then
          {
               gosub AUTOMOVE 2
               pause 0.2
               put climb wall
               wait
               pause 0.4
          }
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)yes")) then
     {
          gosub AUTOMOVE 1
          gosub AUTOMOVE 135
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)no")) then gosub AUTOMOVE 15
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "67") && ("$guild" == "Thief")) then
     {
          gosub AUTOMOVE 566
		pause 0.5
          gosub AUTOMOVE 23
     }
if ("$zoneid" == "67") then gosub AUTOMOVE 132
if (("$zoneid" == "66") && ("$guild" == "Thief") && ($Athletics.Ranks >= %undergondola) && ($Athletics.Ranks < 600)) then
     {
          put khri flight harrier
          pause
     }
if (("$zoneid" == "66") && ("$guild" == "Ranger") && ($Athletics.Ranks >= %undergondola)) then
     {
          put prep athletic 12
          pause 8
          put cast
          pause 0.2
     }
if (("$zoneid" == "66") && ($Athletics.Ranks >= %undergondola)) then
     {
          if ($Athletics.Ranks < 620) then
               {
                    send get my heavy rope
                    wait
                    pause 0.4
                    send glance
                    pause 0.1
                    if !matchre("$righthand $lefthand", "rope") then
                         {
                              send get my braided rope
                              wait
                              pause 0.4
                         }
                    if !matchre("$righthand $lefthand", "rope") then
                         {
                              send get my climbing rope
                              wait
                              pause 0.4
                         }
               }
          gosub AUTOMOVE 317
     }
if (("$zoneid" == "66") && ($Athletics.Ranks < %undergondola)) then
     {
          echo ** Athletics NOT high enough for UnderSegoltha - Taking Gondola!
          gosub AUTOMOVE 156
          pause
          gosub FERRYLOGIC
     }
if ("$zoneid" == "1a") then gosub AUTOMOVE cross
if ("$zoneid" == "63") then gosub AUTOMOVE 112
if ("$zoneid" == "65") then gosub AUTOMOVE 44
if ("$zoneid" == "62") then gosub AUTOMOVE 100
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if (("$zoneid" == "58") && !matchre("%detour", "(acen|taipa|ratha|fang)")) then gosub AUTOMOVE leth
if (("$zoneid" == "60") && matchre("%detour", "(leth|acen|taipa|ratha|fang)")) then gosub AUTOMOVE 57
if (("$zoneid" == "61") && matchre("%detour", "(leth|acen|taipa|ratha|fang)")) then
     {
          if ("%detour" == "acen") then
               {
                    gosub AUTOMOVE 178
                    gosub AUTOMOVE 47
				goto ARRIVED
               }
          if ("%detour" == "taipa") then
               {
                    gosub AUTOMOVE 126
                    gosub AUTOMOVE 27
               }
          if ("%detour" == "fang") then
               {
                    gosub AUTOMOVE fang
                    gosub AUTOMOVE pier
				gosub JOINLOGIC
               }
## PRIME USER (NON-PREMIUM) TO RATHA: TRAVEL TO ACENAMACRA TO FC - MAMMOTH TO RATHA
          if ("%detour" == "ratha") then
               {
				# 1ST JOINLOGIC - MAMMOTHS TO FANG COVE
                    gosub AUTOMOVE 178
                    gosub AUTOMOVE 47
                    gosub JOINLOGIC
                    pause
				# 2ND JOINLOGIC - MAMMOTHS TO RATHA
				var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 252
                    goto ARRIVED
               }
          if ("%detour" == "leth") then gosub AUTOMOVE 18
          goto ARRIVED
     }
if ("$zoneid" == "61") then gosub AUTOMOVE 115
if ("$zoneid" == "50") && matchre("%destination", "(?i)\b(haizen|yeehar|oasis|hvaral|forns?t?e?d?|elbain|el'bain|alfren|rossm?a?n?|viper|leucro?|misens|beiss|sorrow|ushnish|caravan?s?a?r?y?|dokt|west|stone|knife|wolf|tiger|dirge|arthe|kaerna?|river|haven|riverhaven|theren|lang|throne|zaulfu?n?|rakash|muspar?i?|zaulfung|cross?|crossing)") && ($Athletics.Ranks > %segoltha) then gosub SEGOLTHA_NORTH
if ("$zoneid" == "50") then gosub SEGOLTHA_SOUTH
if (("$zoneid" == "60") && ("%detour" == "alfren")) then
          {
          gosub AUTOMOVE 42
          goto ARRIVED
          }
if (("$zoneid" == "60") && matchre("%detour", "(leth|acen|taipa|LETH|ACEN|ratha|fang|ain|raven|outer|inner|adan'f|corik|steel|ylono|fayrin|horse|spire)")) then gosub AUTOMOVE leth
if (("$zoneid" == "61") && matchre("%detour", "(ACEN|ratha|fang)")) then
	{
		gosub AUTOMOVE fang
		gosub AUTOMOVE pier
		if ("%detour" == "acen") then goto ARRIVED
		var ToRatha 0
		gosub JOINLOGIC
	}
if (("$zoneid" == "60") && ("$guild" == "Thief")) then
          {
              if ($Athletics.Ranks >= %undersegoltha) then
                  {
                      gosub AUTOMOVE 107
                      if ("$zoneid" == "120") then gosub AUTOMOVE 107
                      pause 0.3
                      gosub AUTOMOVE cross
                      pause 0.1
                      if ("$zoneid" == "1a") then gosub AUTOMOVE cross
                  }
          }
if (("$zoneid" == "60") && ($Athletics.Ranks >= %segoltha)) then gosub AUTOMOVE 108
# Crossing | Arthe Dale | West Gate | Tiger Clan | Wolf Clan | Dokt | Knife Clan | Kaerna
# Stone Clan | Caravansary | Dirge | Ushnish | Sorrow's | Beisswurms | Misenseor |Leucros
# Vipers | Malodorous Buccas | Alfren's Ferry | Leth Deriel  | Ilaya Taipa | Acenemacra
# Riverhaven | Rossmans | Langenfirth | El'Bains | Zaulfun | Therenborough
if ("$zoneid" == "50") && matchre("%destination", "(?i)\b(haizen|yeehar|oasis|hvaral|forns?t?e?d?|elbain|el'bain|alfren|rossm?a?n?|viper|leucro?|misens|beiss|sorrow|ushnish|caravan?s?a?r?y?|dokt|west|stone|knife|wolf|tiger|dirge|arthe|kaerna?|river|haven|riverhaven|theren|lang|throne|zaulfu?n?|rakash|muspar?i?|zaulfung|cross?|crossing)") && ($Athletics.Ranks > %segoltha) then gosub SEGOLTHA_NORTH
if ("$zoneid" == "50") then gosub SEGOLTHA_SOUTH
if (("$zoneid" == "60") && ($Athletics.Ranks < %segoltha)) then
          {
              echo ** Athletics NOT high enough for Segoltha - Taking Ferry!
              gosub INFO_CHECK
              if (%kronars < 40) then goto NOCOIN
              gosub AUTOMOVE 42
              if ("$roomid" != "42") then gosub AUTOMOVE 42
              if ("$roomid" != "42") then gosub AUTOMOVE 42
              pause
              gosub FERRYLOGIC
          }
if "$zoneid" == "6"  then gosub AUTOMOVE cross
if ("$zoneid" == "4a") then gosub AUTOMOVE 15
if ("$zoneid" == "4b") then gosub AUTOMOVE 1
if (("$zoneid" == "4") && (("%detour" == "dokt"))) then
          {
              gosub AUTOMOVE dok
              goto ARRIVED
          }
if (("$zoneid" == "4") && matchre("%destination", "\bwest")) then
          {
               gosub AUTOMOVE 16
               goto ARRIVED
          }
if "$zoneid" == "4"  then gosub AUTOMOVE 14
if ("$zoneid" == "13") then gosub AUTOMOVE 71
if ("$zoneid" == "12a") then gosub AUTOMOVE 60
if ("$zoneid" == "10") then gosub AUTOMOVE 116
if ("$zoneid" == "9b") then gosub AUTOMOVE 9
if ("$zoneid" == "14b") then gosub AUTOMOVE 217
if ("$zoneid" == "11") then gosub AUTOMOVE 2
if (("$zoneid" == "1") && matchre("%detour", "(arthe|dirge|kaerna|stone|misen|sorrow|fist|beisswurms|bucca|viper)")) then
     {
          if ($invisible == 1) then
               {
                    gosub AUTOMOVE N gate
                    gosub AUTOMOVE NTR
                    goto CROSSING_2
               }
          gosub AUTOMOVE 171
     }
CROSSING_2:
if (("$zoneid" == "7") && matchre("%detour", "(arthe|dirge|kaerna|stone|misen|sorrow|fist|beisswurms|bucca|viper)")) then
     {
         if matchre("%destination", "(?i)ushnish") then
             {
               gosub AUTOMOVE 188
               gosub GATE_OF_SOULS
               goto ARRIVED
             }
         if ("%detour" == "dirge") then
             {
                 gosub AUTOMOVE 147
                 if ("$zoneid" == "7") then gosub AUTOMOVE 147
                 if ("$zoneid" == "13") then gosub AUTOMOVE 11
             }
         if ("%detour" == "arthe") then gosub AUTOMOVE 535
         if ("%detour" == "kaerna") then gosub AUTOMOVE 352
         if (("%detour" == "stone") && ("$zoneid" == "7")) then gosub AUTOMOVE 396
         if (("%detour" == "stone") && ("$zoneid" == "7")) then gosub AUTOMOVE 396
         if (("%detour" == "beisswurms") && ("$zoneid" == "7")) then gosub AUTOMOVE 396
         if (("%detour" == "beisswurms") && ("$zoneid" == "7")) then gosub AUTOMOVE 396
         if ("%detour" == "fist") then gosub AUTOMOVE 253
         if ("%detour" == "misen") then gosub AUTOMOVE 437
         if ("%detour" == "viper") then
             {
                 gosub AUTOMOVE 394
                 if ($Perception.Ranks > 150) then gosub AUTOMOVE 5
             }
         if matchre("(sorrow|bucca)", "%detour") then
             {
                 gosub AUTOMOVE 397
                 if ("%detour" == "sorrow") then
                       {
                            gosub AUTOMOVE 77
                            goto ARRIVED
                       }
                 if ("%detour" == "bucca") then
                       {
                            gosub AUTOMOVE 124
                            goto ARRIVED
                       }
             }
        if ("%detour" == "beisswurms") then gosub AUTOMOVE 31
         goto ARRIVED
     }
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if ("$zoneid" == "8") then gosub AUTOMOVE 43
if (("$zoneid" == "1") && matchre("%detour", "(wolf|knife|tiger)")) then
     {
         gosub AUTOMOVE 172
         if matchre("%destination", "\bwest") then
               {
                    gosub AUTOMOVE 16
                    goto ARRIVED
               }
         if ("%detour" == "wolf") then gosub AUTOMOVE 126
         if ("%detour" == "knife") then gosub AUTOMOVE 459
         if ("%detour" == "tiger") then gosub AUTOMOVE 87
         goto ARRIVED
     }
if (("$zoneid" == "1") && matchre("%detour", "(leth|acen|taipa|ratha)")) then
     {
         if ("$guild" == "Thief") then
             {
                 if ($Athletics.Ranks >= %undersegoltha) then
                     {
                         gosub AUTOMOVE 650
					pause 0.5
                         gosub AUTOMOVE 23
                     }
             }
         if (($Athletics.Ranks >= %segoltha) && ("$zoneid" == "1")) then
             {
                echo ** Athletics high enough for Segoltha - Taking River!
                 gosub AUTOMOVE 476
                 gosub SEGOLTHA_SOUTH
             }
         if ("$zoneid" == "1") then
             {
                echo ** Athletics NOT high enough for Segoltha - Taking Ferry!
                 gosub INFO_CHECK
                 if %kronars < 100 then goto NOCOIN
                 gosub AUTOMOVE 236
                 gosub FERRYLOGIC
             }
         pause
         put south
         wait
         put #mapper reset
         gosub AUTOMOVE 57
         if ("%detour" == "acen") then
             {
                 gosub AUTOMOVE 178
                 gosub AUTOMOVE 47
             }
         if ("%detour" == "taipa") then
             {
                 gosub AUTOMOVE 126
                 gosub AUTOMOVE 27
             }
## PRIME USER (NON-PREMIUM) TO RATHA: TRAVEL TO ACENAMACRA/MAMMOTH TO FC/MAMMOTH TO RATHA
         if ("%detour" == "ratha") then
             {
                 gosub AUTOMOVE 178
                 gosub AUTOMOVE 47
                 var ToRatha 0
                 gosub JOINLOGIC
                 pause
                 var ToRatha 1
			  gosub JOINLOGIC
                 send go beach
                 pause 0.5
                 gosub AUTOMOVE 252
                 goto ARRIVED
             }
         if ("%detour" == "leth") then gosub AUTOMOVE 18
     }
if ("$zoneid" == "1") then gosub AUTOMOVE 42
goto ARRIVED

ILITHI:
var label ILITHI
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
## IF IN RATHA - HEAD BACK TO MAINLAND
if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?|ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)")) then
    {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
               {
                    if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
               }
## TAKE MAMMOTHS FROM RATHA - TO FC - THEN BACK TO MAINLAIND (ACENAMACRA)
        var ToRatha 0
        gosub AUTOMOVE 24
        pause 0.5
        gosub MOVE go rocks
        pause 0.5
        gosub JOINLOGIC
        pause
        gosub JOINLOGIC
        gosub AUTOMOVE 2
    }
## IF IN RATHA AND GOING TO RIVERHAVEN/THEREN AREA - TAKE THE KREE'LA
     if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?)")) then
          {
               if matchre("%destination", "(?i)\b(ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)\b") then
                    {
                         gosub AUTOMOVE 1
                         gosub FERRYLOGIC
                    }
               gosub AUTOMOVE 2
               gosub FERRYLOGIC
          }
ILITHI_1:
if ("$zoneid" == "127") then gosub AUTOMOVE south
if "$zoneid" == "6"  then gosub AUTOMOVE cross
if ("$zoneid" == "7a") then gosub AUTOMOVE NTR
if ("$zoneid" == "1a") then gosub AUTOMOVE cross
if ("$zoneid" == "2") then gosub AUTOMOVE cross
if ("$zoneid" == "2a") then gosub AUTOMOVE cross
if ("$zoneid" == "67a") then gosub AUTOMOVE shard
if matchre("$zonename", "(Hara'jaal|Mer'Kresh|M'Riss)") then
     {
         var backuplabel ILITHI
         var backupdetour %detour
         var detour mriss
         var tomainland 1
         goto QITRAVEL
     }
if ("$zoneid" == "48") then
     {
          if ($Athletics.Ranks >= %muspari.shortcut) then gosub VELAKA_SHORTCUT
          echo ** Athletics NOT high enough for Velaka Desert - Taking Ferry!
          gosub AUTOMOVE 1
          gosub FERRYLOGIC
          pause
     }
if ("$zoneid" == "35") then
     {
         gosub INFO_CHECK
         if %lirums < 120 then goto NOCOIN
         gosub AUTOMOVE 166
         gosub FERRYLOGIC
     }
if (("$zoneid" == "47") && (matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0))) then gosub PORTAL_TIME
if (("$zoneid" == "47") && ($Athletics.Ranks >= %muspari.shortcut)) then gosub VELAKA_SHORTCUT
delay 0.0001
if ("$zoneid" == "47") then
     {
         gosub AUTOMOVE 117
         gosub FERRYLOGIC
         pause 0.5
     }
if ("$zoneid" == "41") then
     {
         gosub AUTOMOVE 2
         pause 0.5
         send east
	    echo
	    echo *** Traveling the long dusty road to Theren
	    echo *** Don't type anything - takes 30+ seconds...
	    echo
         waitforre ^Just when it seems
         pause 0.5
	    send go wall
	    pause 0.5
         put #mapper reset
         pause 0.5
         pause 0.2
     }
if ("$zoneid" == "127") then gosub AUTOMOVE south
if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 49
	}
if ("$zoneid" == "40a") then gosub AUTOMOVE 125
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "40") && ($Athletics.Ranks >= %rossmansouth)) then gosub AUTOMOVE 213
if (("$zoneid" == "40") && ($Athletics.Ranks < %rossmansouth)) then
     {
        echo ** Athletics NOT high enough for Jantspyre - Taking Ferry!
        gosub INFO_CHECK
        evalmath BoarNeeded ($circle * 20)
        if (%lirums < %BoarNeeded) then goto NOCOIN
        gosub AUTOMOVE 263
        pause 0.2
     }
if ("$zoneid" == "40a") then
	{
     gosub INFO_CHECK
	evalmath BoarNeeded ($circle * 20)
	if (%lirums < %BoarNeeded) then
		{
		gosub AUTOMOVE 125
		goto NOCOIN
		}
	gosub AUTOMOVE 68
	gosub JOINLOGIC
	}
if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 49
	}
if ("$zoneid" == "127") then gosub AUTOMOVE south
if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 49
	}
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "116") then gosub AUTOMOVE 3
if ("$zoneid" == "114") then
          {
              gosub INFO_CHECK
              if (%dokoras < 120) then goto NOCOIN
              gosub AUTOMOVE 4
              gosub FERRYLOGIC
              send west
              wait
              pause 0.2
          }
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if ("$zoneid" == "123") then gosub AUTOMOVE 175
if ("$zoneid" == "42") then gosub AUTOMOVE 2
if ("$zoneid" == "59") then gosub AUTOMOVE 12
if ("$zoneid" == "114") then
          {
              gosub INFO_CHECK
              if (%dokoras < 120) then goto NOCOIN
              gosub AUTOMOVE 1
              gosub FERRYLOGIC
              send go oak doors
              pause 0.5
              pause 0.2
          }
if ("$zoneid" == "40a") then gosub AUTOMOVE 125
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "40") && ($Athletics.Ranks >= %rossmansouth)) then
     {
          echo ** Athletics high enough for Jantspyre - Taking shortcut!
          gosub AUTOMOVE 213
     }
if (("$zoneid" == "40") && ($Athletics.Ranks < %rossmansouth)) then
          {
              echo ** Athletics NOT high enough for Jantspyre - Taking Ferry!
              gosub INFO_CHECK
              if (%lirums < 140) then goto NOCOIN
              gosub AUTOMOVE 36
              pause 0.2
              gosub FERRYLOGIC
          }
if ("$zoneid" == "34a") then gosub AUTOMOVE 134
if ("$zoneid" == "34") then
     {
          if (($roomid > 120) && ($roomid < 153)) then
               {
                    gosub AUTOMOVE 121
                    if matchre("$roomdesc", "pair of ropes tied to trees") then
                         {
                              gosub STOWING
                              send climb rope
                              pause 0.5
                              gosub SHUFFLE_SOUTH
                         }
               }
          gosub AUTOMOVE 15
     }
if ("$zoneid" == "33a") then gosub AUTOMOVE 46
if ("$zoneid" == "33") then gosub AUTOMOVE 1
if ("$zoneid" == "32") then gosub AUTOMOVE 1
if ("$zoneid" == "31") then gosub AUTOMOVE 1
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "30") then
     {
          ### CHECK HERE TO MAKE SURE BURDEN IS NOT TOO HIGH AT LOWER RANKS
          if ((($Athletics.Ranks < 170) && (%burden > 2)) || (($Athletics.Ranks < 190) && (%burden > 3))) then
               {
                    echo * BURDEN TOO HIGH FOR FALDESU RIVER @ CURRENT RANKS!
                    goto ILLITHI_FERRY
               }
          if ($Athletics.Ranks >= %faldesu) then goto ILLITHI_11
     }
if ("$zoneid" != "30") then goto ILLITHI_11
if ($Athletics.Ranks >= %faldesu) then goto ILLITHI_11
ILLITHI_FERRY:
if ("$zoneid" == "30") then
          {
              echo ** Athletics NOT high enough for Faldesu - Taking Ferry!
              gosub INFO_CHECK
              if (%lirums < 140) then goto NOCOIN
              gosub AUTOMOVE 103
              pause 0.4
              gosub FERRYLOGIC
          }
ILLITHI_11:
if (("$zoneid" == "30") && ($Athletics.Ranks >= %faldesu)) then
          {
              echo ** Athletics high enough for Faldesu - Taking River!
              gosub AUTOMOVE 203
              gosub AUTOMOVE 79
          }
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "13") then gosub AUTOMOVE 71
if ("$zoneid" == "12a") then gosub AUTOMOVE 60
if ("$zoneid" == "4a") then gosub AUTOMOVE 15
if ("$zoneid" == "4") then gosub AUTOMOVE 14
if ("$zoneid" == "8") then gosub AUTOMOVE 43
if ("$zoneid" == "10") then gosub AUTOMOVE 116
if ("$zoneid" == "9b") then gosub AUTOMOVE 9
if ("$zoneid" == "14b") then gosub AUTOMOVE 217
if ("$zoneid" == "11") then gosub AUTOMOVE 2
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (("$zoneid" == "1") && matchre("%detour", "(alfren|leth|bone)")) then goto ILLITHI_2
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
ILLITHI_2:
if ("$zoneid" == "1") then
          {
              if ("$guild" == "Thief") then
                  {
                      if ($Athletics.Ranks >= %undersegoltha) then
                          {
                              gosub AUTOMOVE 650
						pause 0.5
                              gosub AUTOMOVE 23
                          }
                  }
              if (($Athletics.Ranks >= %segoltha) && ("$zoneid" == "1")) then
                  {
                      echo ** Athletics High enough for Segoltha! Taking shortcut!
                      gosub AUTOMOVE 476
                      gosub SEGOLTHA_SOUTH
                  }
              if ("$zoneid" == "1") then
                  {
                      echo ** Athletics not high enough for Segoltha - Taking ferry!
                      gosub INFO_CHECK
                      if %kronars < 100 then goto NOCOIN
                      gosub AUTOMOVE 236
                      gosub FERRYLOGIC
                  }
              pause
              put south
              wait
              put #mapper reset
          }
if (("$zoneid" == "50") && matchre("%destination", "(haizen|yeehar|oasis|hvaral|forns?t?e?d?|elbain|el'bain|alfren|rossm?a?n?|viper|leucro?|misens|beiss|sorrow|ushnish|caravan?s?a?r?y?|dokt|west|stone|knife|wolf|tiger|dirge|arthe|kaerna?|river|haven|riverhaven|theren|lang|throne|zaulfu?n?|rakash|muspar?i?|zaulfung|cross?|crossing)") && ($Athletics.Ranks > %segoltha)) then gosub SEGOLTHA_NORTH
if ("$zoneid" == "50") then gosub SEGOLTHA_SOUTH
if ("$zoneid" == "1a") then gosub AUTOMOVE 23
if (("$zoneid" == "67") && matchre("%detour", "alfren")) then
          {
              goto CROSSING
          }
if (("$zoneid" == "62") && matchre("%detour", "alfren")) then
          {
              gosub AUTOMOVE leth
          }
if (("$zoneid" == "61") && matchre("%detour", "alfren")) then
          {
              gosub AUTOMOVE cross
              pause 0.2
          }
if (("$zoneid" == "60") && matchre("%detour", "alfren")) then
          {
              gosub AUTOMOVE 42
              goto ARRIVED
          }
if ("$zoneid" == "60") then gosub AUTOMOVE 57
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if ("$zoneid" == "59") then gosub AUTOMOVE 12
if ("$zoneid" == "58") then gosub AUTOMOVE 2
if ("$zoneid" == "61") then gosub AUTOMOVE 130
if ("$zoneid" == "63") then gosub AUTOMOVE 112
if (("$zoneid" == "62") && matchre("%detour", "gondola")) then
          {
              gosub AUTOMOVE 2
              goto ARRIVED
          }
if (("$zoneid" == "62") && matchre("%detour", "(bone|germ)")) then
          {
              gosub AUTOMOVE 101
              goto ARRIVED
          }
if (("$zoneid" == "62") && ("$guild" == "Thief") && ($Athletics.Ranks >= %undergondola) && ($Athletics.Ranks < 600)) then
          {
               send khri flight harrier
               pause
               pause 0.3
          }
if (("$zoneid" == "62") && ("$guild" == "Ranger") && ($Athletics.Ranks >= %undergondola)) then
          {
               echo
               echo * Casting Athleticism!
               echo
               send prep athleticism 10
               pause 10
               send cast
               pause 0.3
          }
if (("$zoneid" == "62") && ($Athletics.Ranks >= %undergondola)) then
          {
               echo
               echo * Athletics high enough for Undergondola! Taking shortcut!
               echo
               if ($Athletics.Ranks < 620) then
                    {
                         send get my heavy rope
                         wait
                         pause 0.4
                         send glance
                         pause 0.1
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my braided rope
                                   wait
                                   pause 0.4
                              }
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my climbing rope
                                   wait
                                   pause 0.4
                              }
                    }
               gosub AUTOMOVE 41
               pause
               if matchre("$game", "(?i)DRF") then
                   {
                        gosub MOVE sw
                        gosub MOVE sw
                        gosub MOVE s
                        gosub AUTOMOVE 153
                        goto ILITHI_3
                   }
               if ("$game" != "DRF") then
                   {
                        gosub MOVE sw
                        gosub MOVE sw
                        pause 0.2
                        put go blockade
                        pause 0.8
                        pause 0.1
                        gosub AUTOMOVE 153
                   }
          }
if (("$zoneid" == "62") && ("$game" = "DRF")) then
          {
              gosub AUTOMOVE 41
              gosub MOVE sw
              gosub MOVE sw
              gosub MOVE s
              pause 0.5
              gosub AUTOMOVE 2
              gosub FERRYLOGIC
              goto ILITHI_3
          }
if (("$zoneid" == "62") && ("$game" != "DRF")) then
          {
              gosub AUTOMOVE 41
              gosub MOVE sw
              gosub MOVE sw
              pause 0.1
              gosub MOVE go blockade
              pause 0.8
              pause 0.1
              gosub AUTOMOVE 2
              gosub FERRYLOGIC
              goto ILITHI_3
          }
if ("$zoneid" == "62") then
          {
              gosub AUTOMOVE 2
              gosub FERRYLOGIC
          }
ILITHI_3:
if (("$zoneid" == "69") && matchre("%detour", "ye{2,}t")) then
          {
              echo
              echo ####################
              echo * CONGRATULATIONS!!!!
              echo * SECRET YOLO OPTION SELECTED!
              echo * SPECIAL SURPRISE AHEAD!!!!!!
              echo ####################
              echo
              pause 0.9
              pause 0.3
              gosub AUTOMOVE 530
              echo
              echo #############
              echo * YEEEEEEEEEET!!!!!
              echo #############
              echo
              goto ARRIVED
          }
if (("$zoneid" == "69") && matchre("%detour", "(horse|spire|wyvern)")) then
          {
              if ("%detour" == "horse") then gosub AUTOMOVE 199
              if ("%detour" == "spire") then gosub AUTOMOVE 334
              if ("%detour" == "wyvern") then gosub AUTOMOVE 15
              goto ARRIVED
          }
if ("$zoneid" == "65") then gosub AUTOMOVE 1
if (("$zoneid" == "66") && ("%detour" == "garg")) then
          {
              gosub AUTOMOVE 167
              goto ARRIVED
          }
#if (("$zoneid" == "69") && ("%shardcitizen" == "yes")) then gosub AUTOMOVE 31
if ("$zoneid" == "69") then
     {
          if ($Athletics.Ranks > 350) then
               {
                    echo
                    echo * Athletics high enough for Shard Walls! Climbing Wall
                    echo
                    gosub AUTOMOVE 10
                    pause 0.01
                    send climb wall
                    pause 0.5
                    pause 0.3
                    gosub MOVE north
                    gosub MOVE climb ladder
                    pause 0.001
               }
     }
if ("$zoneid" == "69") then gosub AUTOMOVE 1
if ("$zoneid" == "68a") then gosub AUTOMOVE 29
if (("$zoneid" == "68") && matchre("%detour", "(adan'f|corik)")) then
          {
              if ("%detour" == "corik") then gosub AUTOMOVE 114
              if ("%detour" == "adan'f") then gosub AUTOMOVE 29
              goto ARRIVED
          }
if ("$zoneid" == "68") then
     {
          if ($Athletics.Ranks > 350) then
               {
                    echo
                    echo * Athletics high enough for Shard Walls! Climbing Wall
                    echo
                    gosub AUTOMOVE 2
                    pause 0.01
                    send climb wall
                    pause 0.5
                    pause 0.3
               }
     }
if (("$zoneid" == "68") && ("$guild" == "Thief")) then gosub AUTOMOVE 225
if ("$zoneid" == "67a") then gosub AUTOMOVE shard
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)yes")) then gosub AUTOMOVE 1
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)no")) then gosub AUTOMOVE 15
if (("$zoneid" == "67") && matchre("alfren", "%detour")) then
          {
              goto CROSSING
          }
if (("$zoneid" == "67") && ("$guild" == "Thief") && matchre("%detour", "(steel|ylono|fayrin|horse|spire|wyvern)")) then
          {
              gosub AUTOMOVE 566
              gosub AUTOMOVE 23
          }
if (("$zoneid" == "67") && ("$guild" == "Thief") && matchre("%detour", "(adan'f|corik)")) then
          {
              gosub AUTOMOVE 228
              pause
              send climb embrasure
              wait
              if ("%detour" == "adan'f") then gosub AUTOMOVE 29
              if ("%detour" == "corik") then gosub AUTOMOVE 114
          }
if (("$zoneid" == "67") && matchre("%detour", "ye{2,}t")) then gosub AUTOMOVE west
if (("$zoneid" == "67") && matchre("%detour", "(steel|ylono|fayrin|horse|spire|wyvern|corik|adan'f)")) then gosub AUTOMOVE 132
if (("$zoneid" == "66") && matchre("%detour", "(steel|fayrin|ylono|corik|adan'f)")) then
          {
              if ("%detour" == "steel") then gosub AUTOMOVE 99
              if ("%detour" == "fayrin") then gosub AUTOMOVE 127
              if ("%detour" == "ylono") then gosub AUTOMOVE 495
              if matchre("%detour", "(corik|adan'f)") then
                  {
                      if ("$guild" == "Thief") then
                          {
                              gosub AUTOMOVE 66
                              put go trail
                              pause 0.5
                              pause 0.1
                              gosub MOVE south
                              gosub MOVE south
                              pause 0.2
                              gosub AUTOMOVE shard
                              gosub AUTOMOVE 228
                              pause
                              send climb embrasure
                              wait
                          }
                      if (!matchre("%shardcitizen", "(?i)yes") && ("$zoneid" == 66)) then
                          {
                              gosub AUTOMOVE 216
                              gosub AUTOMOVE 230
                          }
                      if (matchre("%shardcitizen", "(?i)yes") && ("$zoneid" == 66) && ($roomid > 54)) then
                          {
                              gosub AUTOMOVE 215
                              gosub AUTOMOVE 230
                          }
                      if ("$zoneid" == "66") then gosub AUTOMOVE 3
                      if ("%detour" == "adan'f") then gosub AUTOMOVE 29
                      if ("%detour" == "corik") then gosub AUTOMOVE 114
                  }
              goto ARRIVED
          }
if (("$zoneid" == "66") && matchre("%detour", "(horse|spire|wyvern)")) then
          {
              gosub AUTOMOVE 217
              if ("%detour" == "horse") then gosub AUTOMOVE 199
              if ("%detour" == "spire") then gosub AUTOMOVE 334
              if ("%detour" == "wyvern") then gosub AUTOMOVE 15
          }
if ("$zoneid" == "66") then
     {
          if ($Athletics.Ranks > 350) then
          {
               echo ** Athletics high enough for Shard Walls! Climbing Wall
               gosub AUTOMOVE 70
               pause 0.1
               send climb wall
               pause 0.5
               pause 0.3
               gosub MOVE east
               gosub MOVE climb ladder
               pause 0.001
          }
     }
if (("$zoneid" == "66") && ("$guild" == "Thief")) then
          {
               gosub AUTOMOVE 66
               gosub MOVE go trail
               pause 0.2
               gosub MOVE south
               gosub MOVE south
               pause 0.2
               gosub AUTOMOVE shard
          }
if ("$zoneid" == "66a") then gosub AUTOMOVE shard
if (matchre("%shardcitizen", "(?i)yes") && ("$zoneid" == 66) && ($roomid > 54)) then gosub AUTOMOVE 215
if ("$zoneid" == "66") then gosub AUTOMOVE 216
if ("$zoneid" == "67") then gosub AUTOMOVE 81
if (("$zoneid" == "67") && matchre("%detour", "gondola")) then
          {
              gosub AUTOMOVE north
              gosub AUTOMOVE platform
              goto ARRIVED
          }
if matchre("%detour", "aesry") then
          {
              if matchre("$game", "DRF") then goto AESRY_LONG
              gosub AUTOMOVE 734
              gosub JOINLOGIC
              gosub AUTOMOVE 113
          }
if (("$zoneid" == "69") && matchre("%detour", "ye{2,}t")) then
          {
              echo
              echo ##################
              echo * CONGRATULATIONS!
              echo * SECRET YOLO OPTION SELECTED!
              echo * YOU FOUND THE TOP SECRET MISSION
              echo * ABORT NOW IF YE ARE SCARED
              echo ##################
              echo
              pause
              gosub AUTOMOVE 530
              echo
              echo ######################
              echo * ABORT NOW IF YE ARE SCARED
              echo ######################
              echo
              pause 2
              echo ** LAST WARNING TO HIT ESC!
              pause 2
              echo
              echo #######
              echo * YEEEEET!!!
              echo #######
              echo
              goto ARRIVED
          }
goto ARRIVED
#################################################################################
THERENGIA:
THEREN:
var label THERENGIA
## IF IN RATHA - HEAD BACK TO MAINLAND
if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?|ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|kerle?o?r?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)")) then
    {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
               {
                    if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
               }
## TAKE MAMMOTHS FROM RATHA - TO FC - THEN BACK TO MAINLAIND (ACENAMACRA)
        var ToRatha 0
        gosub AUTOMOVE 24
        pause 0.5
        gosub MOVE go rocks
        pause
        gosub JOINLOGIC
        pause
        gosub JOINLOGIC
        gosub AUTOMOVE 2
    }
## IF IN RATHA AND GOING TO RIVERHAVEN/THEREN AREA - TAKE THE KREE'LA
     if (("$zoneid" == "90") && !matchre("%destination", "(?i)\b(rath?a?|aesr?y?|hara|taisg?a?t?h?)")) then
          {
               if matchre("%destination", "(?i)\b(ross?m?a?n?s?|rive?r?h?a?v?e?n?|have?n?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|oasi?s?|haize?n?|yeehar?|zaul?f?u?n?g?)\b") then
                    {
                         gosub AUTOMOVE 1
                         gosub FERRYLOGIC
                    }
               gosub AUTOMOVE 2
               gosub FERRYLOGIC
          }
if (("$zoneid" == "42") && matchre("%detour", "muspari")) then
     {
          gosub AUTOMOVE gate
     }
if (("$zoneid" == "47") && matchre("%destination", "muspari")) then goto ARRIVED
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "48") && matchre("%detour", "muspari")) then
     {
          gosub AUTOMOVE 3
          gosub FERRYLOGIC
          pause 0.3
     }
if (("$zoneid" == "48") && !matchre("%destination", "(oasis|yeehar|haizen|kerle?o?r?|hvar?a?l?)")) then
     {
          gosub AUTOMOVE 1
          gosub FERRYLOGIC
          pause 0.3
     }
if (("$zoneid" == "42") && ("%detour" == "rakash")) then gosub AUTOMOVE lang
if ("$zoneid" == "7a") then gosub AUTOMOVE NTR
if ("$zoneid" == "2") then gosub AUTOMOVE cross
if ("$zoneid" == "1a") then gosub AUTOMOVE cross
if ("$zoneid" == "2a") then gosub AUTOMOVE cross
if ("$zoneid" == "6")  then gosub AUTOMOVE cross
if ("$zoneid" == "67a") then gosub AUTOMOVE shard
if matchre("$zoneid", "106|107|108") then goto QITRAVEL
if (matchre("%destination", "(ratha|hara?j?a?a?l?|mriss|merk)") && matchre("$zoneid", "\b(1|30|40|42|47|61|66|67|90|99|107|108|116)\b")) then
     {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
          {
               if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
          }
     if (matchre("$game", "(?i)DRF") && matchre("%destination", "\brath?a?") || (%premium == 1) && matchre("%destination", "\brath?a?")) then
               {
                    echo *** GOING TO FC
                    gosub TO_SEACAVE
                    gosub AUTOMOVE 2
                    var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 252
                    goto ARRIVED
               }
      if (matchre("$game", "(?i)DRF") && matchre("%destination", "(?i)\b(haraj?a?a?l?|mriss|merk)")) then
          {
               echo ** TO FANG COVE
               gosub TO_SEACAVE
               gosub AUTOMOVE 3
               gosub JOINLOGIC
               if matchre("%destination", "\bhara?j?a?a?l") then goto ARRIVED
          }
    }
if (matchre("$zonename", "(Hara'jaal|Mer'Kresh|M'Riss)") && !matchre("%destination", "(?i)\b(haraj?a?a?l?|mriss|merk|mer'k)")) then
          {
              var backuplabel THERENGIA
              var backupdetour %detour
              var detour mriss
              var tomainland 1
              goto QITRAVEL
          }
#debug 10
if (("$zoneid" == "150") && matchre("$game", "(?i)DRF") && ("%detour" == "hara")) then
          {
              gosub AUTOMOVE 3
              gosub FERRYLOGIC
              pause
          }
if (("$zoneid" == "35") && ("%detour" != "throne")) then
          {
              gosub INFO_CHECK
              if (%lirums < 240) then goto NOCOIN
              gosub AUTOMOVE 166
              gosub FERRYLOGIC
              pause
          }
if ("$zoneid" == "127") then gosub AUTOMOVE 510
if ("$zoneid" == "126") then gosub AUTOMOVE 49
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "116") then gosub AUTOMOVE 3
if ("$zoneid" == "114") then
          {
              gosub INFO_CHECK
              if (%dokoras < 140) then goto NOCOIN
              gosub AUTOMOVE 1
              gosub FERRYLOGIC
              send go oak doors
              waitforre ^Obvious
              pause 0.1
          }
if (("$zoneid" == "113") && ("$roomid" == "1")) then gosub AUTOMOVE 5
if ("$zoneid" == "123") then gosub AUTOMOVE 175
if ("$zoneid" == "69") then gosub AUTOMOVE 1
if ("$zoneid" == "68a") then gosub AUTOMOVE 29
if ("$zoneid" == "68b") then gosub AUTOMOVE 44
if ("$zoneid" == "68") then
     {
     if (matchre("$roomname", "(Blackthorn Canyon|Corik's Wall|Stormfells|Shadow's Reach|Reach Forge|Darkling Wood, Trader Outpost)") || (($roomid > 67) && ($roomid < 75))) then
          {
               gosub AUTOMOVE 68
               gosub AUTOMOVE 65
               gosub AUTOMOVE 62
               pause 0.1
          }
     if ($Athletics.Ranks > 250) then
          {
               echo ** Athletics high enough for Shard Walls! Taking Walls
               gosub AUTOMOVE 2
               pause 0.2
               put climb wall
               wait
               pause 0.4
          }
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)yes")) then
     {
          gosub AUTOMOVE 1
          gosub AUTOMOVE 135
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)no")) then gosub AUTOMOVE 15
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "67") && ("$guild" == "Thief")) then
          {
              gosub AUTOMOVE 566
              pause 0.5
              gosub AUTOMOVE 23
          }
if ("$zoneid" == "67a") then gosub AUTOMOVE STR
if ("$zoneid" == "67") then gosub AUTOMOVE 132
if (matchre("%destination", "(?i)\b(ratha|hara?j?a?a?l?|mriss|merk)") && matchre("$zoneid", "\b(1|30|42|47|61|66|67|90|99|107|108|116)\b")) then
     {
          if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
          {
               if ("$zoneid" == "66") then gosub AUTOMOVE east
               if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
          }
     if (matchre("$game", "(?i)DRF") && matchre("%destination", "\brath?a?") || (%premium == 1) && matchre("%destination", "\brath?a?")) then
               {
                    echo *** GOING TO FC
                    gosub TO_SEACAVE
                    gosub AUTOMOVE 2
                    var ToRatha 1
                    gosub JOINLOGIC
                    gosub AUTOMOVE 252
                    goto ARRIVED
               }
      if (matchre("$game", "(?i)DRF") && matchre("%destination", "(?i)\b(haraj?a?a?l?|mriss|merk)")) then
          {
               echo ** TO FANG COVE
               gosub TO_SEACAVE
               gosub AUTOMOVE 2
               gosub JOINLOGIC
               goto ARRIVED
          }
    }
if (("$zoneid" == "66") && matchre("%detour", "gondola")) then
          {
              gosub AUTOMOVE platform
              goto ARRIVED
          }
if (("$zoneid" == "66") && ("$guild" == "Thief") && ($Athletics.Ranks >= %undergondola) && ($Athletics.Ranks < 600)) then
          {
               put khri flight harrier
               pause
          }
if (("$zoneid" == "66") && ("$guild" == "Ranger") && ($Athletics.Ranks >= %undergondola)) then
          {
               put prep athlet 10
               pause 8
               put cast
          }
if (("$zoneid" == "66") && ($Athletics.Ranks >= %undergondola)) then
          {
               echo ** Athletics high enough for Undergondola! Taking shortcut!
               if ($Athletics.Ranks < 620) then
                    {
                         send get my heavy rope
                         wait
                         pause 0.4
                         send glance
                         pause 0.1
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my braided rope
                                   wait
                                   pause 0.4
                              }
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my climbing rope
                                   wait
                                   pause 0.4
                              }
                    }
               gosub AUTOMOVE 317
          }
if (("$zoneid" == "66") && ($Athletics.Ranks < %undergondola)) then
          {
              echo ** Athletics too low for Undergondola - Taking Gondola!
              gosub AUTOMOVE 156
              pause
              gosub FERRYLOGIC
          }
if ("$zoneid" == "65") then gosub AUTOMOVE 44
delay 0.0001
if ("$zoneid" == "63") then gosub AUTOMOVE 112
if ("$zoneid" == "62") then gosub AUTOMOVE 100
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if ("$zoneid" == "59") then gosub AUTOMOVE 12
if ("$zoneid" == "58") then gosub AUTOMOVE 2
if (("$zoneid" == "50") && ($Athletics.Ranks > %segoltha)) then gosub SEGOLTHA_NORTH
if ("$zoneid" == "50") then gosub SEGOLTHA_SOUTH
if ("$zoneid" == "61") then gosub AUTOMOVE 115
if (("$zoneid" == "50") && ($Athletics.Ranks < %segoltha)) then gosub AUTOMOVE STR
if (("$zoneid" == "60") && ("$guild" == "Thief")) then
          {
              if ($Athletics.Ranks >= %undersegoltha) then
                  {
                      gosub AUTOMOVE 107
				  pause 0.5
				  gosub AUTOMOVE 6
                  }
          }
if (("$zoneid" == "60") && ($Athletics.Ranks >= %segoltha)) then gosub AUTOMOVE 108
if (("$zoneid" == "60") && ($Athletics.Ranks < %segoltha)) then
          {
              echo ** Athletics too low for Segoltha - Taking Ferry
              gosub INFO_CHECK
              if %kronars < 100 then goto NOCOIN
              gosub AUTOMOVE 42
              pause
              gosub FERRYLOGIC
          }
if (("$zoneid" == "50") && ($Athletics.Ranks > %segoltha)) then gosub SEGOLTHA_NORTH
if ("$zoneid" == "13") then gosub AUTOMOVE 71
if ("$zoneid" == "4a") then gosub AUTOMOVE 15
if ("$zoneid" == "32") then gosub AUTOMOVE 1
if ("$zoneid" == "4") then gosub AUTOMOVE 14
if ("$zoneid" == "8") then gosub AUTOMOVE 43
if ("$zoneid" == "10") then gosub AUTOMOVE NTR
if ("$zoneid" == "9b") then gosub AUTOMOVE 9
if ("$zoneid" == "14b") then gosub AUTOMOVE 217
if ("$zoneid" == "11") then gosub AUTOMOVE 2
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "1") then
     {
          if ($invisible == 1) then
               {
                    gosub AUTOMOVE N gate
                    gosub AUTOMOVE NTR
                    goto THERENGIA_1
               }
          gosub AUTOMOVE 171
     }
THERENGIA_1:
if (("$zoneid" == "7") && matchre("%detour", "(muspari|oasis)") && ("$game" != "DRF")) then
          {
              gosub AUTOMOVE 271
              gosub JOINLOGIC
              goto ARRIVED
          }
if (("$zoneid" == "7") && ("%detour" == "caravansary")) then
          {
              gosub AUTOMOVE caravan
              goto ARRIVED
          }
### CHECK HERE TO MAKE SURE BURDEN IS NOT TOO HIGH AT LOWER RANKS
if ("$zoneid" == "7") then
     {
          if ((($Athletics.Ranks < 170) && (%burden > 2)) || (($Athletics.Ranks < 190) && (%burden > 3))) then
               {
                    echo * BURDEN TOO HIGH FOR FALDESU RIVER @ CURRENT RANKS!
                    goto THERENGIA_FERRY
               }
          if ($Athletics.Ranks >= %faldesu) then goto THERENGIA_2
     }
if ("$zoneid" != "7") then goto THERENGIA_2
if ($Athletics.Ranks >= %faldesu) then goto THERENGIA_2
THERENGIA_FERRY:
if ("$zoneid" == "7") then
          {
              echo ** Athletics too low for Faldesu - Taking Ferry
              gosub INFO_CHECK
              if (%lirums < 140) then goto NOCOIN
              gosub AUTOMOVE 81
              gosub FERRYLOGIC
          }
THERENGIA_2:
if (("$zoneid" == "7") && ($Athletics.Ranks >= %faldesu)) then
     {
         gosub AUTOMOVE 197
         pause 0.1
         send #mapper reset
         pause 0.5
         pause 0.2
         if ("$zoneid" == "14c") then gosub FALDESU_NORTH
     }
if (("$zoneid" == "7") && ($Athletics.Ranks >= %faldesu)) then
     {
         gosub AUTOMOVE 197
         pause 0.1
         send #mapper reset
         pause 0.5
         pause 0.2
     }
if ("$zoneid" == "14c") then gosub FALDESU_NORTH
if ("$zoneid" == "33a") then
	{
		gosub AUTOMOVE 8
		pause 0.5
		gosub AUTOMOVE 48
		pause 0.1
          send #mapper reset
          pause 0.5
          pause 0.2
	}
if ("$zoneid" == "33") then gosub AUTOMOVE 1
if (("$zoneid" == "31") && ("%detour" == "zaulfung")) then
     {
          gosub AUTOMOVE 89
          pause 0.1
          gosub MOVE go curving path
          pause 0.5
          gosub SICKLY_TREE
     }
if ("$zoneid" == "31") then
     {
          gosub AUTOMOVE 1
          pause 0.1
          send #mapper reset
          pause 0.0001
     }
if (("$zoneid" == "34a") && !matchre("%detour", "rossman")) then gosub AUTOMOVE forest
if (("$zoneid" == "34") && matchre("%detour", "rossman")) then
          {
              gosub INFO_CHECK
              if (%lirums < 70) then goto NOCOIN
              gosub AUTOMOVE 22
              goto ARRIVED
          }
if (("$zoneid" == "34") && matchre("%detour", "(lang|theren|rakash|muspari|oasis|fornsted|el'bain|hvaral)")) then
     {
     if (($roomid < 120) || ($roomid > 153)) then
          {
               gosub AUTOMOVE 53
               if matchre("$roomobjs", "two fragile ropes") then
                    {
                         gosub STOWING
                         send climb rope
                         pause 0.5
                         gosub SHUFFLE_NORTH
                    }
          }
          gosub AUTOMOVE 137
     }
if (("$zoneid" == "34") && matchre("%detour", "(haven|zaulfung|throne)")) then
          {
              if (($roomid > 120) && ($roomid < 153)) then
                    {
                    if ($Athletics.Ranks < %rossmansouth) then gosub AUTOMOVE 137
                    if ($Athletics.Ranks >= %rossmansouth) then
                         {
                              gosub AUTOMOVE 121
                              if matchre("$roomdesc", "pair of ropes tied to trees") then
                                   {
                                        gosub STOWING
                                        send climb rope
                                        pause 0.5
                                        gosub SHUFFLE_SOUTH
                                   }
                         }
                  }
               if ("$zoneid" == "34") then gosub AUTOMOVE 15
               if ("$zoneid" == "34") then gosub AUTOMOVE 15
               if ("$zoneid" == "33a") then gosub AUTOMOVE 46
               if ("$zoneid" == "33a") then gosub AUTOMOVE 46
               if ("$zoneid" == "33") then gosub AUTOMOVE 1
               if ("$zoneid" == "33") then gosub AUTOMOVE 1
          }
if (("$zoneid" == "47") && (matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0))) then gosub PORTAL_TIME
if (("$zoneid" == "47") && ($Athletics.Ranks >= %muspari.shortcut)) then gosub VELAKA_SHORTCUT
if ("$zoneid" == "47") then
          {
              echo
              echo ** Athletics too LOW for Muspari Shortcut - Taking Long Route
              echo
              gosub AUTOMOVE 117
              gosub FERRYLOGIC
          }
if (("$zoneid" == "41") && matchre("%detour", "(muspari|fornsted|oasis|hvaral)")) then
          {
		     if matchre("%destination", "(?i)kerle?o?r?") then
				{
				     gosub AUTOMOVE 80
				     goto ARRIVED
				}
               if matchre("%detour", "fornsted") then
				{
				     gosub AUTOMOVE 91
				     goto ARRIVED
				}
               gosub PASSPORT_CHECK
               if (%passport == 0) then
				{
				     echo
				     echo *** MISSING A PASSPORT!!!
				     echo *** RETURNING TO THEREN TO GET ONE
				     echo
				     pause
				     gosub AUTOMOVE 53
				     pause 0.5
				     send east
				     waitforre ^Just when it seems
				     pause 0.5
				     send go wall
				     pause 0.5
				     pause 0.1
				     put #mapper reset
				     pause 0.3
				     pause 0.4
				     gosub GET_PASSPORT
				     gosub AUTOMOVE 376
				     pause 0.5
				     pause 0.1
				     send west
				     echo
				     echo *** Traveling the long dusty road to Ker'leor
				     echo *** Don't type anything - takes 30+ seconds...
				     echo
				     waitforre ^Just when it seems
				     pause
				     put #mapper reset
				}
               if matchre("%detour", "(muspari|oasis)") then
                    {
					echo
					echo ** Athletics too low for Muspari Shortcut - Taking Long Route
					echo
					gosub AUTOMOVE 91
					gosub PASSPORT
					gosub AUTOMOVE 160
					if ($Athletics.Ranks >= %muspari.shortcut) then goto HAIZEN_SHORTCUT
					gosub FERRYLOGIC
					gosub STOWING
                    }
          }
if (("$zoneid" == "48") && matchre("%detour", "oasis")) then
     {
          gosub AUTOMOVE 22
          if matchre("%destination", "(?i)oasis?") then goto ARRIVED
     }
if (("$zoneid" == "41") && !matchre("%detour", "(muspari|fornsted|oasis|hvaral)")) then
          {
              gosub AUTOMOVE 2
              pause 0.5
              send east
		    echo
		    echo *** Traveling the long dusty road to Theren
		    echo *** Don't type anything - takes 30+ seconds...
		    echo
              waitforre ^Just when it seems
              pause 0.5
		    send go wall
		    pause 0.5
              put #mapper reset
		    pause 0.8
          }
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "47") && matchre("%detour", "muspari")) then
          {
              gosub AUTOMOVE 235
              goto ARRIVED
          }
if ("$zoneid" == "47") then
          {
              gosub AUTOMOVE 117
              gosub FERRYLOGIC
          }
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "30") && matchre("%detour", "(rossman|lang|theren|rakash|muspari|oasis|fornsted|el'bain|mriss|merk|hara|hvaral)")) then
          {
              if ($Athletics.Ranks < %rossmannorth) then
                  {
                      echo
                      echo ** Athletics too low for Rossman Shortcut - Taking Ferry
                      echo
                      gosub INFO_CHECK
                      if (%lirums < 140) then goto NOCOIN
                      gosub AUTOMOVE 99
                      gosub FERRYLOGIC
                  }
              if ($Athletics.Ranks >= %rossmannorth) then
                  {
                      echo
                      echo ** Athletics high enough for Jantspyre River - Taking Rossman's Shortcut!
                      echo
                      gosub AUTOMOVE 174
                      gosub AUTOMOVE 29
                      gosub AUTOMOVE 8
				  pause
				  gosub AUTOMOVE 48
                      if ("%detour" == "rossman") then
                          {
                              gosub AUTOMOVE 22
                              goto ARRIVED
                          }
                      gosub AUTOMOVE 53
                      if matchre("$roomobjs", "two fragile ropes") then
                           {
                              gosub STOWING
                              send climb rope
                              pause 0.5
                              gosub SHUFFLE_NORTH
                           }
                      gosub AUTOMOVE 137
                  }
          }
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "106") && matchre("%detour", "(merk|mriss)")) then
          {
              gosub AUTOMOVE 101
              pause 0.1
              gosub FERRYLOGIC
          }
if (("$zoneid" == "106") && matchre("%detour", "ratha")) then
          {
              gosub AUTOMOVE 1
              pause 0.1
              gosub FERRYLOGIC
          }
if (("$zoneid" == "107") && matchre("%detour", "mriss")) then
          {
              gosub AUTOMOVE 113
              pause 0.1
              gosub FERRYLOGIC
          }
### GET COINS FOR FERRY TRAVELS
if ("$zoneid" == "116") then
			{
               gosub INFO_CHECK
			evalmath TherenCoin $circle*20
			if (%dokoras < %TherenCoin) then goto NOCOIN
			gosub AUTOMOVE 217
			}
if ("$zoneid" == "126") then
			{
               gosub INFO_CHECK
			evalmath TherenCoin $circle*20
			if (%dokoras < %TherenCoin) then
				{
				gosub AUTOMOVE 49
				goto NOCOIN
				}
			gosub AUTOMOVE 103
			}
if ("$zoneid" == "127") then
			{
               gosub INFO_CHECK
			evalmath TherenCoin $circle*20
			if (%dokoras < %TherenCoin) then
				{
				gosub AUTOMOVE 510
				gosub AUTOMOVE 49
				goto NOCOIN
				}
			gosub AUTOMOVE 363
			gosub JOINLOGIC
			}
# if matchre("rakash", "(?i)%detour") then goto ARRIVED
if ("$zoneid" == "40a") then gosub AUTOMOVE 125
if "$zoneid" == "42" && "%detour" != "theren" then gosub AUTOMOVE 2
if (("$zoneid" == "40") && matchre("$game", "(?i)DRX") && (%portal == 1) && !matchre("%detour", "(?i)(el'bain|lang|rakash)") && (%ported == 0)) then gosub PORTAL_TIME
PASSPORT_RECOVER:
if (("$zoneid" == "40") && matchre("%detour", "(muspari|oasis|fornsted|hvaral)")) then
          {
              gosub PASSPORT_CHECK
              if (%passport == 0) then gosub GET_PASSPORT
          }
if (("$zoneid" == "40") && ("%detour" == "rossman")) then
          {
              gosub AUTOMOVE 213
              gosub AUTOMOVE 22
              goto ARRIVED
          }
if (("$zoneid" == "40") && matchre("%detour", "(?i)(lang|rakash|el'bain|mriss|merk|hara)")) then
          {
              if ("%detour" == "el'bain") then
                  {
                      gosub AUTOMOVE 142
                      goto ARRIVED
                  }
              if ("%detour" == "lang") then
                  {
                      gosub AUTOMOVE 1
                      goto ARRIVED
                  }
              if ("%detour" == "rakash") then
                  {
                      gosub AUTOMOVE 263
                      gosub AUTOMOVE 96
                      goto ARRIVED
                  }
              if (matchre("%detour", "(mriss|merk|hara)") && !matchre("$game", "(?i)DRF")) then
                  {
                      gosub AUTOMOVE 305
                      gosub JOINLOGIC
                      goto QITRAVEL
                  }
              if (matchre("%detour", "(mriss|merk|hara)") && matchre("$game", "(?i)DRF")) then
                  {
                      gosub AUTOMOVE 305
                      gosub JOINLOGIC
                      goto QITRAVEL
                  }
          }
if (("$zoneid" == "40") && matchre("%detour", "(?i)(haven|zaulfung|throne)")) then
          {
              if ($Athletics.Ranks >= %rossmansouth) then
                  {
                      echo
                      echo ** Athletics high enough for Jantspyre River - Taking Rossman's Shortcut!
                      echo
                      gosub AUTOMOVE 213
                      gosub AUTOMOVE 121
                      if matchre("$roomdesc", "pair of ropes tied to trees") then
                         {
                             gosub STOWING
                             send climb rope
                             pause 0.5
                             gosub SHUFFLE_SOUTH
                         }
               if ("$zoneid" == "34") then gosub AUTOMOVE 15
               if ("$zoneid" == "34") then gosub AUTOMOVE 15
               if ("$zoneid" == "33a") then gosub AUTOMOVE 46
               if ("$zoneid" == "33a") then gosub AUTOMOVE 46
               if ("$zoneid" == "33") then gosub AUTOMOVE 1
               if ("$zoneid" == "33") then gosub AUTOMOVE 1
                    }
              if ($Athletics.Ranks < %rossmansouth) then
                  {
                      echo ** Athletics too low for Rossman Shortcut - Taking Ferry
                      gosub INFO_CHECK
                      if (%lirums < 140) then goto NOCOIN
                      gosub AUTOMOVE 36
                      gosub FERRYLOGIC
                  }
          }
if (("$zoneid" == "40") && ("%detour" == "theren")) then gosub AUTOMOVE 211
if (("$zoneid" == "42") && ("%detour" == "theren")) then
          {
              gosub AUTOMOVE 56
              goto ARRIVED
          }
if (("$zoneid" == "40") && matchre("%detour", "(muspari|oasis|fornsted|hvaral)")) then
          {
              gosub AUTOMOVE 376
              pause 0.5
              send west
		    echo
		    echo *** Traveling the long dusty road to Ker'leor
		    echo *** Don't type anything - takes 30+ seconds...
		    echo
              waitforre ^Just when it seems
              pause
              put #mapper reset
          }
if (("$zoneid" == "41") && matchre("%destination", "(?i)kerle?o?r?")) then
          {
              gosub AUTOMOVE 80
              goto ARRIVED
          }
if (("$zoneid" == "41") && matchre("%detour", "fornsted")) then
          {
              gosub AUTOMOVE 91
              goto ARRIVED
          }
if (("$zoneid" == "41") && ("%detour" == "hvaral")) then
          {
              gosub AUTOMOVE 91
              gosub PASSPORT
              gosub AUTOMOVE 145
              goto ARRIVED
          }
if (("$zoneid" == "41") && matchre("%detour", "(muspari|oasis)")) then
          {
              gosub AUTOMOVE 91
              gosub PASSPORT
              gosub AUTOMOVE 160
              if ($Athletics.Ranks >= %muspari.shortcut) then goto HAIZEN_SHORTCUT
              gosub FERRYLOGIC
          }
if (("$zoneid" == "48") && matchre("%detour", "oasis")) then
     {
          gosub AUTOMOVE 22
          if matchre("%destination", "(?i)oasi?s?") then goto ARRIVED
     }
if (("$zoneid" == "41") && matchre("%detour", "(rossman|lang|theren|rakash|el'bain|haven|zaulfung)")) then
          {
              gosub AUTOMOVE 2
              pause 0.1
              send east
              waitforre ^Just when
              pause
		    send go wall
		    pause 0.5
              put #mapper reset
          }
if (("$zoneid" == "30") && ("%detour" == "throne")) then
          {
              gosub AUTOMOVE throne city barge
              gosub FERRYLOGIC
              goto ARRIVED
          }
if (("$zoneid" == "30") && ("%detour" == "zaulfung")) then
          {
              gosub AUTOMOVE 203
              gosub AUTOMOVE 100
          }
if ("$zoneid" == "30") then
          {
              gosub AUTOMOVE 8
              goto ARRIVED
          }
if (("$zoneid" == "48") && matchre("%destination", "(haize?n?|yeehar)")) then
     {
          gosub AUTOMOVE 66
          goto VELAKA_DUNES
     }
gosub STOWING
goto ARRIVED
#######################################################################
SHUFFLE_SOUTH:
     if ($roomid == 121) then
          {
               echo *** ROPE OCCUPIED - TRYING AGAIN IN 20..
               pause 20
               if ($monstercount > 0) then gosub RETREAT
               send climb rope
               pause 0.5
               pause 0.2
               goto SHUFFLE_SOUTH
          }
     pause 0.001
     send shuffle south
     pause
     pause 0.5
     if ($roomid == 53) then return
     if matchre("$roomdesc", "The trail twists around") then return
     pause 0.01
     pause 0.01
     if ($stunned == 1) then waiteval ($stunned == 0)
     if ($standing == 0) then gosub STAND
     if ($roomid == 121) then
          {
               if ($monstercount > 0) then gosub RETREAT
               send climb rope
               pause 0.8
               pause 0.5
          }
     goto SHUFFLE_SOUTH
SHUFFLE_NORTH:
     if ($roomid == 53) then
          {
               echo *** ROPE OCCUPIED - TRYING AGAIN IN 20..
               pause 20
               if ($monstercount > 0) then gosub RETREAT
               send climb rope
               pause 0.5
               pause 0.2
               goto SHUFFLE_NORTH
          }
     pause 0.001
     if ($monstercount > 0) then gosub RETREAT
     send shuffle north
     pause
     pause 0.5
     if ($roomid == 121) then return
     if matchre("$roomdesc", "A steep-sided ravine") then return
     pause 0.01
     pause 0.01
     if ($stunned == 1) then waiteval ($stunned == 0)
     if ($standing == 0) then gosub STAND
     if ($roomid == 53) then
          {
               if ($monstercount > 0) then gosub RETREAT
               send climb rope
               pause 0.8
               pause 0.5
          }
     goto SHUFFLE_NORTH
#######################################################################
SICKLY_TREE:
     pause 0.001
     echo *** LOOKING FOR THE SICKLY TREE
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMWEIGHT northeast
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "sickly tree") then goto SICKLY_TREE_2
     gosub RANDOMWEIGHT west
     goto SICKLY_TREE
SICKLY_TREE_2:
     pause 0.001
     put climb sickly tree
     pause 0.5
     pause 0.3
     if ("$zoneid" == "31") then goto SICKLY_TREE
     return
VELAKA_DUNES:
     pause 0.01
     if (matchre("%destination", "(haize?n?)") && matchre("$roomobjs", "(?i)twisting trail")) then
          {
               gosub MOVE go trail
               pause 0.3
               gosub AUTOMOVE 29
               goto ARRIVED
          }
     if (matchre("%destination", "(oasis?)") && matchre("$roomobjs", "(?i)path")) then
          {
               gosub MOVE go path
               pause 0.3
               gosub AUTOMOVE 2
               goto ARRIVED
          }
     if (matchre("%destination", "yeeha?r?") && matchre("$roomobjs", "(?i)canyon")) then
          {
               gosub MOVE go canyon
               pause 0.1
               gosub AUTOMOVE 49
               goto ARRIVED
          }
     gosub RANDOMMOVE
     goto VELAKA_DUNES

HAIZEN_SHORTCUT:
     echo ########################
     echo *** WE HAVE 700+ ATHLETICS!~
     echo *** TAKING DESERT DUNES SHORTCUT TO MUSPARI
     echo ########################
     pause
     gosub AUTOMOVE 208
     pause
     gosub AUTOMOVE 66
HAIZEN_SHORTCUT_1:
     pause 0.2
     if (matchre("%destination", "(haize?n?|muspar?i?)") && matchre("$roomobjs", "(?i)twisting trail")) then
          {
               gosub MOVE go trail
               pause 0.3
               gosub AUTOMOVE 29
               if matchre("%destination", "haize?n?") then goto ARRIVED
               goto HAIZEN_SHORTCUT_2
          }
     if (matchre("%destination", "oasi?s?") && matchre("$roomobjs", "(?i)path")) then
          {
               gosub MOVE go path
               pause 0.3
               gosub AUTOMOVE 2
               goto ARRIVED
          }
     if (matchre("%destination", "yeeha?r?") && matchre("$roomobjs", "(?i)canyon")) then
          {
               gosub MOVE go canyon
               pause 0.1
               gosub AUTOMOVE 49
               goto ARRIVED
          }
     gosub RANDOMMOVE
     goto HAIZEN_SHORTCUT_1
HAIZEN_SHORTCUT_2:
     pause 0.2
     gosub AUTOMOVE 36
     pause 0.2
HAIZEN_SHORTCUT_3:
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE southwest
     gosub MOVE west
     gosub MOVE northwest
     gosub MOVE west
     gosub MOVE southwest
     gosub MOVE west
     gosub MOVE southwest
     gosub MOVE west
     gosub MOVE northwest
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE northwest
     gosub MOVE west
     gosub MOVE southwest
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
     gosub MOVE west
HAIZEN_SHORTCUT_33:
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE southwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE west
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE southwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE northwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE southwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE west
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE southwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE west
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE west
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE southwest
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     gosub MOVE west
     if matchre("$roomobjs", "black stones") then goto HAIZEN_SHORTCUT_22
     if ($zoneid != 47) then goto HAIZEN_SHORTCUT_33
     goto HAIZEN_SHORTCUT_3
HAIZEN_SHORTCUT_22:
     pause 0.4
     gosub MOVE go stone
     pause
HAIZEN_SHORTCUT_4:
     echo **** Trying to Navigate the stupid Velaka Desert...
     echo **** Looking for the "rocky trail"
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "rocky trail") then goto HAIZEN_SHORTCUT_5
     gosub RANDOMMOVE
     goto HAIZEN_SHORTCUT_4
HAIZEN_SHORTCUT_5:
     gosub MOVE go trail
     pause 0.5
     goto ARRIVED


VELAKA_SHORTCUT:
     echo ########################
     echo *** WE HAVE 700+ ATHLETICS!~
     echo *** TAKING DESERT DUNES SHORTCUT FROM MUSPARI
     echo ########################
     pause
     if ("$zoneid" == "48") then goto VELAKA_SHORTCUT_3
     if ("$roomid" != "0") then gosub AUTOMOVE 118
VELAKA_SHORTCUT_1:
     pause 0.01
     echo *** LOOKING FOR THE BLACK STONES
     if matchre("$roomobjs", "black stones") then
          {
               gosub MOVE go stone
               pause 0.3
               goto VELAKA_SHORTCUT_2
          }
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMEAST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMMOVE
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMMOVE
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMMOVE
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMMOVE
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMMOVE
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_1
     gosub RANDOMWEST
     goto VELAKA_SHORTCUT_1
VELAKA_SHORTCUT_2:
     echo
     echo ** TRUDGING THROUGH THE DESERT
     echo ** NICE AND EASY... HOPE WE DON'T GET LOST..
     echo
     gosub MOVE east
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE northeast
     gosub MOVE southeast
     gosub MOVE northeast
     gosub MOVE east
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE east
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE east
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE southeast
     gosub MOVE east
     gosub MOVE east
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE southeast
     gosub MOVE east
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE northeast
     gosub MOVE east
     gosub MOVE southeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
VELAKA.SHORTCUT.22:
VELAKA_SHORTCUT_22:
     gosub MOVE northeast
     gosub MOVE east
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE east
     gosub MOVE southeast
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE southeast
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     gosub MOVE east
     gosub MOVE south
     gosub MOVE southeast
     if matchre("$roomobjs", "black stones") then goto VELAKA_SHORTCUT_2
     if ($roomid == 0) then goto VELAKA_SHORTCUT_22
VELAKA_SHORTCUT_3:
     pause 0.4
     gosub MOVE go twisting trail
     pause
VELAKA_SHORTCUT_4:
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMMOVE
     if matchre("$roomobjs", "broad valley") then goto VELAKA_SHORTCUT_5
     gosub RANDOMMOVE
     goto VELAKA_SHORTCUT_4
VELAKA_SHORTCUT_5:
     pause 0.1
     gosub MOVE go valley
     pause 0.5
     gosub AUTOMOVE dry
     pause 0.5
     return
######################################################################################
FORF:
var label FORF
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if matchre("$zoneid", "(Hara'jaal|Mer'Kresh|M'Riss)") then
          {
              var backuplabel FORF
              var backupdetour %detour
              var detour mriss
              var tomainland 1
              goto QITRAVEL
          }
if ("$zoneid" == "48") then
     {
          gosub AUTOMOVE 1
          gosub FERRYLOGIC
          pause
     }
if (("$zoneid" == "35") && ("%detour" != "throne")) then
          {
              gosub INFO_CHECK
              if (%lirums < 240) then goto NOCOIN
              gosub AUTOMOVE 166
              gosub FERRYLOGIC
              pause
          }
if (("$zoneid" == "47") && (matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0))) then gosub PORTAL_TIME
if (("$zoneid" == "47") && ($Athletics.Ranks >= %muspari.shortcut)) then gosub VELAKA_SHORTCUT
if ("$zoneid" == "47") then
          {
              gosub AUTOMOVE 117
              gosub FERRYLOGIC
          }
if ("$zoneid" == "41") then
          {
              gosub AUTOMOVE 53
              pause 0.5
              send east
		    echo
		    echo *** Traveling the long dusty road to Theren
		    echo *** Don't type anything - takes 30+ seconds...
		    echo
              waitforre ^Just when it seems
              pause
		    send go wall
		    pause 0.5
              put #mapper reset
          }
if ("$zoneid" == "40a") then gosub AUTOMOVE 125
if ("$zoneid" == "42") then gosub AUTOMOVE 2
if (("$zoneid" == "40") && matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0)) then gosub PORTAL_TIME
if (("$zoneid" == "40") && ($Athletics.Ranks >= %rossmansouth)) then gosub AUTOMOVE 213
if (("$zoneid" == "40") && ($Athletics.Ranks < %rossmansouth)) then
          {
              echo ** Athletics too low for Rossman Shortcut - Taking Ferry
              gosub INFO_CHECK
		    evalmath BoarNeeded $circle*20
              if (%lirums < %BoarNeeded) then goto NOCOIN
              gosub AUTOMOVE 263
          }
if ("$zoneid" == "40a") then
			{
                    gosub INFO_CHECK
				evalmath BoarNeeded $circle*20
				if (%lirums < %BoarNeeded) then
					{
					gosub AUTOMOVE 125
					goto NOCOIN
					}
				gosub AUTOMOVE 68
				gosub JOINLOGIC
				goto FORF_3
			}
if ("$zoneid" == "34a") then gosub AUTOMOVE 134
if ("$zoneid" == "34") then gosub AUTOMOVE 15
if ("$zoneid" == "33a") then gosub AUTOMOVE 46
if ("$zoneid" == "33") then gosub AUTOMOVE 1
if ("$zoneid" == "32") then gosub AUTOMOVE 1
if ("$zoneid" == "31") then gosub AUTOMOVE river
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "30") && ($Athletics.Ranks < %faldesu)) then
          {
              echo ** Athletics too low for Faldesu - Taking Ferry
              gosub INFO_CHECK
              if (%lirums < 140) then goto NOCOIN
              gosub AUTOMOVE 103
              pause
              gosub FERRYLOGIC
          }
if (("$zoneid" == "30") && ($Athletics.Ranks >= %faldesu)) then
          {
              ## TO FALDESU
              gosub AUTOMOVE 203
              gosub AUTOMOVE 79
          }
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "14c") then gosub FALDESU_SOUTH
if ("$zoneid" == "13") then gosub AUTOMOVE 71
if ("$zoneid" == "4a") then gosub AUTOMOVE 15
if ("$zoneid" == "4") then gosub AUTOMOVE 14
if ("$zoneid" == "8") then gosub AUTOMOVE 43
if ("$zoneid" == "10") then gosub AUTOMOVE NTR
if ("$zoneid" == "9b") then gosub AUTOMOVE 9
if ("$zoneid" == "14b") then gosub AUTOMOVE 217
if ("$zoneid" == "11") then gosub AUTOMOVE 2
if ("$zoneid" == "7") then gosub AUTOMOVE 349
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if ("$zoneid" == "1") then
          {
              if ("$guild" == "Thief") then
                  {
                      if ($Athletics.Ranks >= %undersegoltha) then
                          {
                              gosub AUTOMOVE 650
                              gosub AUTOMOVE 23
                          }
                  }
              if (($Athletics.Ranks >= %segoltha) && ("$zoneid" == "1")) then
                  {
                      gosub AUTOMOVE 476
                      gosub SEGOLTHA_SOUTH
                  }
              if ("$zoneid" == "1") then
                  {
                      echo ** Athletics too low - Taking Ferry
                      gosub INFO_CHECK
                      if %kronars < 100 then goto NOCOIN
                      gosub AUTOMOVE 236
                      gosub FERRYLOGIC
                  }
              pause
              put south
              wait
              put #mapper reset
          }
if ("$zoneid" == "50") then gosub SEGOLTHA_SOUTH
if ("$zoneid" == "60") then gosub AUTOMOVE 57
if ("$zoneid" == "58") then gosub AUTOMOVE 2
if (("$zoneid" == "61") && ("%detour" == "ain")) then gosub AUTOMOVE 126
if (("$zoneid" == "114") && ("%detour" != "ain")) then
          {
              gosub INFO_CHECK
              if (%dokoras < 120) then goto NOCOIN
              gosub AUTOMOVE 4
              gosub FERRYLOGIC
              gosub MOVE west
          }
if (("$zoneid" == "63") && ($Athletics.Ranks < %undergondola)) then
          {
              gosub AUTOMOVE 112
              gosub AUTOMOVE 100
              gosub AUTOMOVE 126
          }
if (("$zoneid" == "112") && ("$guild" == "Ranger") && ($Athletics.Ranks >= %undergondola)) then
          {
               put prep athlet 10
               pause 8
               put cast
          }
if (("$zoneid" == "112") && ("$guild" == "Thief") && ($Athletics.Ranks >= %undergondola) && ($Athletics.Ranks < 600)) then
          {
               put khri flight harrier
               pause 0.5
               pause 0.4
          }
if (("$zoneid" == "112") && ("%detour" == "ain")) then
          {
              if ($Athletics.Ranks >= %undergondola) then
                  {
                      gosub AUTOMOVE 112
                      gosub AUTOMOVE 130
                  }
              if ($Athletics.Ranks < %undergondola) then
                  {
                      gosub INFO_CHECK
                      if (%dokoras < 120) then goto NOCOIN
                      gosub AUTOMOVE 98
                      gosub FERRYLOGIC
                  }
          }
if ("$zoneid" == "112") then gosub AUTOMOVE 112
if ("$zoneid" == "58") then gosub AUTOMOVE 2
if ("$zoneid" == "61") then gosub AUTOMOVE 130
if ("$zoneid" == "63") then gosub AUTOMOVE 112
if (("$zoneid" == "62") && ($Athletics.Ranks >= %undergondola)) then
          {
               if ($Athletics.Ranks < 620) then
                    {
                         send get my heavy rope
                         wait
                         pause 0.4
                         send glance
                         pause 0.1
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my braided rope
                                   wait
                                   pause 0.4
                              }
                         if !matchre("$righthand $lefthand", "rope") then
                              {
                                   send get my climbing rope
                                   wait
                                   pause 0.4
                              }
                    }
             gosub AUTOMOVE 41
             pause
             if matchre("$game", "(?i)DRF") then
                   {
                        gosub MOVE SW
                        gosub MOVE SW
                        gosub MOVE S
                        gosub AUTOMOVE 153
                        goto FORF_2
                   }
             if ("$game" != "DRF") then
                   {
                        gosub MOVE SW
                        gosub MOVE SW
                        gosub MOVE go blockade
                        gosub AUTOMOVE 153
                        goto FORF_2
                   }
          }
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (matchre("$game", "(?i)DR") && ("$zoneid" == "62")) then
          {
              gosub AUTOMOVE 41
              gosub MOVE SW
              gosub MOVE SW
              gosub MOVE go blockade
              pause 0.1
              gosub AUTOMOVE 2
              gosub FERRYLOGIC
          }
if (matchre("$game", "(?i)DRF") && ("$zoneid" == "62")) then
          {
              gosub AUTOMOVE 41
              gosub MOVE SW
              pause 0.1
              gosub MOVE SW
              gosub MOVE S
              pause 0.1
              gosub AUTOMOVE 2
              gosub FERRYLOGIC
          }
FORF_2:
if ("$zoneid" == "65") then gosub AUTOMOVE 1
if ("$zoneid" == "68b") then gosub AUTOMOVE 44
if ("$zoneid" == "68a") then gosub AUTOMOVE 29
if ("$zoneid" == "68") then
     {
     if (matchre("$roomname", "(Blackthorn Canyon|Corik's Wall|Stormfells|Shadow's Reach|Reach Forge|Darkling Wood, Trader Outpost)") || (($roomid > 67) && ($roomid < 75))) then
          {
               gosub AUTOMOVE 68
               gosub AUTOMOVE 65
               gosub AUTOMOVE 62
               pause 0.1
          }
     if ($Athletics.Ranks > 250) then
          {
               gosub AUTOMOVE 2
               pause 0.2
               put climb wall
               wait
               pause 0.4
          }
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)yes")) then
     {
          gosub AUTOMOVE 1
          pause 0.1
          gosub AUTOMOVE 135
     }
if (("$zoneid" == "68") && matchre("%shardcitizen", "(?i)no")) then gosub AUTOMOVE 15
if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
if (("$zoneid" == "67") && ("$guild" == "Thief")) then
          {
              gosub AUTOMOVE 566
              gosub AUTOMOVE 23
          }
if ("$zoneid" == "67a") then gosub AUTOMOVE STR
if ("$zoneid" == "67") then gosub AUTOMOVE West
if ("$zoneid" == "66") then gosub AUTOMOVE 217
delay 0.0001
if ("$zoneid" == "67a") then gosub AUTOMOVE STR
if ("$zoneid" == "67") then gosub AUTOMOVE West
if ("$zoneid" == "66") then gosub AUTOMOVE 217
if ("$zoneid" == "69") then
     {
          gosub AUTOMOVE 283
          pause 0.2
          put #mapper reset
          pause 0.2
     }
FORF_3:
if ("$zoneid" == "69") then
     {
          gosub AUTOMOVE 283
          pause 0.2
          put #mapper reset
          pause 0.2
     }
if (("$zoneid" == "127") && matchre("%detour", "(raven|outer|inner|ain)")) then gosub AUTOMOVE 510
if (("$zoneid" == "126") && matchre("%detour", "(raven|outer|inner|ain)")) then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 49
	}
if (("$zoneid" == "116") && matchre("%detour", "(raven|ain)")) then gosub AUTOMOVE 3
if (("$zoneid" == "123") && ("%detour" == "ain")) then
          {
              gosub INFO_CHECK
              if (%dokoras < 120) then goto NOCOIN
              gosub AUTOMOVE 174
              gosub FERRYLOGIC
          }
if (("$zoneid" == "123") && ("%detour" == "raven")) then
          {
              gosub AUTOMOVE 133
              goto ARRIVED
          }
if ("$zoneid" == "123") then gosub AUTOMOVE 169
if (("$zoneid" == "116") && ("%detour" == "outer")) then
          {
              gosub AUTOMOVE 225
              goto ARRIVED
          }
if (("$zoneid" == "116") && ("%detour" == "inner")) then
          {
              gosub AUTOMOVE 96
              goto ARRIVED
          }
if (("$zoneid" == "113") && ("$roomid" == "4")) then
          {
              send west
              waitforre ^Obvious
          }
if (("$zoneid" == "113") && ("$roomid" == "8")) then
          {
              gosub MOVE north
          }
if (("$zoneid" == "114") && ("%detour" == "ain")) then gosub AUTOMOVE 34
if ("$zoneid" == "116") then gosub AUTOMOVE 217
if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE 103
	}
if ("$zoneid" == "127") then gosub AUTOMOVE 24
goto ARRIVED

AESRYBACK:
  pause 0.01
  pause 0.01
  var label AESRYBACK
  if ("$zoneid" == "98") then gosub AUTOMOVE 86
  if (matchre("$game", "(?i)DRX") && (%portal == 1) && (%ported == 0)) then gosub PORTAL_TIME
  if matchre("$game", "(?i)DRF") then goto AESRY_LONG
  gosub AUTOMOVE 427
  gosub JOINLOGIC
  return

QITRAVEL:
  pause 0.01
  var label QITRAVEL
  if (matchre("$game", "(?i)DRX") && (%portal == 1)) then
     {
          if (matchre("$zoneid", "\b(1|30|40|47|67|90|99|107|116)\b") && (%ported == 0)) then gosub PORTAL_TIME
     }
  if !matchre("106|107|108", "$zoneid") then goto therengia
  if (("$zoneid" == "108") && matchre("%detour", "(merk|hara)")) then
            {
                gosub AUTOMOVE 151
                if ("$roomid" != "151") then gosub AUTOMOVE 151
                gosub FERRYLOGIC
            }
  if (("$zoneid" == "107") && ("%detour" == "hara")) then
            {
                gosub AUTOMOVE 78
                gosub FERRYLOGIC
                gosub AUTOMOVE 173
            }
  if (("$zoneid" == "106") && matchre("$game", "(?i)DRF")) then
            {
                gosub AUTOMOVE 102
                gosub JOINLOGIC
                pause
                put #mapper reset
                goto %label
            }
  if (("$zoneid" == "106") && matchre("%detour", "(merk|mriss)")) then
            {
                gosub AUTOMOVE 101
                gosub FERRYLOGIC
            }
  if (("$zoneid" == "107") && ("%detour" == "merk")) then
            {
                gosub AUTOMOVE 194
                goto ARRIVED
            }
  if (("$zoneid" == "107") && ("%detour" == "mriss")) then
            {
                gosub AUTOMOVE 113
                gosub FERRYLOGIC
            }
  if ((%tomainland) && !matchre("$game", "(?i)DRF")) then
            {
                gosub AUTOMOVE 222
                var tomainland 0
                var label %backuplabel
                var detour %backupdetour
                gosub JOINLOGIC
                pause
                put #mapper reset
                goto %label
            }
### AIRSHIP FROM MRISS TO LANG IS ~NOT~ IN TF - TAKE BACKUP METHOD
  if ((%tomainland) && matchre("$game", "(?i)DRF")) then
            {
                echo ** TAKING MAMMOTHS BACK TO MAINLAND
                var ToRatha 0
                var label %backuplabel
                var detour %backupdetour
                gosub TO_SEACAVE
                gosub AUTOMOVE 2
                gosub JOINLOGIC
                pause
                put #mapper reset
                goto %label
                # gosub AUTOMOVE 151
                # gosub FERRYLOGIC
                # gosub AUTOMOVE 78
                # gosub FERRYLOGIC
                # gosub AUTOMOVE 102
                # gosub JOINLOGIC
            }
  if (("$zoneid" == "108") && ("%detour" == "mriss")) then
            {
                gosub AUTOMOVE 150
                goto ARRIVED
            }
     goto ARRIVED
#############################################################
ARRIVED:
     gosub STOWING
     if_2 then gosub AUTOMOVE %2 %3 %4
     ### Backup in case Automapper majorly screws up - Double check to make sure it's in the correct Zone ID
     ### If not at your destination will restart script from beginning - Only support for main cities for now
     if (matchre("%destination", "(?i)\b(cros?s?i?n?g?s?|xing?)") && ("$zoneid" != "1")) then goto START
     if (matchre("%destination", "(?i)\b(rive?r?h?a?v?e?n?|have?n?)") && ("$zoneid" != "30")) then goto START
     if (matchre("%destination", "(?i)\b(shar?d?)") && ("$zoneid" != "67")) then goto START
     if (matchre("%destination", "(?i)\b(leth)") && ("$zoneid" != "61")) then goto START
     if (matchre("%destination", "(?i)\b(hib?a?r?n?h?v?i?d?a?r?|out?e?r?)") && ("$zoneid" != "116")) then goto START
     if (matchre("%destination", "(?i)\b(theren?)") && ("$zoneid" != "42")) then goto START
     if (matchre("%destination", "(?i)\b(boar?c?l?a?n?)") && ("$zoneid" != "127")) then goto START
     echo
     echo ** AMAZING!!
     echo
     echo      |\          .(' *) ' .
     echo      | \        ' .*) .'*
     echo      |(*\      .*(// .*) .
     echo      |___\       // (. '*
     echo      (((''\     // '  * .
     echo      ((c'7')   /\)
     echo      ((((^))  /  \
     echo    .-')))(((-'   /
     echo       (((()) __/'
     echo        )))( |
     echo         (()
     echo          ))
     echo
     ##
  put #parse YOU ARRIVED!
  put #parse YOU ARRIVED!
  put #parse REACHED YOUR DESTINATION
  delay 0.000001
  put #parse YOU ARRIVED!
  put #parse REACHED YOUR DESTINATION
  # put #play Just Arrived.wav
  eval destination toupper("%destination")
  echo ## WOW! YOU ARRIVED AT YOUR DESTINATION: %destination in %t seconds!  That's FAST! ##
  echo ## STARTED FROM: %starting
  put #echo >Log #00c1ff * TRAVEL ARRIVAL: $zonename (Map: $zoneid | Room: $roomid)
  put #class arrive off
  exit
#####################################################################################
## ENGINE
STOPINVIS:
STOP_INVIS:
     delay 0.0001
     if ("$guild" == "Necromancer") then
          {
               gosub PUT release eotb
               pause 0.1
          }
     if ("$guild" == "Thief") then
          {
               gosub PUT khri stop silence vanish
               pause 0.1
          }
      if ("$guild" == "Ranger") then
          {
               gosub PUT release blend
               pause 0.1
          }
     if matchre("$guild", "(Moon Mage|Moon)") then
          {
               gosub PUT release rf
               pause 0.1
          }
     pause 0.1
     if ($invisible == 1) then
          {
               if ($SpellTimer.RefractiveField.active == 1) then gosub PUT release RF
               if ($SpellTimer.StepsofVuan.active == 1) then gosub PUT release SOV
               if ($SpellTimer.EyesoftheBlind.active == 1) then gosub PUT release EOTB
               if ($SpellTimer.Blend.active == 1) then gosub PUT release BLEND
               if ($SpellTimer.KhriSilence.active == 1) then gosub PUT khri stop silence
               if ($SpellTimer.KhriVanish.active == 1) then gosub PUT khri stop vanish
               pause 0.0001
          }
return
######################################################################################
# RIVER TRAVEL
SEGOLTHA_NORTH:
     pause 0.1
     if matchre("$roomid", "\b(24|25|26|27|28|29|31|42|43|44|45|46)\b") then gosub AUTOMOVE 23
     echo
     echo *** Swimming the Segoltha - Heading NORTH
     echo
    if (($roomid == 0) && ($north)) then
          {
               gosub MOVE north
               pause 0.1
               goto SEGOLTHA_NORTH
          }
    if ($north) then gosub MOVE north
    pause 0.1
    if matchre("$roomid", "\b(35|34|33|32)\b") then
          {
               pause 0.1
               gosub AUTOMOVE 3
			pause 0.8
          }
    if matchre("$roomid", "\b(6|5|4|3|2|1)\b") then
          {
               gosub AUTOMOVE crossing
			pause 0.8
               return
          }
     if matchre("$roomid", "\b(7|6|5)\b") then
          {
               gosub MOVE east
			pause 0.8
               goto SEGOLTHA_NORTH
          }
    if (($roomid == 0) && ($north)) then
          {
               gosub MOVE north
               pause 0.1
               goto SEGOLTHA_NORTH
          }
    if ($north) then gosub MOVE north
    pause 0.1
    goto SEGOLTHA_NORTH
SEGOLTHA_SOUTH:
     pause 0.1
     if ("$zoneid" == "1") then gosub AUTOMOVE segoltha
     if matchre("$roomid", "\b(24|25|26|27|28|29)\b") then
          {
               pause 0.1
               gosub AUTOMOVE south
               return
          }
     echo
     echo *** Swimming the Segoltha - Heading SOUTH
     echo
     if matchre("$roomid", "\b(1|2|3|4|5|6)\b") then
          {
               gosub AUTOMOVE 7
               goto SEGOLTHA_SOUTH
          }
    if (($roomid == 0) && ($south)) then
          {
               gosub MOVE south
               pause 0.1
               goto SEGOLTHA_SOUTH
          }
    if ($south) then gosub MOVE south
    pause 0.1
    if ((!$southwest) && (!$southeast) && (!$south)) then
          {
               pause 0.1
               gosub AUTOMOVE south
               return
          }
    goto SEGOLTHA_SOUTH
FALDESU_NORTH:
    echo
    echo *** Swimming the Faldesu - Heading NORTH
    echo
    gosub MoveAllTheWay north
    if ($northwest) then
         {
             gosub MOVE northwest
             gosub MoveAllTheWay northeast
         }
    if ((!$northwest) && (!$northeast) && (!$north)) then
         {
              gosub MOVE climb stone bridge
              pause 0.01
              put #mapper reset
              pause 0.001
              return
         }
    goto FALDESU_NORTH
FALDESU_SOUTH:
    echo
    echo *** Swimming the Faldesu - Heading SOUTH
    echo
    if ($south) then
         {
             gosub MOVE south
             pause 0.1
             goto FALDESU_SOUTH
         }
    if ($southwest) then
         {
             gosub MOVE southwest
             pause 0.1
             gosub MoveAllTheWay southeast
         }
    if ((!$southwest) && (!$southeast) && (!$south)) then
         {
              pause 0.1
              gosub MOVE climb stone bridge
              pause 0.01
              put #mapper reset
              pause 0.001
              return
         }
    goto FALDESU_SOUTH
MoveAllTheWay:
    # Keeps moving in a direction until it is no longer a portal option
    var direction $1
MovingAllTheWay:
    if $%direction then gosub MOVE %direction
    pause .1
    if $%direction then goto MovingAllTheWay
    return
PASSPORTCHECK:
  pause 0.2
  put get my passport
  wait
  pause 0.4
  if !matchre("$righthand $lefthand", "passport") then put get my passport from my portal
  pause
  pause
  if !matchre("$righthand $lefthand", "passport") then var passport 0
  if matchre("$righthand $lefthand", "passport") then var passport 1
  put stow passport
  pause 0.4
  return
################################################################################################################
### STANDALONE FERRY CHECK TO MAKE SURE WE AREN'T IN A FERRY (USED FOR RANDOMMOVE SUB IF SCRIPT GETS LOST IN A ROOMID == 0)
FERRY_CHECK:
  delay 0.000001
  var OffTransport dock
  action var OffTransport platform when a barge platform
  action var OffTransport pier when the Riverhaven pier
  action var OffTransport beach when You also see the beach|mammoth and the beach
  action var OffTransport ladder when You also see a ladder|mammoth and a ladder
  action var OffTransport wharf when the Langenfirth wharf
  action var OffTransport dock when Her Opulence\"?\]|Her Opulence\"?\]|Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)\"?\]|Aboard the Warship, Gondola\"?\]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks
  delay 0.0001
  matchre ONFERRY Her Opulence\"?\]|Her Opulence\"?\]|Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks|\[The Jolas, Fore Deck\]
  matchre ONMAMMOTH Aboard the Warship, Gondola|Aboard the Dirigible, Gondola|Aboard the Balloon, Gondola|Aboard the Mammoth, Platform|^An intricate network of silken rope|^A veritable spiderweb of ropes secures|Alongside a Wizened Ranger|^Thick, barnacle-encrusted ropes secure the platform|The Bardess' Fete, Deck|^Silken rigging suspends the sweeping teak
  matchre ONFERRY Secured to the gigantic balloon overhead, the armored ironwood gondola dangles on a convoluted network of hempen rope\.
  matchre ONFERRY ^One of the barge's crew members stops you and requests a transportation fee|A row of benches occupies the deck
  matchre ONFERRY Long, wide and low, this vessel is built for utility, but the hand of luxury can be discerned in the ornately carved walnut railings, down-cushioned benches and the well polished deck
  matchre ONFERRY ^A few weary travelers lean against a railing at the bow of this ferry, anxiously waiting to reach the opposite bank\.
  matchre ONFERRY ^The ferry rocks gently as you step aboard\. Surrounded by the cool, briny air of the Segoltha, you take your place on the deserted deck and gaze up into the night sky\.
  matchre ONFERRY ^Most of the passengers on this low riding barge have descended into quiet conversation, not wishing to stir the night\. A single lantern, swinging from the fore rail, pushes its dull gold rays across the dark water\.
  matchre ONFERRY ^This is the only barge of its type to ply the waters of Lake Gwenalion|^A white-washed wood railing surrounds the entire upper deck of the barge
  matchre ONFERRY ^The first of the massive barges to traverse Lake Gwenalion, \"Theren's Star\" still maintains a quiet elegance despite its apparent age\.
  matchre ONFERRY ^Long and low, the sleek lines of the ferry are designed so that it slips through the water with a minimum of disturbance\.
  matchre ONFERRY ^This particular skiff is roomy and solid with benches only slightly worn from use
  matchre ONFERRY ^The newly crafted skiff smells of fresh wood and paint\.
  matchre ONFERRY ^The warship (continues|rumbles)|^The din of battle abates as the Gnomish crew|^Sputtering loudly, the cast\-iron stove
  matchre ONFERRY ^The resounding boom of a nearby cannon|^A flaming arrow narrowly misses the balloon|^Your ears are left ringing as the crew begins to fire the cannons|^Fang's Peak sinks below the southern horizon
  matchre ONFERRY ^The Desert Wind barge is made up of a wooden flatboat mounted atop steel rails
  matchre ONFERRY ^The deck of the wooden barge is mostly covered with tightly packed crates and barrels, all tied down so as not to tumble about or fall overboard during the sometimes turbulent river journeys\.
  matchre ONFERRY ^A row of water-stained benches occupies the deck of the Imperial Glory, where wealthy passengers can sit at ease and view the beautiful landscape, rolling forests and a few sandy beaches, of southern Therengia\.
  matchre ONFERRY ^The light bowl-shaped boat has a blue leather hide stretched tightly over its birch sapling frame
  matchre ONFERRY ^Flecks of foam spray through the air when the Jolas cuts through the waves\.
  matchre ONFERRY ^The deck is split down the middle by an open pit, bracketed on each end by the two masts\.
  matchre ONFERRY ^Walking in this tiny area is difficult due to the litter of ropes, some coiled and some stretching from the railings and belaying pins up into the maze of wood and canvas above\.
  matchre ONFERRY ^In anticipation of the sudden influx of passengers, makeshift benches have been hastily constructed from kegs, driftwood, and nets stretched tight between boards, then have been cleverly placed so that they are as out of the way as possible\.
  matchre ONFERRY ^Passengers and cargo crowd the deck of the sleek, black galley\.
  matchre ONFERRY ^The light bowl-shaped boat has a new leathery hide stretched tightly over its birch sapling frame\.
  matchre ONFERRY ^The galley, like its twin, carries passengers and cargo, but it can easily become a war galley\.
  matchre ONFERRY ^The bowsprit attached to the jib boom on the bow is rigged to hold three triangular foresails in front of the foremast\.
  matchre ONFERRY ^The length of this ferry is filled to capacity with travelers making their way to the opposite bank of the Segoltha
  matchre ONFERRY ^A few weary travelers lean against a railing at the bow of this ferry
  matchre ONFERRY ^Passengers and cargo crowd the deck of the sleek, black galley\.|^The galley, like its twin, carries passengers and cargo,|^Grease spewed from the galley
  matchre ONFERRY ^The Selhin ties off to the Uaro Dock\!
  matchre ONFERRY You are aboard The Halasa Selhin|The Halasa Selhin, Main Deck|After years of varnishing, the main deck of the Halasa Selhin glistens like a becalmed sea
  matchre NOFERRY ^Encumbrance
  send look;-0.8 enc
  pause 0.5
  pause 0.2
  matchwait 5
NOFERRY:
  if matchre("$roomname", "Aboard the Mammoth") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Dirigible") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Warship") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Balloon") then goto ONMAMMOTH
  if matchre ("$roomname","Imperial") then goto ONFERRY
  if matchre ("$roomname","Kertigen") then goto ONFERRY
  if matchre ("$roomname","Hodierna") then goto ONFERRY
  if matchre ("$roomname","Opulence") then goto ONFERRY
  if matchre ("$roomname","Daring") then goto ONFERRY
  if matchre ("$roomname","Northern Pride") then goto ONFERRY
  if matchre ("$roomname","Theren's Star") then goto ONFERRY
  if matchre ("$roomname","Damaris") then goto ONFERRY
  if matchre ("$roomname","Evening Star") then goto ONFERRY
  if matchre ("$roomname","Birch Skiff") then goto ONFERRY
  if matchre ("$roomname","Polished Skiff") then goto ONFERRY
  if matchre ("$roomname","Desert Wind") then goto ONFERRY
  if matchre ("$roomname","Suncatcher") then goto ONFERRY
  if matchre ("$roomname","Riverhawk") then goto ONFERRY
  if matchre ("$roomname","Imperial Glory") then goto ONFERRY
  if matchre ("$roomname","Galley Cercorim") then goto ONFERRY
  if matchre ("$roomname","Jolas") then goto ONFERRY
  if matchre ("$roomname","Halasa Selhin") then goto ONFERRY
  if matchre("$roomobjs","the beach") then goto OFFTHERIDE
  if matchre("$roomobjs","a ladder") then goto OFFTHERIDE
  return
####################################################################################################
### BEGINNING FERRY CHECK LOGIC - CHECK WHICH LOCATION WE ARE IN (AND/OR WHICH DIRECTION WE ARE GOING) TO TAKE CORRECT FERRY
### THIS IS ONLY USED AS A STANDALONE CHECK WHEN STARTING THE SCRIPT ON A FERRY / GONDOLA
FERRYLOGIC:
  gosub INFO_CHECK
  if matchre("$roomname", "Aboard the Mammoth") then goto FERRY
  if matchre("$roomname", "Gondola") then
     {
         if matchre("%destination", "(?i)\b(acen?e?m?a?c?r?a?|cros?s?i?n?g?s?|xing?|knif?e?c?l?a?n?|tige?r?c?l?a?n?|dirg?e?|arth?e?d?a?l?e?|haiz?e?n?|oasis?|kaer?n?a?|ilay?a?t?a?i?p?|illa?y?a?t?a?i?p?a?|taipa|leth?d?e?r?i?e?l?|acen?a?m?a?c?r?a?|vipe?r?s?|guar?d?i?a?n?s?|leuc?r?o?s?|malod?o?r?o?u?s?|bucc?a?|dokt?|sorr?o?w?s?|misens?e?o?r?|beis?s?w?u?r?m?s?|ston?e?c?l?a?n?|bone?w?o?l?f?|germ?i?s?h?d?i?n?|alfr?e?n?s?|cara?v?a?n?s?a?r?y?|rive?r?h?a?v?e?n?|have?n?|ross?m?a?n?s?|ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|el'?b?a?i?n?s?|elb?a?i?n?s?|raka?s?h?|thro?n?e?|musp?a?r?i?|forn?s?t?e?d?|hvar?a?l?|zaul?f?u?n?g?|mri?s?s?|merk?r?e?s?h?|kre?s?h?|har?a?j?a?a?l?|rath?a?)\b") then
          {
               echo
               echo *** ON GONDOLA! - HEADING NORTH
               echo
               var direction north
               goto ONGONDOLA
          }
         if matchre("%destination", "(?i)\b(shar?d?|grani?t?e?|garg?o?y?l?e?|spir?e?|horse?c?l?a?n?|fayr?i?n?s?|steel?c?l?a?w?|cori?k?s?|ada?n?f?|ylo?n?o?|wyve?r?n?|aing?h?a?z?a?l?|rave?n?s?|hib?a?r?n?h?v?i?d?a?r?|out?e?r?|inne?r?|boar?c?l?a?n?|aes?r?y?|sur?l?a?e?n?i?s?|fan?g?|cov?e?)\b") then
          {
               echo
               echo *** ON GONDOLA! - HEADING SOUTH
               echo
               var direction south
               goto ONGONDOLA
          }
        if matchre("%destination", "\bgondola?\b") then goto ARRIVED
     }
  if matchre("$zoneid", "\b(1|7|30|35|60|40|41|47|48|90|113|106|107|108|150|998)\b") then goto FERRY
  if ("$zoneid" == "66") then
        {
            var direction north
            goto GONDOLA
        }
  if ("$zoneid" == "62") then
        {
            var direction south
            goto GONDOLA
        }
  if matchre("$roomname", "(Her Opulence\"?\]|Her Opulence\"?\]|Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)\"?\]|Aboard the Warship, Gondola\"?\]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks|\[The Jolas, Fore Deck\]|\[Aboard the Warship, Gondola\]|\[The Halasa Selhin, Main Deck\]|\[\?Aboard the Mammoth, Platform\])") then goto FERRY
  else goto NODESTINATION
GONDOLA:
  pause 0.1
  send look
  pause
  pause 0.5
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  matchre ONGONDOLA \[Gondola, Cab (North|South)\]
  matchwait 3
  echo
  echo *** Waiting for Gondola to arrive
  echo
GONDOLA_LOOP:
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  if matchre("$roomobjs", "gondola") then send go gondola
  if matchre("$roomname", "Gondola") then goto ONGONDOLA
  pause 2
  echo
  echo *** Waiting for Gondola to arrive
  echo
  goto GONDOLA_LOOP
ONGONDOLA:
  pause 0.8
  if ("%direction" == "north") && ($north == 1) then gosub MOVE north
  if ("%direction" == "south") && ($south == 1) then gosub MOVE south
GONDOLAWAIT:
  echo
  echo *** ON GONDOLA - Heading %direction
  echo
  #if ($out) then goto GONDOLAOUT
  waitforre ^With a soft
  if ($standing == 0) then gosub STAND
GONDOLAOUT:
  if ("%direction" == "north") && ($north == 1) then gosub MOVE north
  if ("%direction" == "south") && ($south == 1) then gosub MOVE south
  put look
  pause 0.8
  send out
  pause
  # put #mapper reset
  pause 0.2
  pause 0.2
  return

INVIS:
  gosub STOP_INVIS
#################################################################################
### MAIN FERRY LOGIC - CHECK FOR AND WAIT TO BOARD FERRY
FERRY:
  delay 0.0001
  var OffRide 0
  var OnFerry 0
  var TransportName NULL
  var OffTransport dock
  action var OffTransport platform when a barge platform
  action var OffTransport pier when the Riverhaven pier
  action var OffTransport beach when You also see the beach|mammoth and the beach
  action var OffTransport ladder when You also see a ladder|mammoth and a ladder
  action var OffTransport wharf when the Langenfirth wharf
  action var OffTransport dock when Her Opulence\"?\]|Her Opulence\"?\]|Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)\"?\]|Aboard the Warship, Gondola\"?\]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks
  action var TransportName Kertigen's Honor when Kertigen's Honor
  action var TransportName Hodierna's Grace when Hodierna's Grace
  action var TransportName Her Opulence when Her Opulence
  action var TransportName His Daring Exploit when His Daring Exploit
  action var TransportName Northern Pride when Northern Pride
  action var TransportName Theren's Star when Theren's Star
  action var TransportName The Damaris when The Damaris
  action var TransportName Evening Star when Evening Star
  action var TransportName Birch Skiff when Birch Skiff
  action var TransportName Polished Skiff when Polished Skiff
  action var TransportName Desert Wind when Desert Wind
  action var TransportName Suncatcher when Suncatcher
  action var TransportName Riverhawk when Riverhawk
  action var TransportName Imperial Glory when Imperial Glory
  action var TransportName Galley Cercorim when Galley Cercorim
  action var TransportName Jolas when Jolas
  action var TransportName Warship when Aboard the Warship
  action var TransportName Halasa Selhin when Halasa Selhin
  action var TransportName Night Sky when Night Sky
  action var TransportName Skirr'lolasu when Skirr'lolasu
  action var TransportName Kree'la when Kree'la
  action var TransportName Sanegazat when Sanegazat
  action var TransportName Degan when Degan
  action var OnFerry 1 when \[\"?Imperial Glory\"?
  action var OnFerry 1 when \[\"?Kertigen's Honor\"?
  action var OnFerry 1 when \[\"?Hodierna's Grace\"?
  action var OnFerry 1 when \[\"?Her Opulence\"?
  action var OnFerry 1 when \[\"?His Daring Exploit\"?
  action var OnFerry 1 when \[\"?Theren's Star\"?
  action var OnFerry 1 when \[\"?A Birch Skiff\"?
  action var OnFerry 1 when \[\"?A Highly Polished Skiff\"?
  action var OnFerry 1 when \[\"?Aboard the Warship\"?
  action var OnFerry 1 when \[\"?(The )?Desert Wind\"?
  action var OnFerry 1 when \[\"?(The )?Suncatcher\"?
  action var OnFerry 1 when \[\"?(The )?Damaris' Kiss\"?
  action var OnFerry 1 when \[\"?(The )?Evening Star\"?
  action var OnFerry 1 when \[\"?(The )?Riverhawk\"?
  action var OnFerry 1 when \[\"?(The )?Galley Cercorim\"?
  action var OnFerry 1 when \[\"?(The )?Jolas\"?
  action var OnFerry 1 when \[\"?(The )?Halasa Selhin\"?
  action var OnFerry 1 when \[\"?(The )?Night Sky\"?
  action var OnFerry 1 when \[\"?(The )?Kree'la\"?
  action var OnFerry 1 when \[\"?(The )?Skirr'lolasu\"?
  action var OnFerry 1 when \[\"?(The )?Galley Sanegazat\"?
  action var OnFerry 1 when \[\"?Degan\"?
  if ($invisible) then gosub STOP_INVIS
  delay 0.0001
  if (%OnFerry == 1) then goto ONFERRY
  echo
  echo ########################
  echo # Checking for a Transport...
  echo ########################
  echo
  matchre ONFERRY \[Her Opulence|\[Hodierna's Grace|\[Kertigen's Honor|\[His Daring Exploit|\[The Kree'la, Main Deck|\[The Skirr'lolasu, Main Deck|\[Northern Pride, Main Deck|\[Theren's Star, Deck|\[The Evening Star|\[The Damaris' Kiss|\[A Birch Skiff|\[A Highly Polished Skiff|\[The Desert Wind|\[The Suncatcher|\[The Riverhawk|\[Imperial Glory|\[Hodierna's Grace|\[Her Opulence|\[The Galley Cercorim|\[The Jolas, Fore Deck|\[The Halasa Selhin, Main Deck
  matchre ONMAMMOTH Aboard the Warship, Gondola|Aboard the Dirigible, Gondola|Aboard the Balloon, Gondola|Aboard the Mammoth, Platform|^An intricate network of silken rope|^A veritable spiderweb of ropes secures|Alongside a Wizened Ranger|^Thick, barnacle-encrusted ropes secure the platform|The Bardess' Fete, Deck|^Silken rigging suspends the sweeping teak
  matchre ONFERRY Secured to the gigantic balloon overhead, the armored ironwood gondola dangles on a convoluted network of hempen rope\.
  matchre ONFERRY ^One of the barge's crew members stops you and requests a transportation fee|A row of benches occupies the deck
  matchre ONFERRY ^The length of this ferry is filled to capacity with travelers making their way to the opposite bank of the Segoltha.
  matchre ONFERRY Long, wide and low, this vessel is built for utility, but the hand of luxury can be discerned in the ornately carved walnut railings, down-cushioned benches and the well polished deck
  matchre ONFERRY ^A few weary travelers lean against a railing at the bow of this ferry, anxiously waiting to reach the opposite bank\.
  matchre ONFERRY ^The ferry rocks gently as you step aboard\. Surrounded by the cool, briny air of the Segoltha, you take your place on the deserted deck and gaze up into the night sky\.
  matchre ONFERRY ^Most of the passengers on this low riding barge have descended into quiet conversation, not wishing to stir the night\. A single lantern, swinging from the fore rail, pushes its dull gold rays across the dark water\.
  matchre ONFERRY ^This is the only barge of its type to ply the waters of Lake Gwenalion|^A white-washed wood railing surrounds the entire upper deck of the barge
  matchre ONFERRY ^The first of the massive barges to traverse Lake Gwenalion, \"Theren's Star\" still maintains a quiet elegance despite its apparent age\.
  matchre ONFERRY ^Long and low, the sleek lines of the ferry are designed so that it slips through the water with a minimum of disturbance\.
  matchre ONFERRY ^This particular skiff is roomy and solid with benches only slightly worn from use
  matchre ONFERRY ^The newly crafted skiff smells of fresh wood and paint\.
  matchre ONFERRY ^The warship (continues|rumbles)|^The din of battle abates as the Gnomish crew|^Sputtering loudly, the cast-iron stove
  matchre ONFERRY ^The resounding boom of a nearby cannon|^A flaming arrow narrowly misses the balloon|^Your ears are left ringing as the crew begins to fire the cannons|^Fang's Peak sinks below the southern horizon
  matchre ONFERRY ^The Desert Wind barge is made up of a wooden flatboat mounted atop steel rails
  matchre ONFERRY ^The deck of the wooden barge is mostly covered with tightly packed crates and barrels, all tied down so as not to tumble about or fall overboard during the sometimes turbulent river journeys\.
  matchre ONFERRY ^A row of water-stained benches occupies the deck of the Imperial Glory, where wealthy passengers can sit at ease and view the beautiful landscape, rolling forests and a few sandy beaches, of southern Therengia\.
  matchre ONFERRY ^The light bowl-shaped boat has a blue leather hide stretched tightly over its birch sapling frame
  matchre ONFERRY ^Flecks of foam spray through the air when the Jolas cuts through the waves\.
  matchre ONFERRY ^The deck is split down the middle by an open pit, bracketed on each end by the two masts\.
  matchre ONFERRY ^Walking in this tiny area is difficult due to the litter of ropes, some coiled and some stretching from the railings and belaying pins up into the maze of wood and canvas above\.
  matchre ONFERRY ^In anticipation of the sudden influx of passengers, makeshift benches have been hastily constructed from kegs, driftwood, and nets stretched tight between boards, then have been cleverly placed so that they are as out of the way as possible\.
  matchre ONFERRY ^Passengers and cargo crowd the deck of the sleek, black galley\.
  matchre ONFERRY ^The light bowl-shaped boat has a new leathery hide stretched tightly over its birch sapling frame\.
  matchre ONFERRY ^The galley, like its twin, carries passengers and cargo, but it can easily become a war galley\.
  matchre ONFERRY ^The bowsprit attached to the jib boom on the bow is rigged to hold three triangular foresails in front of the foremast\.
  matchre ONFERRY ^The length of this ferry is filled to capacity with travelers making their way to the opposite bank of the Segoltha
  matchre ONFERRY ^A few weary travelers lean against a railing at the bow of this ferry
  matchre ONFERRY ^Passengers and cargo crowd the deck of the sleek, black galley\.|^The galley, like its twin, carries passengers and cargo,|^Grease spewed from the galley
  matchre ONFERRY ^The Selhin ties off to the Uaro Dock\!
  matchre ONFERRY You are aboard The Halasa Selhin|The Halasa Selhin, Main Deck|After years of varnishing, the main deck of the Halasa Selhin glistens like a becalmed sea
  matchre INVIS ^How do you expect .+ crew to let you onboard if they can't see you\?
  send look
  pause 0.3
  if matchre("$roomobjs", "Gnomish warship") then send join warship
  if matchre("$roomobjs", "Riverhawk") then send go riverhawk
  if matchre("$roomobjs", "Imperial") then send go imperial glory
  if matchre("$roomobjs", "Star") then send go ferry
  if matchre("$roomobjs", "skiff") then send go skiff
  if matchre("$roomobjs", "Kiss") then send go ferry
  if matchre("$roomobjs", "ferry") then send go ferry
  if matchre("$roomobjs", "barge") then send go barge
  if matchre("$roomobjs", "galley") then send go galley
  if matchre("$roomobjs", "Jolas") then send go jolas
  if matchre("$roomobjs", "Skirr'lolasu") then send go skirr
  if matchre("$roomobjs", "Kree'la") then send go kree
  if matchre("$roomobjs", "Selhin") then send go selhin
  if matchre("$roomobjs", "Halasa") then put go selhin
  if matchre("$roomobjs", "warship") then send join warship
  pause 0.3
  if matchre("$roomname", "Aboard the Mammoth") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Dirigible") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Warship") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Balloon") then goto ONMAMMOTH
  if (%OnFerry == 1) then goto ONFERRY
  if ($invisible == 1) then gosub STOP_INVIS
  pause 2
  if matchre("$roomobjs", "Gnomish warship") then send join warship
  if matchre("$roomobjs", "Riverhawk") then send go riverhawk
  if matchre("$roomobjs", "Imperial") then send go imperial glory
  if matchre("$roomobjs", "Star") then send go ferry
  if matchre("$roomobjs", "skiff") then send go skiff
  if matchre("$roomobjs", "Kiss") then send go ferry
  if matchre("$roomobjs", "ferry") then send go ferry
  if matchre("$roomobjs", "barge") then send go barge
  if matchre("$roomobjs", "galley") then send go galley
  if matchre("$roomobjs", "Jolas") then send go jolas
  if matchre("$roomobjs", "Skirr'lolasu") then send go skirr
  if matchre("$roomobjs", "Kree'la") then send go kree
  if matchre("$roomobjs", "Selhin") then send go selhin
  if matchre("$roomobjs", "Halasa") then put go selhin
  if matchre("$roomobjs", "warship") then send join warship
  matchwait 5
  if (%OnFerry == 1) then goto ONFERRY
  if matchre("$roomname", "Aboard the Mammoth") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Dirigible") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Warship") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Balloon") then goto ONMAMMOTH
  if matchre("$roomname", "Halasa Selhin") then goto ONFERRY
  if matchre("$roomname", "Her Opulence") then goto ONFERRY
  if matchre("$roomname", "Hodierna's Grace") then goto ONFERRY
  if matchre("$roomname", "Halasa Selhin") then goto ONFERRY
  if matchre("$roomname", "Kertigen's Honor") then goto ONFERRY
  if matchre("$roomname", "Skirr'lolasu") then goto ONFERRY
  if matchre("$roomname", "Theren's Star") then goto ONFERRY
  if matchre ("$roomname","Northern Pride") then goto ONFERRY
  if matchre ("$roomname","Theren's Star") then goto ONFERRY
  if matchre ("$roomname","Damaris' Kiss") then goto ONFERRY
  if matchre ("$roomname","Evening Star") then goto ONFERRY
  if matchre ("$roomname","Birch Skiff") then goto ONFERRY
  if matchre ("$roomname","Polished Skiff") then goto ONFERRY
  if matchre ("$roomname","Desert Wind") then goto ONFERRY
  if matchre ("$roomname","Suncatcher") then goto ONFERRY
  if matchre ("$roomname","Riverhawk") then goto ONFERRY
  if matchre ("$roomname","Imperial Glory") then goto ONFERRY
  if matchre ("$roomname","Galley Cercorim") then goto ONFERRY
  if matchre ("$roomname","Jolas") then goto ONFERRY
  if matchre ("$roomname","Halasa Selhin") then goto ONFERRY
  if ($hidden == 0) then put hide
  pause 10
  echo
  echo #####################
  echo # Waiting for a transport..
  echo #####################
  echo
  pause 0.3
  if ($zoneid == 90) then
     {
          echo ** RATHA PUBLIC TRANSPORTS COULD TAKE A WHILE TO ARRIVE...
          pause 20
     }
  goto FERRY
## RIDING ON A FERRY - WE SHOULD ONLY BE HERE WHEN WE ARE RIDING ON A FERRY - THIS IS FOR THE 'NPC TRANSPORTS'
ONFERRY:
  pause 0.0001
  pause 0.0001
  send look
  pause 0.3
  pause 0.3
  if !matchre("$roomname", "(Her Opulence|Hodierna's Grace|Kertigen's Honor|His Daring Exploit|The Kree'la, Main Deck|The Skirr'lolasu, Main Deck|Northern Pride, Main Deck|Theren's Star, Deck|The Evening Star|The Damaris' Kiss|A Birch Skiff|A Highly Polished Skiff|The Desert Wind|The Suncatcher|The Riverhawk|Imperial Glory|Hodierna's Grace|Her Opulence|The Galley Cercorim|The Jolas, Fore Deck|Aboard the Warship, Gondola|The Halasa Selhin, Main Deck|Aboard the Mammoth, Platform)") then goto FERRY
  if (%OffRide == 1) then goto OFFTHERIDE
  var OffRide 0
  var Oasis 0
  var OffTransport dock
  action var OffTransport platform when a barge platform
  action var OffTransport pier when the Riverhaven pier
  action var OffTransport beach when You also see the beach|mammoth and the beach
  action var OffTransport ladder when You also see a ladder|mammoth and a ladder
  action var OffTransport wharf when the Langenfirth wharf
  action var OffTransport dock when Her Opulence\"?\]|Her Opulence\"?\]|Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)\"?\]|Aboard the Warship, Gondola\"?\]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks
  action var TransportName Imperial Glory when Imperial Glory
  action var TransportName Alfren's Ferry when Alfren's Ferry
  action var TransportName Kertigen's Honor when Kertigen's Honor
  action var TransportName Hodierna's Grace when Hodierna's Grace
  action var TransportName Her Opulence when Her Opulence
  action var TransportName His Daring Exploit when His Daring Exploit
  action var TransportName Northern Pride when Northern Pride
  action var TransportName Theren's Star when Theren's Star
  action var TransportName The Damaris when The Damaris
  action var TransportName Evening Star when Evening Star
  action var TransportName Birch Skiff when Birch Skiff
  action var TransportName Polished Skiff when Polished Skiff
  action var TransportName Desert Wind when Desert Wind
  action var TransportName Suncatcher when Suncatcher
  action var TransportName Riverhawk when Riverhawk
  action var TransportName Imperial Glory when Imperial Glory
  action var TransportName Gallet Cercorim when Gallet Cercorim
  action var TransportName Jolas when Jolas
  action var TransportName Warship when Aboard the Warship
  action var TransportName Halasa Selhin when Halasa Selhin
  action var TransportName Night Sky when Night Sky
  action var TransportName Skirr'lolasu when Skirr'lolasu
  action var TransportName Kree'la when Kree'la
  action var TransportName Sanegazat when Sanegazat
  action var TransportName Degan when Degan
  action var TransportName Mammoth when Aboard the Mammoth
  action var OffRide 1 when dock and its crew ties the (ferry|barge) off\.|^You come to a very soft stop|^The skiff lightly taps|^The sand barge pulls into dock
  action var OffRide 1 when ^The barge pulls into dock|The crew ties it off and runs out the gangplank\.
  action var OffRide 1 when ^The captain barks the order to tie off the .+ to the docks\.
  action var OffRide 1 when ^The warship lands with a creaky lurch|^The captain barks the order to tie off .+ to the docks\.|returning to Fang Cove|returning to Ratha
  action var Oasis 1 when ^The sand barge pulls up to a desert oasis and stops\.
  matchre OASIS_CHECK ^The sand barge pulls up to a desert oasis and stops\.
  matchre OFFTHERIDE dock and its crew ties the (ferry|barge) off\.|^You come to a very soft stop|^The skiff lightly taps|^The sand barge pulls into dock
  matchre OFFTHERIDE ^The barge pulls into dock|The crew ties it off and runs out the gangplank\.
  matchre OFFTHERIDE ^The captain barks the order to tie off the .+ to the docks\.
  matchre OFFTHERIDE ^The warship lands with a creaky lurch|^The captain barks the order to tie off .+ to the docks\.|returning to Fang Cove|returning to Ratha
ONFERRY_1:
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 0.5
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  echo
  echo #####################
  echo # Riding on Public Transport!
  echo # %TransportName
  echo #####################
  echo
  if ($hidden == 0) then
     {
          send hide
          pause
     }
  send look
  pause 0.3
  if matchre("$roomname", "(Skirr'lolasu|Kree'la)") then
     {
          echo * Transport/Dock waiting times can be extra long on this ferry!
          pause 20
     }
  pause
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  if matchre("$roomobjs", "the beach") && matchre("%destination", "\bratha?") then goto OFFTHERIDE
  if matchre("$roomobjs", "a ladder") && !matchre("%destination", "\bratha?") then goto OFFTHERIDE
  if ("$guild" == "Necromancer") then
     {
          if (($spellROC == 0) || ($spellEOTB == 0)) then gosub NECRO_PREP
     }
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 3
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 3
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 3
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 3
  if (%OffRide == 1) then goto OFFTHERIDE
  if (%Oasis == 1) then goto OASIS_CHECK
  pause 3
  if (%Oasis == 1) then goto OASIS_CHECK
  if (%OffRide == 1) then goto OFFTHERIDE
  matchwait 3
  goto ONFERRY_1

## HALFWAY CHECK FOR THE MUSPARI/OASIS TRANSPORT
OASIS_CHECK:
  pause 0.1
  if matchre("%destination", "(?i)\b(haiz?e?n?|oasis?)\b") then
     {
          var OffTransport oasis
          goto OFFTHERIDE
     }
  goto ONFERRY

### GETTING OFF THE FERRY
OFFTHERIDE:
  pause 0.0001
  var OffRide 0
  var OffTransport dock
  action var OffTransport platform when a barge platform
  action var OffTransport pier when the Riverhaven pier
  action var OffTransport beach when You also see the beach|mammoth and the beach
  action var OffTransport ladder when You also see a ladder|mammoth and a ladder
  action var OffTransport wharf when the Langenfirth wharf
  action var OffTransport dock when Her Opulence\"?\]|Hodierna's Grace\"?\]|Kertigen's Honor\"?\]|His Daring Exploit\"?\]|The Evening Star\"?\]|The Damaris' Kiss\"?\]|A Birch Skiff\"?\]|A Highly Polished Skiff\"?\]|Her Opulence\"?\]|Imperial Glory\"?\]|The Riverhawk\"?\]|The Galley (Sanegazat|Cercorim)\"?\]|Aboard the Warship, Gondola\"?\]|The Halasa Selhin, Main Deck\"?\]|Baso Docks\"?\]|Alfren's Ferry\"?\]|a dry dock|the salt yard dock|covered stone dock, the south bank docks
  if ($hidden == 1) then
     {
          send unhide
          pause 0.5
     }
  send look
  pause 0.5
  pause 0.2
  # if ("$guild" == "Necromancer") then
     # {
          # if (($spellROC == 0) || ($spellEOTB == 0)) then gosub NECRO_PREP
     # }
  pause 0.001
  if ($standing == 0) then gosub STAND
  if matchre("$roomname", "Rocky Path") then
     {
          pause 0.001
          send go beach
          pause 0.5
          pause 0.5
          put #mapper reset
          return
     }
  pause 0.001
  pause 0.001
  if matchre("$roomname", "Jolas") then
    {
        pause 0.001
        if matchre("$roomobjs", "Sumilo") then put go dock
        if matchre("$roomobjs", "Wharf") then put go end
        pause 0.5
        pause 0.5
        put #mapper reset
        return
    }
  if ($standing == 0) then gosub STAND
  put go %OffTransport
  wait
  pause 0.7
  put #mapper reset
  return

### LOGIC FOR GETTING ON THE MAMMOTHS / WARSHIPS
### MAINLY USED FOR ISLAND TRAVEL - MAMMOTHS/WARSHIPS ETC FROM ACENAMACRA/RATHA/FANG COVE
JOINLOGIC:
  delay 0.001
  var OffRide 0
  # DO NOT USE - ACTION GOTO BREAKS GOSUB
  # action instant goto ONMAMMOTH when Aboard the Dirigible, Gondola|Alongside a Wizened Ranger|Aboard the Balloon, Gondola|Aboard the Mammoth, Platform|The Bardess' Fete, Deck|Aboard the Warship, Gondola
  # action instant goto ONMAMMOTH when ^You join the Merelew driver|^A veritable spiderweb of ropes secures|^You join the Gnomish pilot
  # action instant goto ONMAMMOTH when ^Thick, barnacle-encrusted ropes secure the platform|Silken rigging suspends the sweeping teak|^An intricate network of silken rope
  put look
  pause 0.3
  pause 0.2
  matchre ONMAMMOTH Aboard the Dirigible, Gondola|Alongside a Wizened Ranger|Aboard the Balloon, Gondola|Aboard the Mammoth, Platform|The Bardess' Fete, Deck|Aboard the Warship, Gondola
  matchre ONMAMMOTH ^You join the Merelew driver|^A veritable spiderweb of ropes secures|^You join the Gnomish pilot
  matchre ONMAMMOTH ^Thick, barnacle-encrusted ropes secure the platform|Silken rigging suspends the sweeping teak|^An intricate network of silken rope
  if matchre("$roomobjs", "warship") then send join warship
  if matchre("$roomobjs", "airship") then put join airship
  if matchre("$roomobjs", "dirigible") then put join dirigible;join dirigible
  if matchre("$roomobjs", "balloon") then put join balloon;join balloon
  if matchre("$roomobjs", "Gnomish warship") then send join warship
  if matchre("$roomobjs", "Riverhawk") then send go riverhawk
  if matchre("$roomobjs", "Imperial Glory") then send go imperial glory
  if matchre("$roomobjs", "Star") then send go ferry
  if matchre("$roomobjs", "skiff") then send go skiff
  if matchre("$roomobjs", "Skirr'lolasu") then send go skirr
  if matchre("$roomobjs", "Kiss") then send go ferry
  if matchre("$roomobjs", "ferry") then send go ferry
  if matchre("$roomobjs", "barge") then send go barge
  if matchre("$roomobjs", "galley") then send go galley
  if matchre("$roomobjs", "Jolas") then send go jolas
  if matchre("$roomobjs", "Selhin") then send go selhin
  if matchre("$roomobjs", "Halasa") then put go selhin
  if matchre("$roomobjs", "warship") then send join warship
  if matchre("$roomobjs", "wizened ranger") then put join wizened ranger;join wizened ranger
  if (("$zoneid" == "58") && matchre("$roomobjs", "tall sea mammoth")) then put join tall mammoth
  if (("$zoneid" == "90") && matchre("$roomobjs", "massive sea mammoth")) then put join sea mammoth
  if ("$zoneid" == "150") then
        {
            if ("%detour" == "fang") then goto ARRIVED
            if ((%ToRatha == 1) && matchre("$roomobjs", "massive sea mammoth")) then put join sea mammoth
            if ((%ToRatha == 0) && matchre("$roomobjs", "tall sea mammoth")) then put join tall mammoth
            if (("%detour" == "hara") && matchre("$roomobjs", "warship")) then put join warship
        }
  if matchre("$roomname", "Aboard the Mammoth") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Dirigible") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Warship") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Balloon") then goto ONMAMMOTH
  if matchre("$roomobjs $roomname", "(Aboard the Dirigible, Gondola|^Alongside a Wizened Ranger|^An intricate network of silken rope|Aboard the Balloon, Gondola|^A veritable spiderweb of ropes secures|^Thick, barnacle-encrusted ropes secure the platform|Aboard the Mammoth, Platform]|The Bardess' Fete, Deck|^Silken rigging suspends the sweeping teak|Aboard the Warship, Gondola)") then goto ONMAMMOTH
  if matchre("$roomdesc", "(^Alongside a Wizened Ranger|^An intricate network of silken rope|^A veritable spiderweb of ropes secures|^Thick, barnacle-encrusted ropes secure the platform|^Silken rigging suspends the sweeping teak)") then goto ONMAMMOTH
  matchwait 3
  echo
  echo ###############
  echo # Waiting for a transport..
  echo ###############
  echo
  pause 4
  if matchre("$roomobjs", "warship") then send join warship
  if matchre("$roomobjs", "airship") then put join airship
  if matchre("$roomobjs", "dirigible") then put join dirigible;join dirigible
  if matchre("$roomobjs", "balloon") then put join balloon;join balloon
  if matchre("$roomobjs", "Gnomish warship") then send join warship
  if matchre("$roomobjs", "Riverhawk") then send go riverhawk
  if matchre("$roomobjs", "Imperial") then send go barge
  if matchre("$roomobjs", "Star") then send go ferry
  if matchre("$roomobjs", "skiff") then send go skiff
  if matchre("$roomobjs", "Skirr'lolasu") then send go skirr
  if matchre("$roomobjs", "Kiss") then send go ferry
  if matchre("$roomobjs", "ferry") then send go ferry
  if matchre("$roomobjs", "barge") then send go barge
  if matchre("$roomobjs", "galley") then send go galley
  if matchre("$roomobjs", "Jolas") then send go jolas
  if matchre("$roomobjs", "Selhin") then send go selhin
  if matchre("$roomobjs", "Halasa") then put go selhin
  if matchre("$roomobjs", "warship") then send join warship
  if matchre("$roomobjs", "wizened ranger") then put join wizened ranger;join wizened ranger
  if (("$zoneid" == "58") && matchre("$roomobjs", "tall sea mammoth")) then put join tall mammoth
  if (("$zoneid" == "90") && matchre("$roomobjs", "massive sea mammoth")) then put join sea mammoth
  if ("$zoneid" == "150") then
        {
            if ("%detour" == "fang") then goto ARRIVED
            if ((%ToRatha == 1) && matchre("$roomobjs", "massive sea mammoth")) then put join sea mammoth
            if ((%ToRatha == 0) && matchre("$roomobjs", "tall sea mammoth")) then put join tall mammoth
            if (("%detour" == "hara") && matchre("$roomobjs", "warship")) then put join warship
        }
  if matchre("$roomname", "Aboard the Mammoth") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Dirigible") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Warship") then goto ONMAMMOTH
  if matchre("$roomname", "Aboard the Balloon") then goto ONMAMMOTH
  matchwait 3
  goto JOINLOGIC

ONMAMMOTH:
  pause 0.1
ONMAMMOTH1:
  action remove Aboard the Dirigible, Gondola|Alongside a Wizened Ranger|Aboard the Balloon, Gondola|Aboard the Mammoth, Platform|The Bardess' Fete, Deck|Aboard the Warship, Gondola
  action remove ^You join the Merelew driver|^A veritable spiderweb of ropes secures|^You join the Gnomish pilot
  action remove ^Thick, barnacle-encrusted ropes secure the platform|Silken rigging suspends the sweeping teak|^An intricate network of silken rope
  action var TransportName Imperial Glory when Imperial Glory
  action var TransportName Kertigen's Honor when Kertigen's Honor
  action var TransportName Hodierna's Grace when Hodierna's Grace
  action var TransportName Her Opulence when Her Opulence
  action var TransportName His Daring Exploit when His Daring Exploit
  action var TransportName Northern Pride when Northern Pride
  action var TransportName Theren's Star when Theren's Star
  action var TransportName The Damaris when The Damaris
  action var TransportName Evening Star when Evening Star
  action var TransportName Birch Skiff when Birch Skiff
  action var TransportName Polished Skiff when Polished Skiff
  action var TransportName Desert Wind when Desert Wind
  action var TransportName Suncatcher when Suncatcher
  action var TransportName Riverhawk when Riverhawk
  action var TransportName Imperial Glory when Imperial Glory
  action var TransportName Gallet Cercorim when Gallet Cercorim
  action var TransportName Jolas when Jolas
  action var TransportName Warship when Aboard the Warship
  action var TransportName Halasa Selhin when Halasa Selhin
  action var TransportName Night Sky when Night Sky
  action var TransportName Skirr'lolasu when Skirr'lolasu
  action var TransportName Kree'la when Kree'la
  action var TransportName Sanegazat when Sanegazat
  action var TransportName Degan when Degan
  action var TransportName Mammoth when Aboard the Mammoth
  pause 0.001
  send look
  pause 0.7
  pause 0.5
  echo
  echo ##############
  echo # Riding on a Transport!
  echo # %TransportName
  echo * DESTINATION: %destination
  echo ##############
  echo
  matchre OFFJOINED ^The grasses of this wide clearing|^From its northwest-facing position|^A deep firepit has been hacked into the frozen earth
  matchre OFFJOINED ^The distance between the surrounding hills is narrower|^The ironwood platform has withstood|^A rickety platform in the top of this huge
  matchre OFFJOINED ^Beyond the harbor, spray is thrown|^Giant boulders are scattered|^Crudely assembled yet sturdy just the
  matchre OFFJOINED \[Fang Cove, Dock\]|\[Smuggler's Wharf\]|\[Outside Muspar'i\]|\[Northeast Wilds, Grimsage Way\]
  matchre OFFJOINED ^The once pristine tower of the Warrior Mages|returning to Fang Cove|returning to Ratha
  matchre OFFJOINED Shore Walk, Rocky Path|Fang Cove, Dock|Smuggler's Wharf|Outside Muspar'i|Northeast Wilds, Grimsage Way
  matchwait 22
  goto ONMAMMOTH1
OFFJOINED:
  put look
  wait
  if matchre("$roomname", "(Rocky Path|Shore Walk)") then put go beach
  if matchre("$roomdesc", "Giant boulders are scattered haphazardly") then put go beach
  pause
  pause 0.2
  put #mapper reset
  return
### END OF FERRY LOGIC
########################################################################################################
PASSPORT_CHECK:
  pause 0.2
  matchre YES_PASSPORT ^You tap
  matchre PASSPORT_CHECK2 ^What were you|^I could not
  send tap my passport
  matchwait 5
PASSPORT_CHECK2:
  pause 0.1
  send look in my portal
  pause 0.3
  matchre YES_PASSPORT ^You tap
  matchre NO_PASSPORT ^What were you|^I could not
  send tap my passport in my portal
  matchwait 5
NO_PASSPORT:
  var passport 0
  echo * NO MUSPARI PASSPORT
  return
YES_PASSPORT:
  var passport 1
  echo * MUSPARI PASSPORT FOUND!
  return

GET_PASSPORT:
    echo
    echo ===============
    echo ** NO PASSPORT FOUND
    echo ** GOING TO GET ONE
    echo ===============
    echo
    if ("$zoneid" == "40") then gosub AUTOMOVE theren
    pause 0.2
    gosub AUTOMOVE passport
    pause 0.5
    pause 0.2
    put ask lic for passport
    pause 0.5
    put ask lic for passport
    pause 0.5
    gosub STOWING
    gosub AUTOMOVE gate
    return

PASSPORT:
  gosub STOWING
  pause 0.3
  matchre RETURN ^You get|^You are already
  matchre PASSPORT2 ^What were you|^I could not
  send get my passport
  matchwait 5
PASSPORT2:
  pause 0.1
  gosub STOWING
  pause 0.2
  send look in my portal
  pause 0.5
  matchre RETURN ^You get|^You are already
  matchre NOPASSPORT ^What were you|^I could not
  send get my passport from my portal
  matchwait 5

NOPASSPORT:
  echo ### You don't have a Muspari Passport! Go back to Therenborough to get one.
  goto ARRIVED

### COIN LOGIC - GET MONEY FROM THE BANK TO TAKE FERRIES
### ONLY REACHES THIS SUB IF WE DON'T HAVE ENOUGH MONEY ON HAND
NOCOIN:
  put #parse NO COINS!
  echo
  echo ###################################
  echo # You don't have enough coins to travel - you vagrant!
  echo # Trying to get some coins from the nearest bank!!!
  echo ###################################
  echo
  pause 0.4
  put wealth
  pause
  if ($invisible == 1) then gosub STOP_INVIS
  if ("$zoneid" == "1") then
        {
            var currencyneeded kro
            if (%kronars < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub KRONARS
               }
            if (%kronars >= 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 120 copper
            wait
        }
  if ("$zoneid" == "60") then gosub AUTOMOVE leth
  if ("$zoneid" == "61") then
        {
            var currencyneeded kro
            gosub AUTOMOVE 57
            if (%kronars < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub KRONARS
               }
            if (%kronars >= 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 120 copper
            wait
        }
   if ("$zoneid" == "30") then
        {
            var currencyneeded lir
            if (%lirums < 140) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            if (%lirums >= 140) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 140 copper
            wait
        }
   if ("$zoneid" == "35") then
        {
            var currencyneeded lir
            if (%lirums < 140) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            if (%lirums >= 140) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 140 copper
            wait
        }
   if ("$zoneid" == "7") then
        {
            var currencyneeded lir
            gosub AUTOMOVE 349
            if (%lirums < 200) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            if (%lirums >= 200) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 200 copper
            wait
            pause 0.2
            gosub AUTOMOVE exchange
            pause 0.2
            put exchange 200 copper kronar for lirum
            wait
            pause 0.2
        }
    if ("$zoneid" == "40") then
        {
            var currencyneeded lirtoboar
            gosub AUTOMOVE 211
            if (%lirums < %BoarNeeded) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            gosub AUTOMOVE teller
            if (%lirums >= %BoarNeeded) then goto COIN.CONTINUE
            if ($invisible == 1) then gosub STOP_INVIS
            if matchre("%detour", "(mriss|merk|hara)") then
                {
                    var currencyneeded qi
                    put withdraw 10 gold
                }
            else put withdraw %BoarNeeded copper
            wait
        }
#### MERKRESH FERRY TO MRISS WILL TAKE MORE COIN THAN NEEDED FOR ONE TRIP - DUE TO NO BANK IN MRISS
    if ("$zoneid" == "107") then
        {
            var currencyneeded lir
            if (%lirums < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            if (%lirums >= 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 140 copper
            wait
        }
    if (("$zoneid" == "113") && ("$roomid" == "4")) then gosub AUTOMOVE 10
    if (("$zoneid" == "113") && ("$roomid" == "9")) then gosub AUTOMOVE 8
    if ("$zoneid" == "114") then
        {
            var currencyneeded dok
            if (%dokoras < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub DOKORAS
               }
            if (%dokoras > 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 120 copper
            wait
        }
    if (("$zoneid" == "113") && ("$roomid" == "6")) then gosub AUTOMOVE 7
    if ("$zoneid" == "123") then gosub AUTOMOVE hibar
    if (("$zoneid" == "116") && matchre("%detour", "(rossman|lang|theren|rakash|muspari|fornsted|el'bain|mriss|merk|hara)")) then
        {
            var currencyneeded doktotheren
            if (%dokoras < %TherenCoin) then
               {
                    gosub AUTOMOVE exchange
                    gosub DOKORAS
               }
            if (%dokoras > %TherenCoin) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
		  put withdraw %TherenCoin copper
            wait
        }
	if (("$zoneid" == "116") && !matchre("%detour", "(rossman|lang|theren|rakash|muspari|fornsted|el'bain|mriss|merk|hara)")) then
        {
            var currencyneeded dok
            if (%dokoras < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub DOKORAS
               }
            if (%dokoras > 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 120 copper
            wait
        }
     if (("$zoneid" == "113") && ("$roomid" == "1")) then gosub AUTOMOVE 5
     if ("$zoneid" == "112") then
        {
            var currencyneeded dok
            if (%dokoras < 120) then
               {
                    gosub AUTOMOVE exchange
                    gosub DOKORAS
               }
            if (%dokoras > 120) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 120 copper
            wait
        }
    if (("$zoneid" == "67") && ("%detour" == "aesry")) then
        {
            var currencyneeded lir
            if ($invisible == 1) then gosub STOP_INVIS
            if (%lirums < %TherenCoin) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            if (%lirums > 5000) then goto COIN.CONTINUE
            gosub AUTOMOVE teller
            if !matchre("$game", "(?i)DRF") then put withdraw 10 gold
            if matchre("$game", "(?i)DRF") then
               {
                    var currencyneeded lir
                    put withdraw 5 silver
                    wait
                    gosub AUTOMOVE exchange
                    put exchange all dok to lirum
               }
            pause
        }
	if (("$zoneid" == "67") && !matchre("(rossman|lang|theren|rakash|muspari|fornsted|el'bain|mriss|merk|hara|cross|river|haven|arthe|kaerna|stone|sorrow|throne|hvaral)", "%detour")) then
        {
            var currencyneeded lir
            if ($invisible == 1) then gosub STOP_INVIS
            if (%lirums < 300) then
               {
                    gosub AUTOMOVE exchange
                    gosub LIRUMS
               }
            gosub AUTOMOVE teller
            wait
            put dep all
            wait
            pause 0.5
            put withdraw 500 copper
            wait
            gosub AUTOMOVE exchange
            pause 0.3
            put exchang 50 copper dok to kro
            wait
            pause 0.5
            if matchre("(rossman|lang|theren|rakash|muspari|fornsted|el'bain|mriss|merk|hara|river|haven|arthe|kaerna|stone|sorrow|throne|hvaral)", "%detour") then put exchang 250 copper dok to lir
            pause 0.5
        }
    if ("$zoneid" == "99") then
        {
            var currencyneeded aesryback
            gosub AUTOMOVE teller
            if ($invisible == 1) then gosub STOP_INVIS
            put withdraw 10 gold
        }
    if ("$zoneid" == "108") then
        {
            echo #####################################################################
            echo ## ERROR! ABORTING SCRIPT!
            echo ## YOU ARE ON MRISS WITH NO COINS! FIND A FRIEND FOR HELP!
            echo ## OR GO KILL SOME STUFF AND SELL GEMS AND HIDES FOR FERRY MONEY!
            echo #####################################################################
            echo
            exit
        }
    gosub INFO_CHECK
    pause 0.3
    if (("%currencyneeded" == "kro") && (%kronars < 50)) then goto COINQUIT
    if (("%currencyneeded" == "lirtoboar") && (%lirums < %BoarNeeded)) then goto COINQUIT
    if (("%currencyneeded" == "lir") && (%lirums < 70)) then goto COINQUIT
    if (("%currencyneeded" == "dok") && (%dokoras < 60)) then goto COINQUIT
    if (("%currencyneeded" == "doktotheren") && (%dokoras < %TherenCoin)) then goto COINQUIT
    if (("%currencyneeded" == "aesry") && (%dokoras < 10000)) then goto COINQUIT
    if (("%currencyneeded" == "aesryback") && (%lirums < 10000)) then goto COINQUIT
    if (("%currencyneeded" == "qi") && (%lirums < 10000)) then goto COINQUIT
    put #echo >Log #ffff4d Withdrew ferry money to ride from $zonename
    echo * YOU HAD MONEY IN THE BANK, LET'S TRY THIS AGAIN!
    pause
    goto %label
COIN.CONTINUE:
    put #echo >Log #ffff4d Withdrew ferry money to ride from $zonename
    echo * YOU EXCHANGED SOME MONIES, LET'S TRY THIS AGAIN!
    pause
    goto %label
COINQUIT:
    echo * YOU DIDN'T HAVE ENOUGH MONEY IN THE BANK TO RIDE PUBLIC TRANSPORT.
    echo * EITHER GET MORE ATHLETICS, OR MORE MONEY, FKING NOOB!
    put #echo >Log #ff0000 Travel Script Aborted! No money in bank to ride ferry in $zonename!
    put #parse OUT OF MONEY!
    exit
LIRUMS:
     var Target.Currency LIRUMS
     if ("%kronars" != "0") then gosub EXCHANGE KRONARS
     if ("%dokoras" != "0") then gosub EXCHANGE DOKORAS
     goto EXCHANGE.FINISH
KRONARS:
     var Target.Currency KRONARS
     if ("%lirums" != "0") then gosub EXCHANGE LIRUMS
     if ("%dokoras" != "0") then gosub EXCHANGE DOKORAS
     goto EXCHANGE.FINISH
DOKORAS:
     var Target.Currency DOKORAS
     if ("%kronars" != "0") then gosub EXCHANGE KRONARS
     if ("%lirums" != "0") then gosub EXCHANGE LIRUMS
     goto EXCHANGE.FINISH
EXCHANGE:
     var Coin $0
EXCHANGE.CONTINUE:
     pause 0.01
     matchre EXCHANGE.CONTINUE ^\.\.\.wait\s+\d+\s+sec(?:onds?|s)?\.?|^Sorry,
     matchre EXCHANGE.FINISH ^You hand your money to the money-changer\.\s*After collecting a.* fee, .* hands you .*\.
     matchre EXCHANGE.FINISH Enjoy the holiday, friend\!
     matchre EXCHANGE.FINISH ^The money-changer says crossly, \"A transaction that small isn't worth my time\.\s*The minimum is one bronze or ten coppers\.\"
     matchre EXCHANGE.FINISH ^You count out all of your .* and drop them in the proper jar\.\s*After figuring a .* fee in the ledger beside the jar, you reach into the one filled with .* and withdraw .*\.
     matchre EXCHANGE.FINISH ^One of the guards mutters, \"None of that, $charactername\.\s*You'd be lucky to get anything at all with an exchange that small\.\"
     matchre EXCHANGE.FINISH ^But you don't have any .*\.
     matchre EXCH.INVIS ^How can you exchange money when you can't be seen\?
     matchre EXCHANGE.SMALLER transactions larger than a thousand
     matchre EXCHANGE.FINISH ^There is no money-changer here\.
     put EXCHANGE ALL %Coin FOR %Target.Currency
     matchwait
EXCHANGE.SMALLER:
     pause 0.1
     pause 0.1
     matchre EXCHANGE.SMALLER ^\.\.\.wait\s+\d+\s+sec(?:onds?|s)?\.?|^Sorry,
     matchre EXCHANGE.SMALLER ^You hand your .* to the money-changer\.\s*After collecting a.* fee, .* hands you .*\.
     matchre RETURN ^The money-changer says crossly, \"A transaction that small isn't worth my time\.\s*The minimum is one bronze or ten coppers\.\"
     matchre RETURN ^One of the guards mutters, \"None of that, $charactername\.\s*You'd be lucky to get anything at all with an exchange that small\.\"
     matchre EXCH.INVIS ^How can you exchange money when you can't be seen\?
     matchre EXCHANGE.CONTINUE Enjoy the holiday, friend\!
     matchre EXCHANGE.CONTINUE ^You count out all of your .* and drop them in the proper jar\.\s*After figuring a .* fee in the ledger beside the jar, you reach into the one filled with .* and withdraw .*\.
     matchre EXCHANGE.CONTINUE ^But you don't have any .*\.
     matchre EXCHANGE.CONTINUE ^You don't have that many
     matchre EXCHANGE.FINISH ^There is no money-changer here\.
     put EXCHANGE 1000 plat %Coin FOR %Target.Currency
     matchwait
EXCHANGE.FINISH:
     pause 0.001
     put wealth
     pause 0.5
     RETURN
EXCH.INVIS:
     delay 0.001
     gosub STOP_INVIS
     goto EXCHANGE.CONTINUE

TO_SEACAVE:
TO_SEACAVES:
     if ($standing = 0) then gosub STAND
     if ("$zoneid" = "150") then
          {
               echo * ALREADY IN FC!
               return
          }
     if matchre("$zoneid","\b(14c|30a|31|32|33)\b") then gosub AUTOMOVE river
     if matchre("$zoneid","\b(14c|30a|31|32|33)\b") then gosub AUTOMOVE river
     if matchre("$zoneid","\b(90a|92|95)\b") then gosub AUTOMOVE ratha
     if matchre("$zoneid","\b(90a|92|95)\b") then gosub AUTOMOVE ratha
     if matchre("$zoneid","\b(98a|98)\b") then gosub AUTOMOVE aesry
     if matchre("$zoneid","\b(98a|98)\b") then gosub AUTOMOVE aesry
     if ("$zoneid" = "69") then gosub AUTOMOVE north
     if ("$zoneid" = "67") then gosub AUTOMOVE east
     if ("$zoneid" = "127") then gosub AUTOMOVE south
	if ("$zoneid" == "126") then
		{
			gosub AUTOMOVE 15
			gosub AUTOMOVE 49
		}
     if ("$zoneid" = "123") then gosub AUTOMOVE hib
     if ("$zoneid" = "112") then gosub AUTOMOVE leth
     if ("$zoneid" = "4") then gosub AUTOMOVE cross
     if ("$zoneid" = "7") then gosub AUTOMOVE cross
     if ("$zoneid" = "67") then gosub AUTOMOVE east
     if ("$zoneid" = "42") then gosub AUTOMOVE gate
     delay 0.001
     delay 0.1
     if ("$zoneid" = "42") then gosub AUTOMOVE gate
     if ("$zoneid" = "67") then gosub AUTOMOVE east
     delay 0.001
     gosub AUTOMOVE portal
     delay 0.001
     if ($invisible = 1) then gosub STOP_INVIS
     if ($invisible = 1) then gosub STOP_INVIS
     delay 0.001
     delay 0.001
     send go meeting portal
     wait
     delay 0.1
     if ($invisible = 1) then gosub STOP_INVIS
     delay 0.1
     if ("$zoneid" != "150") then goto TO_SEACAVES
     return

## STARTING INFO CHECK - SAVES GUILD, CIRCLE AND COINS ON HAND
INFO_CHECK:
     action put #var guild $1 when Guild\:\s+(.*)$
     action put #var circle $1 when Circle\: (\d+)
     action var kronars 0 when No Kronars\.
     action var kronars $1;eval kronars replacere("%kronars", ",", "") when \(([0-9,]*) copper Kronars\)\.
     action var lirums 0 when No Lirums\.
     action var lirums $1;eval lirums replacere("%lirums", ",", "") when \(([0-9,]*) copper Lirums\)\.
     action var dokoras 0 when No Dokoras\.
     action var dokoras $1;eval dokoras replacere("%dokoras", ",", "") when \(([0-9,]*) copper Dokoras\)\.
     delay 0.0001
     send info;encumbrance
     waitforre ^\s*Encumbrance\s*\:
     pause 0.001
     delay 0.001
     delay 0.001
     action remove Guild\:\s+(.*)$
     action remove Circle\: (\d+)
     return

## STARTING BAG CHECK - THIS AUTO SETS MAIN.BAG / BACKUP.BAG / THIRD.BAG VARIABLES
## FOR STOWING ROUTINE ONLY - BACKUP CONTAINERS IN CASE DEFAULT "STOW" FAILS - THIS WILL CATCH ANY COMMON LARGE CONTAINERS
## THIS SHOULD ONLY FIRE IF THE MOVE.STOW ROUTINE TRIGGERS AND DEFAULT STOW DOES NOT FULLY CLEAR HANDS ~
## THIS WAS MADE AS HAPPY MEDIUM - IS MUCH BETTER THAN USING HARDCODED VARIABLES
## SETTING CONTAINERS AUTOMATICALLY MAKES IT EASY WITHOUT HAVING TO WORRY ABOUT USER VARIABLES / MULTI-CHARACTERS ETC..
## THIS SHOULD CATCH THE ~MAIN~ BAGS ALMOST EVERY CHARACTER HAS AT LEAST ONE OR TWO OF
BAG_CHECK:
     var MAIN.BAG NULL
     var BACKUP.BAG NULL
     var THIRD.BAG NULL
     var FOURTH.BAG NULL
     var Backpack 0
     var Haversack 0
     var Pack 0
     var Carryall 0
     var Rucksack 0
     var DuffelBag 0
     var Vortex 0
     var Eddy 0
     var Shadows 0
     var HipPouch 0
     var ToolBelt 0
     var Lootsack 0
     var Satchel 0
     action var ToolBelt 1 when archeologist's toolbelt
     action var Hip.Pouch 1 when light spidersilk hip pouch
     action var Backpack 1 when backpack
     action var Haversack 1 when haversack
     action var Pack 1 when \bpack
     action var Carryall 1 when carryall
     action var Rucksack 1 when rucksack
     action var Duffel.Bag 1 when duffel bag
     action var Vortex 1 when (hollow vortex of water|corrupted vortex of swirling)
     action var Eddy 1 when (swirling eddy of incandescent|effervescent eddy of honey-hued light)
     action var Shadows 1 when encompassing shadows
     action var Lootsack 1 when lootsack
     action var Satchel 1 when satchel
     echo * Scanning for Containers..
     matchre BAG_PARSE INVENTORY
     put inv container
     matchwait 4
BAG_PARSE:
     var Bags Backpack|Haversack|Pack|Carryall|Rucksack|Duffel.Bag|Vortex|Eddy|Shadows|Toolbelt|Hip.Pouch|Lootsack|Satchel
     eval TotalBags count("%Bags", "|")
     var BagLoop 0
     delay 0.00001
BAG_LOOP:
     delay 0.000001
     var BAG %Bags(%BagLoop)
     if (%BagLoop > %TotalBags) then
          {
               echo
               echo * Auto-set container variables ~
               echo * Main: %MAIN.BAG
               if !matchre("%BACKUP.BAG", "NULL") then echo * Backup: %BACKUP.BAG
               if !matchre("%THIRD.BAG", "NULL") then echo * Third: %THIRD.BAG
               if !matchre("%FOURTH.BAG", "NULL") then echo * Fourth: %FOURTH.BAG
               echo
               goto BAG_RETURN
          }
     if ("%%BAG" == 1) then
          {
               if matchre("%MAIN.BAG", "NULL") then
                    {
                         var MAIN.BAG %BAG
                         goto BAG_NEXT
                    }
               if matchre("%BACKUP.BAG", "NULL") then
                    {
                         var BACKUP.BAG %BAG
                         goto BAG_NEXT
                    }
               if matchre("%THIRD.BAG", "NULL") then
                    {
                         var THIRD.BAG %BAG
                         goto BAG_NEXT
                    }
               if matchre("%FOURTH.BAG", "NULL") then
                    {
                         var FOURTH.BAG %BAG
                         goto BAG_NEXT
                    }
          }
BAG_NEXT:
     math BagLoop add 1
     goto BAG_LOOP
BAG_RETURN:
     action remove archeologist's toolbelt
     action remove  light spidersilk hip pouch
     action remove  backpack
     action remove  haversack
     action remove  \bpack
     action remove  carryall
     action remove  rucksack
     action remove  duffel bag
     action remove  (hollow vortex of water|corrupted vortex of swirling)
     action remove  (swirling eddy of incandescent|effervescent eddy of honey-hued light)
     action remove  encompassing shadows
     action remove  lootsack
     action remove  satchel
     return
PREMIUM_CHECK:
     echo *** Checking Premium..
     matchre PREMIUM_NO You are not currently a Premium
     matchre PREMIUM_YES Your premium service has been continuous
     matchre PREMIUM_NO ^You need to concentrate
     put ltb info
     matchwait 5
     goto PREMIUM_NO
PREMIUM_NO:
     var premium 0
     return
PREMIUM_YES:
     var premium 1
     echo *** Premium Enabled!
     echo
     if !matchre("$game", "DRX") then return
PREMIUM_TIME:
     var premtime 0
     matchre PREMIUM_SET You have a cumulative Premium time of (\d+) months\.
     matchre PREMIUM_SET You have a cumulative Platinum time of (\d+) months\.
     put prem 10
     matchwait 5
     return
PREMIUM_SET:
     var premtime $1
     delay 0.0001
	echo * Premium Time: %premtime months
     if (%premtime >= 6) then
          {
               var portal 1
               if matchre("$game", "DRX") then echo *** Premium Time > 6 -  Using Plat Portals!
          }
     return

###########################################################################################################
## Plat Portals
#########################################################
EKKO:
     echo
     echo ========================
     echo * USING PLAT PORTALS TO TRAVEL!
     echo * Starting ZoneID:$zoneid RoomID:$roomid
     echo * Final Destination: %destination
     echo ========================
     echo
     pause 0.02
return
PORTAL_TIME:
     action var portal 0;var ported 0 when ^You step towards the shimmering portal, but the wall of magic around it flares\.
## CROSS PORTAL ENTRANCE Zone 1 Room 484
CROSS_PORTAL:
     if ("$zoneid" == "1") then
          {
               if matchre("%destination", "(?i)cross?i?n?g?s?") then return
               if matchre("%destination", "(?i)\b(knif?e?c?l?a?n?|tige?r?c?l?a?n?|dirg?e?|arth?e?d?a?l?e?|kaer?n?a?|ilay?a?t?a?i?p?|illa?y?a?t?a?i?p?a?|taipa|leth?d?e?r?i?e?l?|acen?a?m?a?c?r?a?|vipe?r?s?|guar?d?i?a?n?s?|leuc?r?o?s?|malod?o?r?o?u?s?|bucc?a?|dokt?|sorr?o?w?s?|misens?e?o?r?|beis?s?w?u?r?m?s?|ston?e?c?l?a?n?|bone?w?o?l?f?|germ?i?s?h?d?i?n?|alfr?e?n?s?|cara?v?a?n?s?a?r?y?)\b") then return
               pause 0.01
               if ($roomid != 484) then gosub AUTOMOVE 484
               if ($roomid != 484) then goto CROSS_PORTAL
               gosub EKKO
               pause 0.1
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)aesr?y?") then goto ARRIVED
          }
## AESRY PORTAL ENTRANCE Zone 99 Room 115
AESRY_PORTAL:
     if ("$zoneid" == "99") then
          {
               if matchre("%destination", "(?i)aesr?y?") then return
               pause 0.3
               if ($roomid != 115) then gosub AUTOMOVE 115
               if ($roomid != 115) then goto AESRY_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.2
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)shard?") then goto ARRIVED
               if matchre("%destination", "(?i)\b(grani?t?e?|garg?o?y?l?e?|spir?e?|horse?c?l?a?n?|fayr?i?n?s?|steel?c?l?a?w?|cori?k?s?|ada?n?f?|ylo?n?o?|wyve?r?n?|rave?n?s?|fan?g?|cov?e?)\b") then
                    {
                         gosub clear
                         goto ILITHI
                    }
          }
## SHARD PORTAL ENTRANCE Zone 67 Room 455
SHARD_PORTAL:
     if ("$zoneid" == "67") then
          {
               if matchre("%destination", "(?i)\b(grani?t?e?|garg?o?y?l?e?|spir?e?|horse?c?l?a?n?|fayr?i?n?s?|steel?c?l?a?w?|cori?k?s?|ada?n?f?|ylo?n?o?|wyve?r?n?|rave?n?s?|fan?g?|cov?e?|shard?)\b") then return
               if ($roomid != 455) then gosub AUTOMOVE 455
               if ($roomid != 455) then goto SHARD_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)\b(mriss?|merk?r?e?s?h?)") then goto ARRIVED
          }
## MERKRESH PORTAL ENTRANCE Zone 107 Room 273
MERKRESH_PORTAL:
     if ("$zoneid" == "107") then
          {
               if matchre("%destination", "(?i)(mriss?|merk?r?e?s?h?)") then return
               pause 0.3
               if ($roomid != 273) then gosub AUTOMOVE 273
               if ($roomid != 273) then goto MERKRESH_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)\b(rive?r?h?a?v?e?n?|have?n?|rossm?a?n?)") then goto ARRIVED
          }
## RIVERHAVEN PORTAL ENTRANCE Zone 30 Room 331
RIVERHAVEN_PORTAL:
     if ("$zoneid" == "30") then
          {
               if matchre("%destination", "(riverh?a?v?e?n?|haven|rossman)") then return
               pause 0.3
               if ($roomid != 331) then gosub AUTOMOVE 331
               if ($roomid != 331) then goto RIVERHAVEN_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)\b(ratha?)") then goto ARRIVED
          }
## RATHA PORTAL ENTRANCE Zone 90 Room 468
RATHA_PORTAL:
     if ("$zoneid" == "90") then
          {
               if matchre("%destination", "(?i)(ratha?)") then return
               pause 0.3
               if ($roomid != 468) then gosub AUTOMOVE 468
               if ($roomid != 468) then goto RATHA_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)(el'?b?a?i?n?s?|elbai?n?s?)") then goto ARRIVED
               if matchre("%destination", "(?i)\b(ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|el'?b?a?i?n?s?|elb?a?i?n?s?|raka?s?h?|thro?n?e?|forn?s?t?e?d?|hvar?a?l?)\b") then
                    {
                         gosub clear
                         goto THERENGIA
                    }
          }
## ELBAINS PORTAL ENTRANCE Zone 40 Room 254
ELBAINS_PORTAL:
     if ("$zoneid" == "40") then
          {
               if matchre("%destination", "(?i)\b(ther?e?n?b?o?r?o?u?g?h?|lang?e?n?f?i?r?t?h?|el'?b?a?i?n?s?|elb?a?i?n?s?|raka?s?h?|thro?n?e?|forn?s?t?e?d?|hvar?a?l?|el'?b?a?i?n?s?|elbai?n?s?|ross?m?a?n?s?)\b") then return
               if ($roomid != 254) then gosub AUTOMOVE 254
               if ($roomid != 254) then goto ELBAINS_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)\b(mus?p?a?r?i?)") then goto ARRIVED
          }
## MUSPARI PORTAL ENTRANCE Zone 47 Room 97
MUSPARI_PORTAL:
     if ("$zoneid" == "47") then
          {
               if matchre("%destination", "(?i)(mus?p?a?r?i?)") then return
               if ($roomid != 97) then gosub AUTOMOVE 97
               if ($roomid != 97) then goto MUSPARI_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.4
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)(hiba?r?n?h?v?i?d?a?r?)") then goto ARRIVED
               if matchre("%destination", "(?i)\b(aing?h?a?z?a?l?|rave?n?s?|hib?a?r?n?h?v?i?d?a?r?|out?e?r?|inne?r?|boar?c?l?a?n?)\b") then
                    {
                         gosub clear
                         goto FORF
                    }
          }
## HIBAR PORTAL ENTRANCE Zone 116 Room 188
HIB_PORTAL:
     if ("$zoneid" == "127") then gosub AUTOMOVE boar
     if ("$zoneid" == "126") then
	{
		gosub AUTOMOVE 15
		gosub AUTOMOVE boar
	}
     gosub MOVE east
     pause 0.5
     pause 0.2
     if ("$zoneid" == "116") then
          {
               if matchre("%destination", "(?i)\b(aing?h?a?z?a?l?|rave?n?s?|hib?a?r?n?h?v?i?d?a?r?|out?e?r?|inne?r?|boar?c?l?a?n?|hiba?r?n?h?v?i?d?a?r?)\b") then return
               if ($roomid != 188) then gosub AUTOMOVE 188
               if ($roomid != 188) then goto HIB_PORTAL
               gosub EKKO
               pause 0.2
               var ported 1
               put go portal
               wait
               pause 0.4
               pause 0.1
               if (%ported == 0) then return
               put #mapper reset
               pause 0.1
               if ($roomid == 0) then gosub RANDOMMOVE
               if ($roomid == 0) then gosub RANDOMMOVE
               if matchre("%destination", "(?i)cross?i?n?g?s?") then goto ARRIVED
               if matchre("%destination", "(?i)\b(knif?e?c?l?a?n?|tige?r?c?l?a?n?|dirg?e?|arth?e?d?a?l?e?|kaer?n?a?|ilay?a?t?a?i?p?|illa?y?a?t?a?i?p?a?|taipa|leth?d?e?r?i?e?l?|acen?a?m?a?c?r?a?|vipe?r?s?|guar?d?i?a?n?s?|leuc?r?o?s?|malod?o?r?o?u?s?|bucc?a?|dokt?|sorr?o?w?s?|misens?e?o?r?|beis?s?w?u?r?m?s?|ston?e?c?l?a?n?|bone?w?o?l?f?|germ?i?s?h?d?i?n?|alfr?e?n?s?|cara?v?a?n?s?a?r?y?)\b") then
                    {
                         gosub clear
                         goto CROSSING
                    }
          }
     goto CROSS_PORTAL
###############################################################
#### END OF PLAT PORTAL LOGIC
###############################################################
NECRO_PREP:
     if ("$guild" != "Necromancer") then return
     var donotcastlist The Crossing, Western Gate|Northeast Wilds, Outside Northeast Gate
     pause 0.01
     if ($spellEOTB == 0) then gosub EOTB
     #if ($SpellTimer.EyesoftheBlind.active == 0) then gosub EOTB
     if ($SpellTimer.RiteofContrition.active == 0) then gosub ROC
     return
JUSTICE_CHECK:
     pause 0.001
     matchre NECRO_KNOWN sorcerer|monster|necromancer
     matchre NECRO_UNKNOWN You|You're
     send justice
     matchwait 8
     goto NECRO_KNOWN
NECRO_KNOWN:
     var Necro.Known 1
     echo * KNOWN AS A NECRO!
     return
NECRO_UNKNOWN:
     var Necro.Known 0
     echo * NOT KNOWN AS A NECRO
     return
ROC:
     var ROCLoop 0
     var NecroPrep ROC
ROC_1:
     math ROCLoop add 1
     # if matchre("%spelltimer", "Liturgy") && ($Utility.Ranks >= 800) then var NecroPrep ROG
     if (%ROCLoop > 1) then var NecroPrep ROC
     if ($Utility.Ranks < 60) then return
     if (($spellROC == 1) && ("%NecroPrep" == "ROC")) then goto NECRO.DONE
     # if (($spellROG == 1) && ("%NecroPrep" == "ROG")) then goto NECRO.DONE
     echo **** Prepping %NecroPrep ****
     pause 0.1
     if ("$preparedspell" != "None") then send release spell
     pause 0.3
     if ((matchre("$roomobjs", "exchange board")) || (matchre("$roomname", "([T|t]eller|[E|e]xchange|[B|b]ank)")) || (matchre("$roomname", "(%donotcastlist)"))) then
          {
               echo *** BAD ROOM
               return
          }
     # gosub NECRO.CHECKROOM
     if ($Utility.Ranks < 350) then var NecroMana 5
     if (($Utility.Ranks >= 350) && ($Utility.Ranks < 450)) then var NecroMana 7
     if (($Utility.Ranks >= 450) && ($Utility.Ranks < 600)) then var NecroMana 9
     if (($Utility.Ranks >= 600) && ($Utility.Ranks < 800)) then var NecroMana 10
     if (($Utility.Ranks >= 800) && ($Utility.Ranks < 900)) then var NecroMana 12
     if (($Utility.Ranks >= 900) && ($Utility.Ranks < 1000)) then var NecroMana 15
     if ($Utility.Ranks >= 1000) then var NecroMana 20
     pause 0.2
     put prep %NecroPrep %NecroMana
     pause 17
     if ((!("$roomplayers" == "")) && (matchre("$preparedspell", "(Rite of Contrition|Eyes of the Blind)"))) then gosub RANDOMMOVE
     put cast
     pause 0.6
     pause 0.3
     matchre ROC_1 ivory mask|bone structure beneath is subtly altered|gleaming with arcane power|mutative nervous system|whitened ridges|black mist|sheath of spell-disrupting miasma|sensitive eye-cysts
     matchre ROC_RETURN You are
     put look $charactername
     matchwait 2
ROC_RETURN:
     if (($spellROC == 0) && ($spellROG == 0) && (ROCLoop < 2)) then goto ROC_1
     var ROCLoop 0
     return
EOTB:
     var EOTBLoop 0
     var NecroPrep EOTB
EOTB_1:
     if ($invisible == 1) then goto NECRO.DONE
     if ($Utility.Ranks < 30) then return
     pause 0.1
     echo  **** Prepping EOTB ****
     if ("$preparedspell" != "None") then send release spell
     pause 0.3
     ## ** Waits for invis pulse or casts the spell if invisible is off..
     pause 0.1
     if (($SpellTimer.EyesoftheBlind.active == 1) && ($invisible == 0)) then
          {
               ## ** This return is slightly different, it will not wait for pulse inside the exchange.
               ## ** It will also not wait for a pulse if destination == exchange, account or any teller trips to the exchange when moving areas.
               ## ** It should wait for a pulse inside the teller if going anywhere else.
               if (((matchre("$roomobjs", "exchange rate board")) || (matchre("$roomname", "([T|t]eller|[E|e]xchange|[B|b]ank)")) || (matchre("$roomname", "(%donotcastlist)"))) && ((matchre("$roomname", "([T|t]eller|[E|e]xchange|[B|b]ank)")) && (matchre("%Destination", "(teller|exchange)")))) then return
               matchre EOTB_1 ^Your spell subtly|^Your corruptive mutation fades
               matchwait 30
               # put #echo >log Red *** Error with EOTB not pulsing invis. Attempting to recast.
          }
     if ($invisible == 1) then return
     ## ** If script made it to this section then EOTB must be recast.
     ## ** This will not cast while inside the bank or any other unapproved rooms.
     if ((matchre("$roomobjs", "exchange rate board")) || (matchre("$roomname", "([T|t]eller|[E|e]xchange|[B|b]ank)")) || (matchre("$roomname", "(%donotcastlist)"))) then return
     if ($stamina < 30) then return
     # gosub NECRO.CHECKROOM
     if ($Utility.Ranks < 120) then var NecroMana 5
     if ($Utility.Ranks >= 120) && ($Utility.Ranks < 240) then var NecroMana 7
     if ($Utility.Ranks >= 240) && ($Utility.Ranks < 400) then var NecroMana 10
     if ($Utility.Ranks >= 400) && ($Utility.Ranks < 500) then var NecroMana 12
     if ($Utility.Ranks >= 500) && ($Utility.Ranks < 700) then var NecroMana 15
     if ($Utility.Ranks >= 700) then var NecroMana 25
     pause 0.4
     put prep EOTB %NecroMana
     pause 16
     put cast
     pause 0.5
     # if (($invisible == 0) && (EOTBLoop < 1)) then goto EOTB_1
     var EOTBLoop 0
     return
NECRO.DONE:
     delay 0.0001
     return
NECRO.CHECKROOM:
     pause 0.01
     pause 0.01
     pause 0.01
     if !("$roomplayers" == "") then gosub RANDOMMOVE
     send search
     pause $roundtime
     pause 0.5
     if !("$roomplayers" == "") then gosub RANDOMMOVE
     echo **** FOUND EMPTY ROOM! ***
     return
###############################################################
## Stow
STOWING:
     delay 0.0001
     var LOCATION STOWING
     if ("$righthandnoun" == "rope") then
          {
               send coil my rope
               pause 0.2
          }
     # if matchre("$righthandnoun", "(crossbow|bow|short bow)") then gosub unload
     if matchre("$righthand", "(partisan|shield|buckler|lumpy bundle|halberd|staff|longbow|khuj)") then gosub PUT wear my $1
     if ("$righthand" != "Empty") then GOSUB STOW right
     if ("$lefthand" != "Empty") then GOSUB STOW left
     if ("$righthand" != "Empty") then put sheath
     return
STOW:
     var todo $0
STOW1:
     delay 0.0001
     var LOCATION STOW1
     matchre WAIT ^\.\.\.wait|^Sorry,
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre WEBBED ^You can't do that while entangled in a web
     matchre STUNNED ^You are still stunned
	matchre OPEN.THING ^But that's closed
     matchre STOW2 not designed to carry anything|any more room|no matter how you arrange|^That's too heavy|too thick|too long|too wide
	matchre STOW2 ^I can't find your container|^You can't
     matchre RETURN ^Wear what\?|^Stow what\?  Type 'STOW HELP' for details\.
     matchre RETURN ^You put
     matchre RETURN ^You open
     matchre RETURN needs to be
     matchre RETURN ^You stop as you realize
     matchre RETURN ^But that is already in your inventory\.
     matchre RETURN ^That can't be picked up
     matchre LOCATION.unload ^You should unload the
     matchre LOCATION.unload ^You need to unload the
	matchre LOCATION.play ^You are a bit too busy performing
     put stow %todo
     matchwait 7
     put #echo >Log Crimson $datetime *** MISSING MATCH IN STOW! ***
     put #echo >Log Crimson $datetime Stow == %todo
     put #log $datetime MISSING MATCH IN STOW (%scriptname.cmd)
STOW2:
     delay 0.0001
     var LOCATION STOW2
     if matchre("%todo", "(?i)right") then var todo $righthandnoun
     if matchre("%todo","(?i)left") then var todo $lefthandnoun
	matchre OPEN.THING ^But that's closed
     matchre RETURN ^Wear what\?|^Stow what\?
     matchre RETURN ^You put
     matchre RETURN ^But that is already in your inventory\.
     matchre STOW3 not designed to carry anything|any more room|no matter how you arrange|^That's too heavy|too thick|too long|too wide
	matchre STOW3 ^I can't find your container|^You can't
     matchre LOCATION.unload ^You should unload the
     matchre LOCATION.unload ^You need to unload the
	matchre LOCATION.play ^You are a bit too busy performing
     put put %todo in my %MAIN.BAG
     matchwait 7
     put #echo >Log Crimson $datetime *** MISSING MATCH IN STOW2! ***
     put #echo >Log Crimson $datetime Stow == %todo
     put #log $datetime MISSING MATCH IN STOW2 (%scriptname.cmd)
STOW3:
     delay 0.0001
     var LOCATION STOW3
     matchre OPEN.THING ^But that's closed
     matchre RETURN ^Wear what\?|^Stow what\?
     matchre RETURN ^You put
     matchre RETURN ^But that is already in your inventory\.
     matchre STOW4 not designed to carry anything|any more room|no matter how you arrange|^That's too heavy|too thick|too long|too wide
	matchre STOW4 ^But that's closed|I can't find your container|^You can't
     matchre LOCATION.unload ^You should unload the
     matchre LOCATION.unload ^You need to unload the
	matchre LOCATION.play ^You are a bit too busy performing
     put put %todo in my %BACKUP.BAG
     matchwait 7
     put #echo >Log Crimson $datetime *** MISSING MATCH IN STOW3! ***
     put #echo >Log Crimson $datetime Stow == %todo
     put #log $datetime MISSING MATCH IN STOW3 (%scriptname.cmd)
STOW4:
     delay 0.0001
     var LOCATION STOW4
     matchre OPEN.THING ^But that's closed
     matchre RETURN ^Wear what\?|^Stow what\?
     matchre RETURN ^You put your
     matchre RETURN ^But that is already in your inventory\.
     matchre REM.WEAR any more room|no matter how you arrange|^That's too heavy|too thick|too long|too wide
     matchre LOCATION.unload ^You should unload the
     matchre LOCATION.unload ^You need to unload the
     put put %todo in my %THIRD.BAG
     matchwait 7
     put #echo >Log Crimson $datetime *** MISSING MATCH IN STOW4! (%scriptname.cmd) ***
     put #echo >Log Crimson $datetime Stow == %todo
     put #log $datetime MISSING MATCH IN STOW4 (%scriptname.cmd)
OPEN.THING:
     gosub PUT open my %MAIN.BAG
     gosub PUT open my %BACKUP.BAG
     gosub PUT open my %THIRD.BAG
     pause 0.1
     goto STOWING
REM.WEAR:
     echo *** ERROR IN STOWING - MAKE SURE YOU HAVE ROOM IN CONTAINERS
     echo *** ABORTING SCRIPT!!!
     exit
UNLOAD:
     delay 0.0001
     var LOCATION UNLOAD_1
     if ($standing = 0) then gosub STAND
UNLOAD_1:
     matchre WAIT ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre LOCATION.play ^You are a bit too busy performing
     matchre RETURN ^But your .* isn't loaded\!
     matchre RETURN ^You can't unload
     matchre RETURN ^Your .* falls
     matchre RETURN ^You must be holding the weapon to do that\.
     matchre RETURN ^Sheathe what\?|^Please rephrase|^Sheathing|^What were
     matchre RETURN (You'?r?e?|As|With|Using|A|you) (?:accept|adeptly|add|adjust|allow|already|are|aren't|ask|cut|attach|attempt|.+ to|.+ fan|bash|begin|bend|blow|breathe|briefly|bring|brisk|brush|bundle|cannot|can't|carefully|cautiously|chop|circle|clasp|close|collect|collector's|concentrate|corruption|count|combine|come|dance|decide|deduce|dodge|don't|drum|draw|easily|effortlessly|eyes|gracefully|deftly|desire|detach|drop|drape|exhale|fade|fail|fake|feel(?! fully rested| fully attuned| less | more | yourself| something)|feint|fill|find|filter|fire|focus|form|fumble|gaze|gesture|giggle|gingerly|get|glance|grab|hand|hang|have|icesteel|inhale|insert|kiss|kneel|knock|leap|lean|let|lose|lift|loosen|lob|load|measure|move|must|mutter|mind|not|now|need|offer|open|parry|place|pick|push|poach|pout|pour|put|pull|prepare|press|quietly|quickly|raise|read|reach|ready|realize|recall|remain|release|remove|retreat|reverently|rock|roll|rub|scan|search|secure|sense|set|sheathe|shield|should|shouldn't|shove|silently|sit|skin|slap|slide|sling|slip|slow|slowly|snipe|spin|spread|sprinkle|start|stick|stop|strap|struggle|swap|swiftly|swing|switch|tap|take|the|though|touch|tie|tilt|toss|trace|try|tug|turn|twist|unload|untie|vigorously|wave|wear|wearing|weave|whisper|whistle|will|wink|wring|work|yank|yell|you|zills) .*(?:\.|\!|\?)?
     if (!matchre("$lefthand", "Empty") && matchre("$lefthand", "(bow|crossbow|arbalest|sling)")) then send unload my $lefthandnoun
     if !matchre("$righthand", "Empty") then send unload my $righthandnoun
     matchwait 20
     put #echo >Log #dc143c  *** MISSING MATCH IN UNLOAD! (%scriptname.cmd) ***
     put #log $datetime MISSING MATCH IN UNLOAD (%scriptname.cmd)
     return
LOCATION.unload:
	gosub UNLOAD
	pause 0.2
	if ("$lefthand" != "Empty") then GOSUB STOW left
	goto %LOCATION
LOCATION.play:
	send stop play
	pause 0.2
	goto %LOCATION
#############################################################################################
#############################################################################################
### ESCAPING MODULES (For Escaping from Areas where Automapper doesn't work/path properly)
#############################################################################################
#############################################################################################
ALDAUTH_ESCAPE:
     pause 0.0001
     gosub AUTOMOVE 682
     pause 0.01
     send go door
     pause 0.8
     pause 0.6
     return
EHHRSK_ESCAPE:
     if (($roomid >= 734) && ($roomid <= 755)) then goto KRAHEI_ESCAPE_1
     if (($roomid >= 756) && ($roomid <= 770)) then goto KRAHEI_ESCAPE_2
     if (($roomid >= 771) && ($roomid <= 782)) then goto KRAHEI_ESCAPE_3
KRAHEI_ESCAPE_1:
     gosub AUTOMOVE 747
     put go valve
     wait
     pause 0.1
     return
KRAHEI_ESCAPE_2:
     gosub AUTOMOVE 760
     put go valve
     wait
     pause 0.1
     return
KRAHEI_ESCAPE_3:
     gosub AUTOMOVE 771
     put go valve
     wait
     pause 0.1
     return

SHARD_FAVOR_ESCAPE:
     echo
     echo *** ESCAPING SHARD FAVOR AREA
     echo
     if ($standing == 0) then gosub STAND
     if matchre("$roomname", "Wyvern Mountain, Raised Dais") then gosub MOVE down
     pause 0.1
     if matchre("$roomname", "Wyvern Mountain, Dragon Shrine") then gosub MOVE up
     if matchre("$roomobjs", "low opening") then goto SHARD_FAVORE_ESCAPE_2
     if matchre("$roomobjs", "black arch") then
          {
               put go black arch
               pause 0.3
          }
     pause 0.1
     goto SHARD_FAVOR_ESCAPE
SHARD_FAVORE_ESCAPE_2:
     pause 0.001
     if ($prone == 0) then send lie
     pause 0.2
     pause 0.1
     if ($prone == 0) then send lie
     pause 0.1
     send go opening
     waitforre ^Tangled brush|\[Wyvern Trail, Clearing\]
     pause 0.2
     if ($standing == 0) then gosub STAND
     return

MAELSHYVE_FORTRESS_ESCAPE:
     echo ===========================
     echo ** ESCAPING FROM MAELSHYVE'S FORTRESS
     echo ===========================
     gosub AUTOMOVE 109
	gosub MOVE south
     gosub circle
     gosub RETREAT
	move south
	gosub AUTOMOVE 93
	put touch etching
	pause 0.5
	pause 0.5
	pause 0.5
	gosub MOVE south
     gosub MOVE south
     return
BENEATH_ZAULFUNG_ESCAPE:
     echo =======================
     echo ** ESCAPING FROM BENEATH ZAULFUNG
     echo =======================
     pause 0.4
     pause 0.5
     gosub AUTOMOVE 5
     pause 0.5
     if ($zoneid == 31b) then goto BENEATH_ZAULFUNG_ESCAPE
ZAULFUNG_ESCAPE_0:
     gosub AUTOMOVE 121
ZAULFUNG_ESCAPE:
### LESSER SHADOW HOUNDS MAZE Map 31a (Rancid Mire)
if matchre("$roomname", "Trackless Swamp") then gosub ZAULFUNG_ESCAPE_2
     echo ======================
     echo ** ESCAPING FROM LESSER SHADOW HOUNDS
     echo ======================
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMWEIGHT west
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "curving path") then goto ZAULFUNG_MAZE_2
     gosub RANDOMMOVE
ZAULFUNG_MAZE_2:
     pause 0.2
     put go path
     wait
     pause 0.5
     return
ZAULFUNG_ESCAPE_2:
     if (matchre("$roomdesc", "Rancid mire")) then gosub ZAULFUNG_ESCAPE
     echo ======================
     echo ** ESCAPING FROM SWAMP TROLLS
     echo ======================
     if !$standing then put stand
     gosub TRUE_RANDOM
     if ($up) then gosub MOVE up
     pause 0.1
     if ($roomid != 0) then return
     gosub TRUE_RANDOM
     if ($up) then gosub MOVE up
     pause 0.1
     if ($roomid != 0) then return
     pause 0.1
     pause 0.1
     goto ZAULFUNG_ESCAPE_2
ZAULFUNG_ESCAPE_3:
     if (matchre("$roomname", "Zaulfung, Chickee")) then gosub ZAULFUNG_ESCAPE
     echo ======================
     echo ** ESCAPING FROM SWAMP TROLLS
     echo ======================
     if !$standing then put stand
     gosub TRUE_RANDOM
     if ($up) then gosub MOVE up
     pause 0.1
     if ($roomid != 0) then return
     gosub TRUE_RANDOM
     if ($up) then gosub MOVE up
     pause 0.1
     if ($roomid != 0) then return
     pause 0.1
     pause 0.1
     goto ZAULFUNG_ESCAPE_2
BROCKET_ESCAPE:
     echo ===================
     echo ** ESCAPING BROCKET DEER
     echo ==================
	 if ($east) then gosub move east
      if ($east) then gosub move east
      if ($east) then gosub move east
      if matchre("$roomobjs", "rolling hill") then
          {
               send climb hill
               pause 0.5
               pause 0.1
          }
      if matchre("$roomobjs", "log fence") then
          {
               send climb fence
               pause 0.5
               gosub move NE
          }
      if ($roomid != 0) then return
      if ($west) then gosub move west
      if ($west) then gosub move west
      if ($west) then gosub move west
      if matchre("$roomobjs", "gentle hill") then
          {
               send climb hill
               pause 0.5
               pause 0.1
          }
	 if ($east) then gosub move east
      if ($east) then gosub move east
      if ($east) then gosub move east
      if matchre("$roomobjs", "log fence") then
          {
               send climb fence
               pause 0.5
               gosub move NE
          }
      if ($roomid != 0) then return
     goto BROCKET_ESCAPE
DEADMAN_ESCAPE:
     echo ===================
     echo ** ESCAPING DEADMAN'S CONFIDE BEACH
     echo ===================
     pause 0.3
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     if matchre("$roomdesc", "A cliff wall rises out of sight") then goto DEADMAN_ESCAPE_2
     gosub TRUE_RANDOM
     goto DEADMAN_ESCAPE
DEADMAN_ESCAPE_2:
     gosub RETREAT
     pause 0.001
     put climb handhold
     wait
     pause 0.2
     pause 0.2
     put look
     pause 0.2
     if matchre("$roomname", "Deadman's Confide, Beach") then
          {
               gosub TRUE_RANDOM
               pause 0.1
               gosub TRUE_RANDOM
               pause 0.1
               goto DEADMAN_ESCAPE
          }
     return

USHNISH_ESCAPE:
     echo ==================================
     echo ** ESCAPING FANGS OF USHNISH - SHIFTING MAZE
     echo ==================================
USHNISH_ESCAPE_1:
     pause 0.001
     if matchre("$roomname", "Temple of Ushnish") then goto USHNISH_ESCAPE_TEMPLE
     if matchre("$roomname", "Beyond the Gate of Souls") then goto USHNISH_ESCAPE_3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMNORTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMNORTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMNORTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMMOVE
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     gosub RANDOMSOUTH
     if matchre("$roomobjs", "steep cliff") then goto USHNISH_ESCAPE_2
     goto USHNISH_ESCAPE_1
USHNISH_ESCAPE_2:
     pause 0.1
     pause 0.1
     put climb cliff
     pause 0.5
     pause 0.2
USHNISH_ESCAPE_TEMPLE:
     echo =========================
     echo ** ESCAPING TEMPLE OF USHNISH
     echo =========================
     pause 0.5
     if matchre("$roomname", "The Fangs of Ushnish") then goto USHNISH_ESCAPE_1
     if matchre("$roomname", "Temple of Ushnish") then gosub AUTOMOVE 224
     if matchre("$roomname", "Before the Temple of Ushnish") then goto USHNISH_ESCAPE_3
USHNISH_ESCAPE_3:
     pause 0.1
     gosub RETREAT
     put go lava field
     pause 0.5
     pause 0.2
USHNISH_ESCAPE_GATE:
     echo =======================================
     echo ** ESCAPING GATE OF SOULS BLASTED PLAINS MAZE
     echo =======================================
USHNISH_ESCAPE_GATE_1:
     gosub RANDOMMOVE
     if matchre("$roomname", "The Fangs of Ushnish") then goto USHNISH_ESCAPE_1
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMMOVE
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMMOVE
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMMOVE
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMNORTH
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMNORTH
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMNORTH
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMNORTH
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     gosub RANDOMNORTH
     if matchre("$roomobjs", "low cavern") then goto USHNISH_ESCAPE_4
     goto USHNISH_ESCAPE_GATE_1
USHNISH_ESCAPE_4:
     pause 0.2
     pause 0.1
     send go cavern
     pause 0.5
     pause 0.5
     send lie
     pause 0.2
     send go tunnel
     waitforre Rising in a snubbed tower
     pause 0.2
     gosub STAND
     gosub AUTOMOVE 104
     return
VELAKADUNES_ESCAPE:
     echo ===========================
     echo ** ESCAPING FROM VELAKA DUNES MAZE
     echo ===========================
VELAKADUNES_ESCAPE_1:
     pause 0.01
     if (matchre("%destination", "(haize?n?)") && matchre("$roomobjs", "(?i)twisting trail")) then
          {
               gosub MOVE go trail
               pause 0.3
               gosub AUTOMOVE 29
               goto ARRIVED
          }
     if (matchre("%destination", "(oasis?)") && matchre("$roomobjs", "(?i)path")) then
          {
               gosub MOVE go path
               pause 0.3
               gosub AUTOMOVE 2
               goto ARRIVED
          }
     if (matchre("%destination", "yeeha?r?") && matchre("$roomobjs", "(?i)canyon")) then
          {
               gosub MOVE go canyon
               pause 0.1
               gosub AUTOMOVE 49
               goto ARRIVED
          }
     if matchre("$roomobjs", "(?i)path") then
          {
               gosub MOVE go path
               pause 0.3
               gosub AUTOMOVE 2
          }
     gosub RANDOMMOVE
     goto VELAKADUNES_ESCAPE_1
VELAKA_ESCAPE:
VELAKA_ESCAPE_1:
     echo =======================
     echo ** ESCAPING FROM VELAKA DESERT MAZE
     echo =======================
     pause 0.001
     if matchre("$roomname", "Walk of Bones") then gosub AUTOMOVE 118
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT west
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT west
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT west
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT west
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT east
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT east
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT east
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT east
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMWEIGHT east
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     if (matchre("$roomobjs", "black stone") && !matchre("%destination", "muspar?i?")) then goto VELAKA_ESCAPE_ALT
     if matchre("$roomobjs", "rocky trail") then goto VELAKA_ESCAPE_2
     gosub RANDOMMOVE
     goto VELAKA_ESCAPE_1
VELAKA_ESCAPE_2:
     send go trail
     wait
     pause 0.1
     return
VELAKA_ESCAPE_ALT:
     send go stone
     wait
     pause 0.1
     return
WARRENS_ESCAPE:
     echo ==========================
     echo ** ESCAPING FROM SHARD WARRENS
     echo ==========================
     pause 0.1
     if ("$guild" == "Necromancer") then
          {
               gosub AUTOMOVE 316
               gosub AUTOMOVE 29
               pause 0.5
               return
          }
     if ("$guild" == "Thief") then
          {
               gosub AUTOMOVE 279
               gosub AUTOMOVE 292
               gosub AUTOMOVE 596
               pause 0.2
               gosub AUTOMOVE 8
               return
          }
     if ("$guild" != "Thief") then
          {
               gosub AUTOMOVE 255
               gosub AUTOMOVE 381
               pause 0.5
               gosub AUTOMOVE 185
               pause 0.2
               send go grate
               waitforre Flush against the rock foundations|Obvious|The water shoves you out|^I could|^YOU HAVE
               return
          }
     return
MAELSHYVE_ASCENT_ESCAPE:
     echo ==============================
     echo ** ESCAPING FROM MAESHYVE'S ASCENT
     echo ==============================
     if ($hidden == 0) then gosub HIDE
     pause 0.1
     gosub AUTOMOVE 447
     pause 0.2
     if ($roomid != 447) then goto MAELSHYVE_ASCENT_ESCAPE
     send go throne
     pause 8
ABYSSAL_ESCAPE:
     pause
     echo ===================
     echo ** ESCAPING FROM ABYSS
     echo ===================
     pause 0.2
     if ($stunned) then waiteval (!$stunned)
     pause
     gosub AUTOMOVE 199
     return
CIRCLE:
     pause 0.2
	put stand circle
	match RETURN As the lights within the circle fade and die, you step out
     matchre RETURN ^You are already standing\.
     matchre RETURN ^You step into the etched circle, but nothing seems to happen, so you step back out\.
	matchwait 40
     goto CIRCLE
ADDERNEST_ESCAPE:
     echo ===========================
     echo ** ESCAPING FROM ADDER'S NEST
     echo ===========================
     pause 0.2
     gosub AUTOMOVE 434
     gosub PUT climb open
     gosub PUT go port
     pause 0.5
     pause 0.2
NORTHWIND_ESCAPE:
     pause 0.2
     gosub AUTOMOVE 506
     pause 0.5
     send pull sconce
     pause 0.5
     pause 0.3
     gosub MOVE go door
     pause 0.3
     gosub MOVE SE
     pause 0.3
ASKETI_ESCAPE:
     put #queue clear
     echo ============================
     echo ** ESCAPING FROM ASKETI'S MOUNT
     echo ============================
     ### 100 foot cliff
     gosub AUTOMOVE 369
     pause 0.1
     gosub AUTOMOVE 124
     pause 0.1
     gosub AUTOMOVE south
     return
CROC_ESCAPE:
     pause 0.1
     echo ============================
     echo ** ESCAPING FROM CROCODILE MAZE
     echo ============================
     var croc.count 0
     var direction sw
     goto CROC_MOVE
CROC_RET:
     gosub retreat
     pause 0.1
CROC_MOVE:
     math croc.count add 1
     if (%croc.count > 6) && ("%direction" == "sw") then
          {
               var direction north
               var croc.count 0
          }
     if (%croc.count > 6) && ("%direction" == "north") then
          {
               var direction south
               var croc.count 0
          }
     if (%croc.count > 6) && ("%direction" == "south") then
          {
               var direction east
               var croc.count 0
          }
     if (%croc.count > 6) && ("%direction" == "east") then
          {
               var direction sw
               var croc.count 0
          }
     pause 0.0001
     pause 0.0001
     matchre CROC_RET ^You are engaged
     matchre CROC_MOVE ^\.\.\.wait|^Sorry, you may only type|^You.*are.*still.*stunned\.
     matchre REEDGO ^.?Roundtime\:?
     put %direction
     matchwait 20
     goto CROC_MOVE
REEDGO:
     pause .0001
     pause 0.1
     pause .0001
     matchre CROC_RET ^You are engaged
     matchre REEDGO ^\.\.\.wait|^Sorry, you may only type|^You.*are.*still.*stunned\.
     matchre CROC_MOVE ^\[The Marsh, In The Water\]|^What were you
     matchre OUT_OF_CROCS ^\[The Marsh, Stone Road\]
     put go reed
     matchwait 20
     goto CROC_MOVE
OUT_OF_CROCS:
     pause .0001
     pause .0001
     put south
     wait
     pause 0.1
     put south
     wait
     pause 0.1
     put south
     wait
     put southeast
     pause 0.5
     if matchre("$roomname", "The Marsh, In The Water") then goto CROC_ESCAPE
     put #parse OUT OF CROCS
     pause 0.5
     return
EMPTY_HANDS:
     delay 0.0001
     if ("$lefthand" != "Empty") then gosub STOW my $lefthandnoun
     if ("$righthand" != "Empty") then gosub STOW my $righthandnoun
     return
#### PUT SUB
PUT_UNTIE:
     pause 0.2
     eval putaction replacere("%putaction", "\bget\b", "")
     eval putaction replacere("%putaction", "\bmy\b", "")
     put untie %putaction
     pause 0.4
     return
PUT_STOW:
     gosub EMPTY_HANDS
     goto PUT_1
PUT_STAND:
     gosub stand
     goto PUT_1
PUT:
     delay 0.0001
     var putaction $0
     var LOCATION PUT_1
     PUT_1:
     pause 0.001
     matchre WAIT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre WEBBED ^You can't do that while entangled in a web
     matchre STUNNED ^You are still stunned
     matchre PUT_UNTIE ^You should untie
     matchre PUT_STOW ^You need a free hand|^Free one of your hands|^That will be hard with both your hands full\!
     matchre PUT_STAND ^You should stand up first\.|^Maybe you should stand up\.
     matchre WAIT ^\[Enter your command again if you want to\.\]
    matchre RETURN (You'?r?e?|As|With|Using) (?:accept|adeptly|add|adjust|allow|already|are|aren't|ask|cut|attach|attempt|.+ to|.+ fan|bash|begin|bend|blow|breathe|briefly|bring|bundle|cannot|can't|carefully|cautiously|chop|circle|clasp|close|collect|collector's|concentrate|corruption|count|combine|come|dance|decide|deduce|dodge|don't|drum|draw|effortlessly|eyes|gracefully|deftly|desire|detach|drop|drape|exhale|fade|fail|fake|feel(?! fully rested)|feint|fill|find|filter|focus|form|fumble|gaze|gesture|giggle|gingerly|get|glance|grab|hand|hang|have|icesteel|inhale|insert|kiss|kneel|knock|leap|lean|let|lose|lift|loosen|lob|load|measure|move|must|mutter|mind|not|now|need|offer|open|parry|place|pick|push|pout|pour|put|pull|prepare|press|quietly|quickly|raise|read|reach|ready|realize|recall|remain|release|remove|retreat|reverently|rock|roll|rub|scan|search|secure|sense|set|sheathe|shield|should|shouldn't|shove|silently|sit|skin|slide|sling|slip|slow|slowly|spin|spread|sprinkle|start|stick|stop|strap|struggle|swap|swiftly|swing|switch|tap|take|the|though|touch|tie|tilt|toss|trace|try|tug|turn|twist|unload|untie|vigorously|wave|wear|weave|whisper|whistle|will|wink|wring|work|yank|yell|you|zills) .*(?:\.|\!|\?)?
     matchre RETURN ^Brother Durantine|^Durantine|^Mags|^Ylono|^Malik|^Kilam|^Ragge|^Randal|^Catrox|^Kamze|^Unspiek|^Wyla|^Ladar|^Dagul|^Granzer|^Gemsmith|^Fekoeti|^Diwitt|(?:An|The|A) attendant|^The clerk|A Dwarven|^.*He says,
     matchre RETURN ^The(.*)?(clerk|teller|attendant|mortar|pestle|tongs|bowl|riffler|hammer|gem|book|page|lockpick|sconce|voice|waters|contours|person|is|has|are|slides|fades|hinges|spell|not)
     matchre RETURN ^It('s)?(?:'s|a|and|the)?\s+?(?:would|will|is|a|already|dead|keen|practiced|graceful|stealthy|resounding|full|has)
     matchre RETURN ^Roundtime\:?|^\[Roundtime\:?|^\(Roundtime\:?|^\[Roundtime|^Roundtime|\[Roundtime
     matchre RETURN ^That('s)?\s+?(?:is|has|was|a|cannot|area|can't|won't|would|already|tool|will|cost|too)
     matchre RETURN ^With(?: (a|and|the))?\s+?(?:keen|practiced|graceful|stealthy|resounding)
     matchre RETURN ^This (is a .+ spell|is an exclusive|spell|ritual)
     matchre RETURN ^The .*(is|has|are|slides|fades|hinges|spell|not|vines|antique|(.+) spider|pattern)
     matchre RETURN ^There('s)?\s+?(?:is(n't)?|does(n't)?|already|no|not)
     matchre RETURN ^But (?:that|you|you're|you've|the)
     matchre RETURN ^Obvious (?:exits|paths)
     matchre RETURN ^There's no room|any more room|no matter how you arrange|have all been used\.
     matchre RETURN ^That's too heavy|too thick|too long|too wide|not designed to carry|cannot hold any more
     matchre RETURN ^(You|I) can't|^Tie what\?|^You just can't|As you attempt to place your
     matchre RETURN suddenly leaps toward you|and flies towards you|with a flick
     matchre RETURN ^Brushing your fingers|^Sensing your intent|^Quietly touching your lips
     matchre RETURN Lucky for you\!\s*That isn't damaged\!|I will not repair something that isn't broken\.
     matchre RETURN I'm sorry, but I don't work on those|There isn't a scratch on that, and I'm not one to rob you\.
     matchre RETURN I don't work on those here\.|I don't repair those here|Please don't lose this ticket\!
     matchre RETURN ^Please rephrase that command\.|^I could not find|^Perhaps you should|^I don't|^Weirdly,|That can't
     matchre RETURN \[You're|\[This is|too injured
     matchre RETURN ^Moving|Brushing|Recalling|Unaware
     matchre RETURN ^.*\[Praying for \d+ sec\.\]
     matchre RETURN ^.+ is not in need|^That is closed\.
     matchre RETURN ^What (?:were you|is it)
     matchre RETURN ^In the name of love\?|^Play on|^(.+) what\?
     matchre RETURN ^It's kind of wet out here\.
     matchre RETURN ^Some (?:polished|people|tarnished|.* zills)
     matchre RETURN ^(\S+) has accepted
     matchre RETURN ^Subservient type|^The shadows|^Close examination|^Try though
     matchre RETURN ^USAGE\:|^Using your|^You.*analyze
     matchre RETURN ^Allows a Moon Mage|^Smoking commands are
     matchre RETURN ^A (?:slit|pair|shadow) .*(?:\.|\!|\?)?
     matchre RETURN ^Your (?:actions|dance|nerves) .*(?:\.|\!|\?)?
     matchre RETURN ^Having no further use for .*, you discard it\.
     matchre RETURN ^After a moment, .*\.
     matchre RETURN ^.* (?:is|are) (not in need of cleaning|already activated)\.
     matchre RETURN \[Type INVENTORY HELP for more options\]|\[Use INVENTORY HELP for more options\.\]
     matchre RETURN ^A vortex|^A chance for|^In a flash|^It is locked|^An aftershock
     matchre RETURN ^In the .* you see .*\.
     matchre RETURN .* (?:Dokoras|Kronars|Lirums)
     matchre RETURN ^You will now store .* in your .*\.
     matchre RETURN ^\[Ingredients can be added by using ASSEMBLE Ingredient1 WITH Ingredient2\]
     matchre RETURN ^\s\*LINK ALL CANCEL\s\*- Breaks all links
     matchre RETURN ^Stalking is an inherently stealthy endeavor, try being out of sight\.
     matchre RETURN ^You're already stalking|^There aren't any
     matchre RETURN ^An offer|shakes (his|her) head
     matchre RETURN ^Tie it off when it's empty\?
     matchre RETURN ^But the merchant can't see you|are invisible
     matchre RETURN Page|^As the world|^Obvious|^A ravenous energy
     matchre RETURN ^A .* is currently
     matchre RETURN ^In the|^The attendant|^That is already open\.|^Your inner
     matchre RETURN ^(.+) hands you|^Searching methodically|^But you haven't prepared a symbiosis\!
     matchre RETURN ^Illustrations of complex,|^It is labeled|^Your nerves
     matchre RETURN ^The lockpick|^Doing that|is not required to continue crafting
     matchre RETURN ^Without (any|a|the)|^Wouldn't (it|that|you)
     matchre RETURN ^Weirdly, you can't manage
     matchre RETURN ^Hold hands with whom\?
     matchre RETURN ^Something in the area interferes
     matchre RETURN ^With a .+
     matchre RETURN ^Turning your focus solemnly inward
     matchre RETURN ^Slow, rich tones form a somber introduction
     matchre RETURN ^Images of streaking stars falling from the heavens
     matchre RETURN ^With .* movements you prepare your body for the .* spell\.
     matchre RETURN ^A strong wind swirls around you as you prepare the .* spell\.
     matchre RETURN ^Roundtime\:?|^\[Roundtime\:?|^\(Roundtime\:?|^\[Roundtime|^Roundtime
     matchre RETURN ^Shadow and light collide wildly around you as you prepare the .* spell\.
     matchre RETURN ^The wailing of lost souls accompanies your preparations of the .* spell\.
     matchre RETURN ^A soft breeze surrounds your body as you confidently prepare the .* spell\.
     matchre RETURN ^Light withdraws from around you as you speak arcane words for the .* spell\.
     matchre RETURN ^Tiny tendrils of lightning jolt between your hands as you prepare the .* spell\.
     matchre RETURN ^Low, hummed tones form a soft backdrop for the opening notes of the .* enchante\.
     matchre RETURN ^Heatless orange flames blaze between your fingertips as you prepare the .* spell\.
     matchre RETURN ^Throwing your head back, you release a savage roar and growl words for the .* spell\.
     matchre RETURN ^Entering a trance-like state, your hands begin to tremble as you prepare the .* spell\.
     matchre RETURN ^Glowing geometric patterns arc between your upturned palms as you prepare the .* spell\.
     matchre RETURN ^Focusing intently, you slice seven straight lines through the air as you invoke the .* spell.\.
     matchre RETURN ^Accompanied with a flash of light, you clap your hands sharply together in preparation of the .* spell\.
     matchre RETURN ^Icy blue frost crackles up your arms with the ferocity of a blizzard as you begin to prepare the .* spell\!
     matchre RETURN ^A radiant glow wreathes your hands as you weave lines of light into the complicated pattern of the .* spell\.
     matchre RETURN ^Kaleidoscopic ribbons of light swirl between your outstretched hands, coalescing into a spectral wildling spider\.
     matchre RETURN ^Darkly gleaming motes of sanguine light swirl briefly about your fingertips as you gesture while uttering the .* spell\.
     matchre RETURN ^As you begin to solemnly intone the .* spell a blue glow swirls about forming a nimbus that surrounds your entire being\.
     matchre RETURN ^As you slam your fists together and inhale sharply, a glowing outline begins to form and a matrix of blue and white motes surround you\.
     matchre RETURN ^In one fluid motion, you bring your palms close together and a fiery crimson mist begins to burn within them as you prepare the .* spell\.
     matchre RETURN ^The first gentle notes of .* waft from you with delicate ease, riddled with low tones that gradually give way to a higher\-pitched theme\.
     matchre RETURN ^Droplets of water coalesce around your fingertips as your arms undulate like gracefully flowing river currents to form the pattern of the .* spell\.
     matchre RETURN ^Inhaling deeply, you adopt a cyclical rhythm in your breaths to reflect the ebb and flow of the natural world and steel yourself to prepare the .* spell\.
     matchre RETURN ^Calmly reaching out with one hand, a silvery-blue beam of light descends from the sky to fill your upturned palm with radiance as you prepare the .* spell\.
     matchre RETURN ^Turning your head slightly and gazing directly ahead with a calculating stare, tiny sparks of crystalline light flash around your eyes as you prepare the .* spell\.
     matchre RETURN ^You take up a handful of dirt in your palm to prepare the .* spell\.  As you whisper arcane words, you gently blow the dust away and watch as it becomes swirling motes of glittering light that veil your hands in a pale aura\.
     send %putaction
     matchwait 20
     put #echo >Log Crimson *** MISSING MATCH IN PUT! (%scriptname.cmd) ***
     put #echo >Log Crimson Command == %putaction
     put #log $datetime MISSING MATCH IN PUT! Command == %putaction (%scriptname.cmd)
     return

#####################################################################################
#######################################################################
#### ENTERING GATE OF SOULS AREA / TEMPLE OF USHNISH MAZE ZONES
GATE_OF_SOULS:
USHNISH_GO:
     if matchre("$roomname", "Beyond the Gate of Souls") then gosub USHNISH_GO_ZONE1
     if matchre("$roomname", "Temple of Ushnish") then gosub USHNISH_GO_ZONE3
     if matchre("$roomname", "The Fangs of Ushnish") then gosub USHNISH_ESCAPE
     if ("$zoneid" == "1") then gosub AUTOMOVE NTR
     if ("$zoneid" != "7") then return
     pause 0.2
     if (("$zoneid" == "7") && ($roomid == 188)) then goto USHNISH_GO22
     gosub AUTOMOVE gate of soul
     pause 0.2
USHNISH_GO2:
     gosub stowing
     if ($invisible) then gosub STOP_INVIS
     pause 0.1
USHNISH_GO22:
     if ("$zoneid" == "1") then goto USHNISH_GO
     pause 0.1
     if ($roomid != 188) then gosub AUTOMOVE 188
     if contains("$roomobjs", "low tunnel") then goto USHNISH_GO3
     if ($standing == 0) then gosub STAND
     if contains("$roomobjs", "low tunnel") then goto USHNISH_GO3
     gosub RETREAT
     matchre USHNISH_GO3 ^At the bottom of the hollow, a low tunnel is revealed
     matchre USHNISH_GO22 ^You stop pushing
     send push boulder
     matchwait 20
     goto USHNISH_GO2
USHNISH_GO3:
     gosub RETREAT
     if ("$zoneid" == "1") then goto USHNISH_GO
     if ($roomid != 188) then gosub AUTOMOVE 188
     if !contains("$roomobjs", "low tunnel") then goto USHNISH_GO2
     put fall
     wait
     pause 0.2
     pause 0.2
     if ($standing == 1) then put lie
     if !contains("$roomobjs", "low tunnel") then goto USHNISH_GO2
USHNISH_GO_3:
     pause 0.1
     matchre USHNISH_GO_3 ^Sorry
     matchre USHNISH_GO_ZONE1 ^Wriggling on your stomach, you crawl into a low tunnel
     matchre USHNISH_GO3 ^It's a pretty tight fit
     send go tunnel
     matchwait 20
     goto USHNISH_GO3
#### TO BEYOND GATE OF SOULS - BLASTED PLAIN - MAZE AREA - ZONEID=0
USHNISH_GO_ZONE1:
     matchre USHNISH_GO_ZONE11 Coarse black grit blows in swirling eddies
     matchwait 90
USHNISH_GO_ZONE11:
     gosub STAND
     pause 0.2
     gosub MOVE go lava field
     pause 0.5
#### FROM BEYOND GATE OF SOULS (MAZE) TO TEMPLE OF USHNISH (MAPPED AREA)
USHNISH_GO_ZONE2:
     echo *** Attempting to find Sandstone Temple inside this damn Maze...
     pause 0.3
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMWEIGHT east
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE_SOUTH
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     gosub RANDOMMOVE_SOUTH
     pause 0.1
     if matchre("$roomobjs", "sandstone temple") then goto USHNISH_GO_ZONE3
     goto USHNISH_GO_ZONE2
USHNISH_GO_ZONE3:
     echo =========================
     echo ** FOUND THE TEMPLE OF USHNISH!
     echo =========================
     pause 0.2
     pause 0.2
     send go temple
     pause 0.2
     pause 0.3
     pause 0.2
     put south
     pause 0.3
     pause 0.2
     put south
     pause 0.3
     pause 0.2
     pause 0.2
     put southeast
     pause 0.5
     pause 0.2
     put go door
     pause 0.5
     return
#####################################################################################################
# LIGHT SOURCE CHECK BY SHROOM - SCRIPT USES WHEN IN PITCH BLACK/DARK ROOMS
# USE ANY KNOWN GUILD SKILLS/SPELLS TO ACTIVATE DARK VISION
# IF NOT ACTIVE OR NO GUILD SPELL - CHECKS FOR/USES LIGHT-PRODUCING ITEMS (STARGLASS/LANTERN/GOGGLES)
#####################################################################################################
LIGHT_CHECK:
LIGHT_SOURCE:
     delay 0.0001
     echo
     echo ~~~~~~~~~~~~~~~~~~~~
     echo * DARK ROOM - NEED A LIGHT SOURCE
     echo * Checking for ~DARKVISION~
     echo ~~~~~~~~~~~~~~~~~~~~
     echo
     delay 0.0001
     delay 0.0001
     gosub STOWING
     if ("$preparedspell" != "None") then
          {
               put RELEASE spell
               pause 0.6
               put RELEASE camb
               pause 0.7
          }
     if (("$guild" == "Ranger") && ($circle > 34)) then
          {
               echo
               echo * RANGER - Beseeching Dark to Sing
               echo
               gosub PUT align 30
               pause 0.5
               pause 0.8
               gosub PUT beseech dark to sing
               pause 0.4
          }
     if ("$guild" == "Thief") then
          {
               echo
               echo * THIEF - Khri Sight
               echo
               gosub PUT khri sight
               pause 0.4
          }
     if (("$guild" == "Bard") && ($circle > 10)) then
          {
               send release cyclic
               pause 0.5
               pause 0.2
               put prep EYE 5
               pause 17
               put cast
               pause 0.5
          }
LIGHT_SOURCE_1:
     if ("$guild" == "Cleric") then
          {
               echo * Attempting DR!
               if ("$preparedspell" != "None") then
                    {
                         send release spell
                         pause 0.7
                    }
               if ($Utility.Ranks < 120) then gosub PUT prep DR 2
               if (($Utility.Ranks >= 120) && ($Utility.Ranks < 200)) then gosub PUT prep DR 5
               if (($Utility.Ranks >= 200) && ($Utility.Ranks < 300)) then gosub PUT prep DR 9
               if (($Utility.Ranks >= 300) && ($Utility.Ranks < 500)) then gosub PUT prep DR 12
               if (($Utility.Ranks >= 500) && ($Utility.Ranks < 600)) then gosub PUT prep DR 15
               if ($Utility.Ranks >= 600) then gosub PUT prep DR 15
               pause 19
               send cast
               pause 0.5
          }
LIGHT_SOURCE_2:
     if ("$guild" == "Moon Mage") then
          {
               echo * Attempting TS!
               if ("$preparedspell" != "None") then
                    {
                         send release spell
                         pause 0.7
                    }
               if ($Augmentation.Ranks < 120) then gosub PUT prep TS 5
               if (($Augmentation.Ranks >= 120) && ($Augmentation.Ranks < 200)) then gosub PUT prep TS 7
               if (($Augmentation.Ranks >= 200) && ($Augmentation.Ranks < 300)) then gosub PUT prep TS 12
               if (($Augmentation.Ranks >= 300) && ($Augmentation.Ranks < 500)) then gosub PUT prep TS 15
               if (($Augmentation.Ranks >= 500) && ($Augmentation.Ranks < 600)) then gosub PUT prep TS 20
               if ($Augmentation.Ranks >= 600) then gosub PUT prep TS 33
               pause 18
               put cast
               pause 0.5
               pause 0.5
          }
LIGHT_SOURCE_3:
     if ("$guild" == "Paladin") then
          {
               send glyph light
               pause 0.7
               pause 0.2
          }
LIGHT_SOURCE_4:
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
#############################################################
# WE REACH HERE IF WE HAVE ~NO GUILD SKILLS FOR DARK VISION~
# NOW CHECK DARK VISION ITEMS
#############################################################
### NIGHTVISION GOGGLES
GOGGLE_CHECK:
GOGGLE_YES:
     gosub STOWING
     echo
     echo ~~~~~~~~~~~~~~~~~~~~~~~
     echo * NO GUILD DARK VISION!
     echo * CHECKING FOR GAETHZEN/STARGLASS/LANTERNS
     echo ~~~~~~~~~~~~~~~~~~~~~~~~
     echo
     delay 0.0001
     gosub PUT GET my goggle
     pause 0.5
     pause 0.2
     if !matchre("$righthand $lefthand", "(?i)goggle") then
          {
               gosub PUT remove my goggle
               pause 0.2
          }
     if !matchre("$righthand $lefthand", "(?i)goggle") then goto STARGLASS_CHECK
     matchre GOGGLE_YES \s*\.\.\.wait|^Sorry,|^Please wait\.|^You are still stunned
     matchre GOGGLE_STOW remains inert|^You rub|^What
     matchre GOGGLE_STOW ^Your tactile sense
     put rub my goggle
     matchwait 5
GOGGLE_STOW:
     pause 0.0001
     gosub PUT WEAR my goggle
     pause 0.0001
     gosub PUT rub my goggle
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
### STARGLASS ITEMS
STARGLASS_CHECK:
     gosub STOWING
     pause 0.0001
     gosub PUT GET my starglass
     pause 0.5
     pause 0.2
     if !matchre("$righthand $lefthand", "(?i)starglass") then
          {
               gosub PUT remove my starglass
               pause 0.2
          }
     if !matchre("$righthand $lefthand", "(?i)starglass") then goto GAETHZEN_CHECK
     gosub PUT CHARGE starglass 20
     pause 0.8
     pause 0.5
     gosub PUT CHARGE starglass 20
     pause 0.8
     pause 0.5
     put rub my starglass
     pause 0.2
     pause 0.0001
     gosub PUT WEAR my starglass
     pause 0.3
     # gosub stowing
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
### GAETHZEN LANTERNS
GAETHZEN_CHECK:
     var Lantern.Types skull|salamander|sphere|wyvern|statuette|sunburst|star|lantern|firefly|rose|orchid|turnip
     var Lantern.Check 0
     var Lantern.Count 0
     gosub STOWING
     echo
     echo * CHECKING FOR GATHZEN! *
     echo * (Known types: %Lantern.Types)
     echo
     eval Lantern.Count count("%Lantern.Types", "|")
     if (%Lantern.Check > %Lantern.Count) then goto LANTERN_CHECK
     pause 0.0001
GAETHZEN_GET:
     gosub PUT GET my gaethzen %Lantern.Types(%Lantern.Check)
     pause 0.1
     if !matchre("$righthand $lefthand", "(?i)%Lantern.Types(%Lantern.Check)") then
          {
               gosub PUT remove my %Lantern.Types(%Lantern.Check)
               pause 0.4
          }
     if matchre("$righthand $lefthand", "(?i)%Lantern.Types(%Lantern.Check)") then goto GAETHZEN_SUCCESS
GAETHZAN_FAIL:
     math Lantern.Check add 1
     if (%Lantern.Check > %Lantern.Count) then goto LANTERN_CHECK
     goto GAETHZEN_GET

GAETHZEN_SUCCESS:
     var Gaethzen %Lantern.Types(%Lantern.Check)
     var FullCharge 0
     var Activated 0
     echo
     echo * FOUND A GAETHZEN! TYPE: %Gaethzen
     echo
     if ($monstercount > 1) then gosub RETREAT
     pause 0.0001
     pause 0.2
     if !matchre("$righthand $lefthand", "(?i)%Gaethzen") then goto LANTERN_CHECK
     echo
     echo ~~~~~~~~~~~~~~
     echo * CHARGING GAETHZEN
     echo ~~~~~~~~~~~~~~
     echo
     action var FullCharge 1 when ^The .+ is already holding as much power as you could possibly charge it with\.
     action var Activated 1 when ^.* is currently activated\.
     gosub PUT CHARGE %Gaethzen 15
     pause 2
     if (%FullCharge == 1) then goto GAETHZEN_2
     if (%Activated == 1) then goto GAETHZEN_3
     gosub PUT CHARGE %Gaethzen 15
     pause 2
     if (%Activated == 1) then goto GAETHZEN_3
     if (%FullCharge == 1) then goto GAETHZEN_2
     gosub PUT CHARGE %Gaethzen 10
     pause 2
GAETHZEN_2:
     gosub PUT focus my %Gaethzen
     pause 0.5
     pause 0.3
     gosub PUT rub my %Gaethzen
     pause 0.5
     pause 0.3
GAETHZEN_3:
     pause 0.0001
     send wear my %Gaethzen
     pause 0.2
     pause 0.0001
     if !matchre("$righthand", "Empty") then send wear my $righthandnoun
     if !matchre("$lefthand", "Empty") then send wear my $lefthandnoun
     action remove ^The .+ is already holding as much power as you could possibly charge it with\.
     action remove ^.* is currently activated\.
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
### NORMAL OIL LANTERNS
LANTERN_CHECK:
     var TriedOil 0
     gosub STOWING
     pause 0.0001
     gosub PUT GET my lantern
     pause 0.5
     pause 0.2
     if !matchre("$righthand $lefthand", "(?i)lantern") then
          {
               gosub PUT remove my lantern
               pause 0.2
          }
     if !matchre("$righthand $lefthand", "(?i)lantern") then goto TORCH_CHECK
LANTERN_DROP:
     gosub PUT drop my lantern
     pause 0.0001
     gosub PUT GET my flint
     gosub PUT GET my knife
     pause 0.1
     if (!matchre("$righthand $lefthand", "flint") && !matchre("$righthand $lefthand", "knife")) then
          {
               echo * FLINT/WEAPON ERROR IN LIGHT SOURCE - Righthand: $righthand / Lefthand: $lefthand
               put #echo >Log #FF3E00 * FLINT/WEAPON ERROR IN LIGHT SOURCE - Righthand: $righthand / Lefthand: $lefthand
               gosub STOWING
               goto TORCH_CHECK
          }
LANTERN_LIGHT:
     pause 0.0001
     pause 0.0001
     pause 0.0001
     matchre LANTERN_LIGHT \s*\.\.\.wait|^Sorry,|^Please wait\.|^You are still stunned
     matchre LIT_LANTERN manage to get a flame going
     matchre REFUEL_IT But the flames fail to catch hold and they sputter out immediately\.
     put light lantern with my flint
     matchwait 5
     goto LANTERN_LIGHT
REFUEL_IT:
     if (%TriedOil == 1) then goto LANTERN_DONE
     pause 0.1
     gosub stowing
     pause 0.0001
     gosub PUT GET lantern
     gosub PUT GET lamp oil
     pause 0.0001
     put pour oil in lantern
     pause 0.3
     pause 0.0001
     var TriedOil 1
     goto LANTERN_DROP
LIT_LANTERN:
     pause 0.0001
     echo * LANTERN LIT!
     pause 0.0001
     pause 0.0001
     gosub stowing
     gosub PUT GET lantern
     pause 0.0001
     put wear lantern
     pause 0.2
LANTERN_DONE:
     pause 0.0001
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
### FINAL CHECK FOR TORCH / FLINT
TORCH_CHECK:
     gosub stowing
     echo
     echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     echo * ATTEMPTING LAST RESORT LIGHT CHECK!
     echo * TORCH - FLINT - KNIFE
     echo * CONSIDER ~NOT~ HUNTING IN A DARK AREA...
     echo * THE FUCKERY OF ALL DR...
     echo * OR PICK UP A STARGLASS/GAEZTHEN/LANTERN!!
     echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     echo
     pause 0.5
     pause 0.0001
     # if (%HaveLighter == 1) then
          # {
               # gosub PUT GET my %Lighter.Name
               # pause 0.1
               # pause 0.0001
               # if !matchre("$righthand", "(?i)%Lighter.Name") then
                    # {
                         # echo * LIGHTER NOT FOUND! - TURNING LIGHTER OFF
                         # var HaveLighter 0
                         # goto TORCH_FLINT
                    # }
               # gosub PUT GET my torch
               # pause 0.0001
               # pause 0.0001
               # if !matchre("$righthand $lefthand", "(?i)torch") then goto NO_DARKVISION
               # gosub PUT point %Lighter.Name at torch
               # pause 0.0001
               # pause 0.0001
               # gosub STOWIT %Lighter.Name
               # gosub DARK_CHECK
               # if (%darkroom == 0) then goto YES_DARKVISION
          # }
TORCH_FLINT:
     if !matchre("$righthand $lefthand", "(?i)torch") then gosub PUT GET my torch
     pause 0.5
     pause 0.3
     if !matchre("$righthand $lefthand", "(?i)torch") then goto NO_DARKVISION
     gosub PUT drop my torch
     pause 0.0001
     gosub PUT GET my flint
     gosub PUT GET my carving knife
     pause 0.7
     pause 0.2
     if !matchre("$righthand $lefthand", "(?i)knife") then
          {
               gosub PUT GET my knife
               pause 0.7
               pause 0.5
               if !matchre("$righthand $lefthand", "(?i)knife") then gosub PUT remove my knife
               pause 0.5
          }
     if !matchre("$righthand $lefthand", "(?i)knife") then
          {
               gosub PUT GET my blade
               pause 0.7
               pause 0.5
          }
     if (!matchre("$righthand $lefthand", "flint") && !matchre("$righthand $lefthand", "(knife|blade)")) then
          {
               echo * FLINT/WEAPON ERROR IN LIGHT SOURCE - Righthand: $righthand / Lefthand: $lefthand
               put #echo >Log #FF3E00 * FLINT/WEAPON ERROR IN LIGHT SOURCE - Righthand: $righthand / Lefthand: $lefthand
               gosub stowing
               goto NO_DARKVISION
          }
     pause 0.0001
     gosub PUT light torch with my flint
     pause 0.0001
     gosub stowing
     gosub PUT GET torch
     pause 0.1
     gosub DARK_CHECK
     if (%darkroom == 0) then goto YES_DARKVISION
     goto NO_DARKVISION
# DARK VISION RETURNS
YES_DARKVISION:
     echo
     echo ~~~~~~~~~~~~~
     echo * DARK VISION ACTIVATED!
     echo ~~~~~~~~~~~~~
     echo
     var darkroom 0
     return
NO_DARKVISION:
     echo
     echo ~~~~~~~~~~~~~~~~~~~~~~~~~
     echo * NO DARK VISION SKILL FOUND!
     echo * AND MISSING FLINT/TORCH/LANTERN
     echo * STUCK IN THE DARK! HAHA..
     echo * Get a TORCH/FLINT at least...
     echo * OR A STARGLASS/GAEZTHEN/LANTERN
     echo ~~~~~~~~~~~~~~~~~~~~~~~~~
     echo
     put #echo >Log Red ** NO DARKVISION/TORCH/LIGHTER FOUND!
     put #echo >Log Red ** CONSIDER ~NOT~ HUNTING IN DARK AREAS
     var darkroom 1
     gosub stowing
     return
#### DARK CHECK - CHECK TO MAKE SURE IF WE ARE IN A PITCH DARK ROOM OR ROOM
DARK_CHECK:
DARK_CHECK_1:
     var darkroom 1
     matchre DARK_CHECK_1 \s*\.\.\.wait|^Sorry,|^Please wait\.|^You are still stunned
     matchre DARK_YES ^It's pitch dark and you can't see a thing\!|pitch black in here
     matchre LIGHT_YES Obvious|I|What|You
     put look
     matchwait 5
     return
DARK_YES:
     var darkroom 1
     var darkTime $gametime
     return
LIGHT_YES:
     var darkroom 0
     var darkTime $gametime
     return
#########################################################################################################################################
#########################################################################################################################################
#### AUTOMOVEMENT - TRAVEL ROUTINES
#########################################################################################################################################
#########################################################################################################################################
##################################################
#### AUTOMOVE
AUTOMOVE:
     # action var exit $1;var webtype $2;goto websarestupid when ^As you approach (?:an?|the)\b.*? ((?:[\w'-]+) [\w'-]+|[\w'-]+), you become tangled up in the.*? \b(metallic|spidersilk|phantasmal|dew-covered|shadowy nightweaver silk)\b webbing
     # action goto ABYSS_ESCAPE when ^With lightning speed, something large and arachnid bursts from below, dragging you into a web-filled, subterranean gloom!
     delay 0.00001
     action (moving) on
     var Moving 0
     var randomloop 0
     var AutomoveLoc $0
     var automovefailCounter 0
     if ($hidden == 1) then gosub UNHIDE
     if ($standing == 0) then gosub AUTOMOVE_STAND
     if ($roomid == 0) then gosub RANDOMMOVE
     if ("$roomid" == "%Destination") then return
AUTOMOVE_GO:
     delay 0.00001
     matchre AUTOMOVE_FAILED ^(?:AUTOMAPPER )?MOVE(?:MENT)? FAILED
     matchre AUTOMOVE_RETURN ^YOU HAVE ARRIVED(?:\!)?
     matchre AUTOMOVE_RETURN ^SHOP CLOSED(?:\!)?
     matchre AUTOMOVE_FAIL_BAIL ^DESTINATION NOT FOUND
     matchre AUTOMOVE_FAILED ^You don't seem
     put #goto %AutomoveLoc
     matchwait 3
     if (%Moving == 0) then goto AUTOMOVE_FAILED
     matchre AUTOMOVE_FAILED ^(?:AUTOMAPPER )?MOVE(?:MENT)? FAILED
     matchre AUTOMOVE_RETURN ^YOU HAVE ARRIVED(?:\!)?
     matchre AUTOMOVE_RETURN ^SHOP CLOSED(?:\!)?
     matchre AUTOMOVE_FAIL_BAIL ^DESTINATION NOT FOUND
     matchwait 180
     goto AUTOMOVE_FAILED
AUTOMOVE_STAND:
     delay 0.00001
     if ($standing == 1) then goto AUTOMOVE_RETURN
     matchre AUTOMOVE_STAND ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre AUTOMOVE_STAND ^Roundtime\:?|^\[Roundtime\:?|^\(Roundtime\:?|^\[Roundtime|^Roundtime
     matchre AUTOMOVE_STAND ^The weight of all your possessions prevents you from standing\.
     matchre AUTOMOVE_STAND ^You are still stunned\.
     matchre AUTOMOVE_RETURN ^You stand(?:\s*back)? up\.
     matchre AUTOMOVE_RETURN ^You are already standing
     send stand
     matchwait 20
     goto AUTOMOVE_STAND
AUTOMOVE_FAILED:
     delay 0.00001
     # put #script abort automapper
     pause 0.00001
     math automovefailCounter add 1
     if (%automovefailCounter > 5) then goto AUTOMOVE_FAIL_BAIL
     if (%automovefailCounter > 1) then send #mapper reset
     pause 0.01
     if ($roomid == 0) || (%automovefailCounter > 2) then gosub RANDOMMOVE
     goto AUTOMOVE_GO
AUTOMOVE_FAIL_BAIL:
     action (moving) off
     put #echo
     put #echo >Log Crimson *** AUTOMOVE FAILED. ***
     put #echo >Log Destination: %AutomoveLoc
     put #echo Crimson *** AUTOMOVE FAILED.  ***
     put #echo Crimson Destination: %AutomoveLoc
     put #echo
AUTOMOVE_RETURN:
     pause 0.00001
     var randomloop 0
     var automovefailCounter 0
     action (moving) off
     ### MICRO PAUSES ADDED HERE - TO AVOID TRIPUPS WITH MAP/ZONEID CHANGES
     ### SOMETIMES IT WOULD RETURN TOO FAST AND AUTOMAPPER WOULD STILL REGISTER THE OLD MAP
     ### PERHAPS #MAPPER RESET COULD WORK, BUT COULD NOT THINK OF A FLUID WAY TO ADD THAT WASN'T SPAMMING CONSTANTLY
     ### THIS JUST ADDS A *SLIGHT* PAUSE AFTER EVERY "GOSUB AUTOMOVE" WHICH SHOULD GIVE ENOUGH TIME
     ### FOR AUTOMAPPER TO REGISTER ANY ZONE ID CHANGES - BUT NOT REALLY INTERFERE WITH THE SPEED MUCH
     pause 0.001
     pause 0.01
     pause 0.01
     return
ABYSS_ESCAPE:
     echo * OH SHIT
     goto INIT
################################
# MOVE SINGLE
################################
MOVE:
     delay 0.00001
     var Direction $0
     var movefailCounter 0
     var moveRetreat 0
     var randomloop 0
     var lastmoved %Direction
MOVE_RESUME:
     matchre MOVE_RETRY ^\.\.\.wait|^Sorry, you may only type|^Please wait\.|You are still stunned\.
     matchre MOVE_RETURN_CHECK ^You can't (swim|move|climb) in that direction\.
     matchre MOVE_RESUME ^You make your way up the .*\.\s*Partway up, you make the mistake of looking down\.\s*Struck by vertigo, you cling to the .* for a few moments, then slowly climb back down\.
     matchre MOVE_RESUME ^You pick your way up the .*, but reach a point where your footing is questionable\.\s*Reluctantly, you climb back down\.
     matchre MOVE_RESUME ^You approach the .*, but the steepness is intimidating\.
     matchre MOVE_RESUME ^You struggle
     matchre MOVE_RESUME ^You blunder
     matchre MOVE_RESUME ^You slap
     matchre MOVE_RESUME ^You work
     matchre MOVE_RESUME make much headway
     matchre MOVE_RESUME ^You flounder around in the water\.
     matchre MOVE_RETREAT ^You are engaged to .*\!
     matchre MOVE_RETREAT ^You can't do that while engaged\!
     matchre MOVE_STAND ^You start up the .*, but slip after a few feet and fall to the ground\!\s*You are unharmed but feel foolish\.
     matchre MOVE_STAND ^Running heedlessly over the rough terrain, you trip over an exposed root and land face first in the dirt\.
     matchre MOVE_STAND ^You can't do that while lying down\.
     matchre MOVE_STAND ^You can't do that while sitting\!
     matchre MOVE_STAND ^You can't do that while kneeling\!
     matchre MOVE_STAND ^You must be standing to do that\.
     matchre MOVE_STAND ^You don't seem
     matchre MOVE_STAND ^You must stand first\.
     matchre MOVE_STAND ^Stand up first.
     matchre MOVE_DIG ^You make no progress in the mud \-\- mostly just shifting of your weight from one side to the other\.
     matchre MOVE_DIG ^You find yourself stuck in the mud, unable to move much at all after your pathetic attempts\.
     matchre MOVE_DIG ^You struggle forward, managing a few steps before ultimately falling short of your goal\.
     matchre MOVE_DIG ^Like a blind, lame duck, you wallow in the mud in a feeble attempt at forward motion\.
     matchre MOVE_DIG ^The mud holds you tightly, preventing you from making much headway\.
     matchre MOVE_DIG ^You fall into the mud with a loud \*SPLUT\*\.
     matchre MOVE_FAIL_BAIL ^You can't go there
     matchre MOVE_FAILED ^Noticing your attempt
     matchre MOVE_FAILED ^I could not find what you were referring to\.
     matchre MOVE_FAILED ^What were you referring to\?
     matchre MOVE_RETURN ^It's pitch dark
     matchre MOVE_RETURN ^Obvious
     send %Direction
     matchwait 8
     goto MOVE_RETURN
MOVE_RETRY:
     pause
     goto MOVE_RESUME
MOVE_STAND:
     delay 0.00001
     matchre MOVE_STAND ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre MOVE_STAND ^You are overburdened and cannot manage to stand\.
     matchre MOVE_STAND ^The weight
     matchre MOVE_STAND ^You try
     matchre MOVE_STAND ^You don't
     matchre MOVE_RETREAT ^You are already standing\.
     matchre MOVE_RETREAT ^You stand(?:\s*back)? up\.
     matchre MOVE_RETREAT ^You stand up\.
     send stand
     matchwait 8
     goto MOVE_STAND
MOVE_RETREAT:
     delay 0.00001
     math moveRetreat add 1
     if (%moveRetreat > 4) then
          {
               send search
               pause 0.5
               pause 0.3
               var moveRetreat 0
          }
     if ($invisible == 1) then gosub STOP_INVIS
     matchre MOVE_RETREAT ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre MOVE_RETREAT ^You retreat back to pole range\.
     matchre MOVE_RETREAT ^You stop advancing
     matchre MOVE_RETREAT ^You try to back away
     matchre MOVE_STAND ^You must stand first\.
     matchre MOVE_RESUME ^You retreat from combat\.
     matchre MOVE_RESUME ^You are already as far away as you can get\!
     send retreat
     matchwait 10
     goto MOVE_RETREAT
MOVE_DIG:
     delay 0.00001
     matchre MOVE_DIG ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre MOVE_DIG ^You struggle to dig off the thick mud caked around your legs\.
     matchre MOVE_STAND ^You manage to dig enough mud away from your legs to assist your movements\.
     matchre MOVE_DIG_STAND ^Maybe you can reach better that way, but you'll need to stand up for that to really do you any good\.
     matchre MOVE_RESUME ^You will have to kneel
     send dig
     matchwait 10
     goto MOVE_DIG
MOVE_DIG_STAND:
     delay 0.00001
     matchre MOVE_DIG_STAND ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre MOVE_DIG_STAND ^The weight
     matchre MOVE_DIG_STAND ^You try
     matchre MOVE_DIG_STAND ^You are overburdened and cannot manage to stand\.
     matchre MOVE_DIG ^You stand(?:\s*back)? up\.
     matchre MOVE_DIG ^You are already standing\.
     send stand
     matchwait 10
     goto MOVE_DIG_STAND
MOVE_FAILED:
     var moved 0
     math movefailCounter add 1
     if (%movefailCounter > 3) then goto MOVE_FAIL_BAIL
     pause 0.5
     put look
     delay 0.4
     goto MOVE_RESUME
MOVE_FAIL_BAIL:
     put #echo
     # put #echo >Log Crimson *** MOVE FAILED. ***
     put #echo Crimson *** MOVE FAILED.  ***
     put #echo
     return
MOVE_RETURN_CHECK:
     put look
     delay 0.001
MOVE_RETURN:
     var moved 1
     var randomloop 0
     delay 0.00001
     unvar moveloop
     unvar movefailCounter
     return
FIND_MYSELF:
### OLD RANDOM MOVEMENT SUB - NO LONGER USED (MAINLY FOR POSTERITY)
MOVERANDOM:
moveRandomDirection:
     var moveloop 0
     moveRandomDirection_2:
     math moveloop add 1
     if matchre("$roomname", "Deadman's Confide, Beach") || (matchre("$roomobjs","thick fog") || matchre("$roomexits","thick fog")) then
          {
               gosub TRUE_RANDOM
               return
          }
     if matchre("$roomname", "Deadman's Confide, Beach") || (matchre("$roomobjs","thick fog") || matchre("$roomexits","thick fog")) then
          {
               gosub TRUE_RANDOM
               return
          }
     if $north then
          {
               gosub MOVE north
               return
          }
     if $northwest then
          {
               gosub MOVE northwest
               return
          }
     if $northeast then
          {
               gosub MOVE northeast
               return
          }
     if $southeast then
          {
               gosub MOVE southeast
               return
          }
     if $south then
          {
               gosub MOVE south
               return
          }
     if $west then
          {
               gosub MOVE west
               return
          }
     if $east then
          {
               gosub MOVE east
               return
          }
     if $southwest then
          {
               gosub MOVE southwest
               return
          }
     if $out then
          {
               gosub MOVE out
               return
          }
     if $up then
          {
               gosub MOVE up
               return
          }
     if $down then
          {
               gosub MOVE down
               return
          }
     if (matchre("$roomobjs $roomdesc","\barchway") && ("%lastmoved" != "go archway")) then
          {
               gosub MOVE go archway
               return
          }
     if (matchre("$roomobjs $roomdesc","\barch") && ("%lastmoved" != "go arch")) then
          {
               gosub MOVE go arch
               return
          }
     if matchre("$roomobjs $roomdesc","\b(stairs|staircase|stairway)\b") then
          {
               gosub MOVE climb stair
               return
          }
     if matchre("$roomobjs $roomdesc","\bsteps\b") then
          {
               gosub MOVE climb step
               return
          }
     if matchre("$roomobjs $roomdesc","\b(exit|curtain|arch|door|gate|hole|hatch|trapdoor|path|animal trail|tunnel|portal|docks)\b") then
          {
               gosub MOVE go $1
               return
          }
     if (matchre("$roomobjs $roomdesc","narrow hole") && ("%lastmoved" != "go hole")) then gosub MOVE go hole
     if (matchre("$roomobjs $roomdesc","bank docks") && ("%lastmoved" != "go dock")) then gosub MOVE go dock
     if (matchre("$roomobjs $roomdesc","\bcrevice") && ("%lastmoved" != "go crevice")) then gosub MOVE go crevice
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bgate\b") && ("%lastmoved" != "go gate")) then gosub MOVE go gate
     if (matchre("$roomobjs $roomdesc","\barch\b") && ("%lastmoved" != "go arch")) then gosub MOVE go arch
     if (%moved == 1) then return
     if (matchre("$roomexits","\bforward") && ("%lastmoved" != "forward")) then gosub MOVE forward
     if (matchre("$roomexits","\baft\b") && ("%lastmoved" != "aft")) then gosub MOVE aft
     if (%moved == 1) then return
     if (matchre("$roomexits","\bstarboard") && ("%lastmoved" != "starboard")) then gosub MOVE starboard
     if (matchre("$roomexits","\bport\b") && ("%lastmoved" != "port")) then gosub MOVE port
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\barchway") && ("%lastmoved" != "go archway")) then gosub MOVE go archway
     if (matchre("$roomobjs $roomdesc","\bexit\b") && ("%lastmoved" != "go exit")) then gosub MOVE go exit
     if (matchre("$roomobjs $roomdesc","\bpath\b") && ("%lastmoved" != "go path")) then gosub MOVE go path
     if (matchre("$roomobjs $roomdesc","\bledge\b") && ("%lastmoved" != "go ledge")) then gosub MOVE go ledge
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\btrapdoor\b") && ("%lastmoved" != "go trapdoor")) then gosub MOVE go trapdoor
     if (matchre("$roomobjs $roomdesc","\bcurtain\b") && ("%lastmoved" != "go curtain")) then gosub MOVE go curtain
     if (matchre("$roomobjs $roomdesc","\bdoor") && ("%lastmoved" != "go door")) then gosub MOVE go door
     if (matchre("$roomobjs $roomdesc","double door") && ("%lastmoved" != "go door")) then gosub MOVE go door
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bportal\b") && ("%lastmoved" != "go portal")) then gosub MOVE go portal
     if (matchre("$roomobjs $roomdesc","\btunnel\b") && ("%lastmoved" != "go tunnel")) then gosub MOVE go tunnel
     if (matchre("$roomobjs $roomdesc","\bjagged crack\b") && ("%lastmoved" != "go crack")) then gosub MOVE go crack
     if (matchre("$roomobjs $roomdesc","\bthe street\b") && ("%lastmoved" != "go street")) then gosub MOVE go street
     if (matchre("$roomobjs $roomdesc","(?i)\ba gate\b") && ("%lastmoved" != "go gate")) then gosub MOVE go gate
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\b(stairs|staircase|stairway)\b") && ("%lastmoved" != "climb stair")) then gosub MOVE climb stair
     if (matchre("$roomobjs $roomdesc","\bsteps\b") && ("%lastmoved" != "climb step")) then gosub MOVE climb step
     if (matchre("$roomobjs $roomdesc","\btrail\b") && ("%lastmoved" != "go trail")) then gosub MOVE go trail
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bpanel\b") && ("%lastmoved" != "go panel")) then gosub MOVE go panel
     if (matchre("$roomobjs $roomdesc","\btent flap\b") && ("%lastmoved" != "go flap")) then gosub MOVE go flap
     if (matchre("$roomobjs $roomdesc","\bsmall crack\b") && ("%lastmoved" != "go crack")) then gosub MOVE go crack
     if (matchre("$roomobjs $roomdesc","\bnarrow track\b") && ("%lastmoved" != "go track")) then gosub MOVE go track
     if (matchre("$roomobjs $roomdesc","\blava field\b") && ("%lastmoved" != "go lava field")) then gosub MOVE go lava field
     if (%moved == 1) then return
     if (matchre("$roomname", "Deadman's Confide, Beach") || matchre("$roomobjs","thick fog") || matchre("$roomexits","thick fog")) then gosub TRUE_RANDOM
     if matchre("$roomname","Smavold's Toggery") then gosub MOVE go door
     if matchre("$roomname","Temple Hill Manor, Grounds") then gosub MOVE go gate
     if matchre("$roomname","Darkling Wood, Ironwood Tree") then gosub MOVE climb pine branches
     if matchre("$roomname","Darkling Wood, Pine Tree") then gosub MOVE climb white pine
     if (%moved == 1) then return
     if matchre("$roomname","The Sewers, Beneath the Grate") then gosub MOVE go grate
     if matchre("$roomobjs","strong creeper") then gosub MOVE climb ladder
     if matchre("$roomobjs","the garden") then gosub MOVE go garden
     if matchre("$roomobjs","underside of the Bridge of Rooks") then gosub MOVE climb bridge
     if (%moved == 1) then return
     if matchre("$roomobjs","stone wall") then gosub MOVE climb niche
     if matchre("$roomobjs","narrow ledge") then gosub MOVE climb ledge
     if matchre("$roomobjs","craggy niche") then gosub MOVE climb niche
     if matchre("$roomobjs","double door") then gosub MOVE go door
     if matchre("$roomobjs","staircase") then gosub MOVE climb stair
     if matchre("$roomobjs","the exit") then gosub MOVE go exit
     if (%moved == 1) then return
     echo * No random direction possible?? Looking to attempt to reset room exit vars
     send search
     pause 0.4
     pause 0.2
     #might need a counter here to prevent infinite loops
     put look
     pause 0.5
     delay 0.2
     if (%moveloop > 6) then
          {
               echo * Cannot find a room exit!! Stupid fog!
               echo * ATTEMPTING RANDOM DIRECTIONS...
               gosub LIGHT_SOURCE
               pause 0.2
               gosub TRUE_RANDOM
               return
          }
     goto moveRandomDirection_2
###################################################################################
### NEW RANDOM MOVEMENT ENGINE BY SHROOM
### ATTEMPTS TO MOVE UNTIL AUTOMAPPER REGISTERS POSITION
### THIS IS NORMALLY CALLED WHEN AUTOMAPPER GETS LOST OR ROOMID == 0
### ALSO USED TO NAVIGATE THROUGH MAZE AREAS
### CAN BE USED AS A STANDALONE SUB
### ATTEMPTS RANDOM DIRECTIONS AND DOESN'T BACKTRACK FROM LAST KNOWN DIRECTION IF POSSIBLE
### IF IT CANNOT FIND A OBVIOUS ROOM EXIT AFTER SEVERAL LOOPS - WILL TRY ~ANY POSSIBLE EXIT~ IT CAN FIND
### WILL MOVE IN TRUE RANDOM DIRECTIONS IF IT CANNOT SEE ANY ROOM EXITS (PITCH BLACK)
###################################################################################
RANDOMMOVE:
     delay 0.00001
     var moved 0
     var moveloop 0
RANDOMMOVE_1:
     math moveloop add 1
     math randomloop add 1
     if (%randomloop == 1) then gosub DARK_CHECK_1
     if (%darkroom == 1) then gosub LIGHT_SOURCE
     if !($standing) then gosub STAND
## IF WE'VE DONE 20/40 LOOPS, DO A QUICK LOOK AND MAKE SURE NOT ON A FERRY
     if matchre("%moveloop", "\b(40)\b") then
          {
               echo * CANNOT FIND A ROOM EXIT??!
               put look
               pause 0.4
               gosub FERRY_CHECK
          }
### TRY A LIGHT SOURCE IF ROOM IS PITCH BLACK AND THEN TRY TRUE RANDOM DIRECTIONS
     if (%moveloop > 20) then
          {
               if matchre("$roomobjs $roomdesc","pitch black") then gosub LIGHT_SOURCE
               var lastmoved null
               gosub TRUE_RANDOM
          }
### IF WE'VE DONE 50+ LOOPS - DO ALL CHECKS - LIGHT SOURCE/FERRY CHECK AND RESET BACK TO 0
     if (%moveloop > 50) then
          {
               echo ~~~~~~~~~~~~~~~~~~~
               echo * Cannot find a room exit??? Stupid fog???
               echo * ZONE: $zoneid | ROOM: $roomid
               echo * SEND THE ROOM DESCRIPTION/EXITS WHEN YOU TYPE LOOK
               echo * ATTEMPTING RANDOM DIRECTIONS...
               echo * SHOULD AUTO-RECOVER IF YOU CAN FIND AN EXIT
               echo ~~~~~~~~~~~~~~~~~~~
               pause 0.5
               gosub FERRY_CHECK
               pause 0.5
               if matchre("$roomobjs $roomdesc","pitch black") then gosub LIGHT_SOURCE
               pause 0.2
               gosub TRUE_RANDOM
               var lastmoved null
               var randomloop 0
               var moveloop 0
               return
          }
### MOVE INTO TRUE RANDOM MODE
     if (%moveloop > 55) then
          {
               if matchre("$roomobjs $roomdesc","pitch black") then gosub LIGHT_SOURCE
               var lastmoved null
               gosub TRUE_RANDOM
          }
### HERE BEGINS CONDITIONAL CHECKS FOR VERY SPECIFIC ROOMS AND HOW TO *TRY* AND HANDLE THEM
     if matchre("$roomname", "\[Skeletal Claw\]") then
          {
               echo ~~~~~~~~~~~~~~~~~~~~~
               echo # IN THE SKELETAL CLAW! OH NO!!!
               echo # WE MIGHT DIE IF SOMEONE DOESN'T CAST UNCURSE ON IT!
               echo # ATTEMPTING TO ESCAPE.............
               echo ~~~~~~~~~~~~~~~~~~~~~
               gosub MOVE out
               return
          }
     if (matchre("$roomname", "Deadman's Confide, Beach") || matchre("$roomobjs","thick fog") || matchre("$roomexits","thick fog")) then gosub TRUE_RANDOM
     if matchre("$roomname","Smavold's Toggery") then gosub MOVE go door
     if matchre("$roomname","Temple Hill Manor, Grounds") then gosub MOVE go gate
     if matchre("$roomname","(Ylono's Repairs|Catrox's Forge|Unspiek's Repair Shop|Kamze's Repair|Storage Shed)") then gosub MOVE out
     if matchre("$roomname","Darkling Wood, Ironwood Tree") then gosub MOVE climb pine branches
     if matchre("$roomname","Darkling Wood, Pine Tree") then gosub MOVE climb white pine
     if (%moved == 1) then return
     if matchre("$roomname","The Sewers, Beneath the Grate") then gosub MOVE go grate
     if matchre("$roomobjs","strong creeper") then gosub MOVE climb ladder
     if matchre("$roomobjs","the garden") then gosub MOVE go garden
     if matchre("$roomobjs","underside of the Bridge of Rooks") then gosub MOVE climb bridge
     if (%moved == 1) then return
### IF WE HAVE DONE 10 LOOPS WITH NO MATCHES - LOOK FOR AND TRY SOME OF THE MOST COMMON NON-CARDINAL EXITS
     if (%moveloop > 10) then
          {
          if matchre("$roomobjs","stone wall") then gosub MOVE climb wall
          if matchre("$roomobjs","narrow ledge") then gosub MOVE climb ledge
          if matchre("$roomobjs","craggy niche") then gosub MOVE climb niche
          if matchre("$roomobjs","double door") then gosub MOVE go door
          if matchre("$roomobjs","staircase") then gosub MOVE climb stair
          if matchre("$roomobjs","the exit") then gosub MOVE go exit
          if matchre("$roomobjs","\bdocks?") then gosub MOVE go dock
          if matchre("$roomobjs","\bdoor\b") then gosub MOVE go door
          if matchre("$roomobjs","\bledge\b") then gosub MOVE go ledge
          if matchre("$roomobjs","\barch\b") then gosub MOVE go arch
          if matchre("$roomobjs","\bgate\b") then gosub MOVE go gate
          if matchre("$roomobjs","\btrapdoor\b") then gosub MOVE go trapdoor
          if matchre("$roomobjs","\bcrevice\b") then gosub MOVE go crevice
          if matchre("$roomobjs","\bcurtain\b") then gosub MOVE go curtain
          if matchre("$roomobjs","\bportal\b") then gosub MOVE go portal
          if matchre("$roomobjs","\btrail\b") then gosub MOVE go trail
          if matchre("$roomobjs","\bpath\b") then gosub MOVE go path
          if matchre("$roomobjs","\bhole\b") then gosub MOVE go hole
          }
     if (%moved == 1) then return
### HERE BEGINS THE TRUE NORMAL CARDINAL CHECKS - HIT A RANDOM NUMBER THEN CHECK IF IT MATCHES A ROOM EXIT
### AS LONG AS THE ROOM EXIT IS VALID AND IS NOT THE OPPOSITE OF OUR LAST DIRECTION - THEN TAKE IT
     random 1 11
     if ((%r == 1) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 2) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 3) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 4) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 5) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 6) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 7) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if ((%r == 8) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if (%r == 9) && ($out) then gosub MOVE out
     if ((%r == 10) && ($up) && ("%lastmoved" != "up")) then gosub MOVE up
     if ((%r == 11) && ($down) && ("%lastmoved" != "down")) then gosub MOVE down
     if (%moved == 1) then return
### 2ND LOOP RANDOMIZED - SAME AS THE FIRST CHECK BUT THE DIRECTIONS HAVE BEEN SWITCHED UP
     if ((%r == 1) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if ((%r == 2) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if ((%r == 3) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 4) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 5) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 6) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 7) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if (%r == 8) && ($out) then gosub MOVE out
     if ((%r == 9) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 10) && ($down) && ("%lastmoved" != "up")) then gosub MOVE down
     if ((%r == 11) && ($up) && ("%lastmoved" != "down")) then gosub MOVE up
     if (%moved == 1) then return
### 3RD LOOP - NOW WE JUST HARD CHECK FOR ANY OBVIOUS EXIT IN THE SAME NUMBER
### AS LONG AS IT WASN'T OPPOSITE OUR LAST DIRECTION
     random 1 4
     if ((%r == 1) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 1) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 1) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 1) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if ((%r == 1) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if (%moved == 1) then return
     if ((%r == 1) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 1) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 1) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if (%moved == 1) then return
     if ((%r == 2) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 2) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 2) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 2) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if (%moved == 1) then return
     if ((%r == 2) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 2) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 2) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 2) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if (%moved == 1) then return
     if ((%r == 3) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if ((%r == 3) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 3) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 3) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if ((%r == 3) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if (%moved == 1) then return
     if ((%r == 3) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 3) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 3) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if (%moved == 1) then return
     if ((%r == 4) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 4) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 4) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 4) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if (%moved == 1) then return
     if ((%r == 4) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 4) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 4) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 4) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if (%moved == 1) then return
### THIS IS THE MAJOR CHECK FAILOVER
### IF DONE 12 LOOPS WITH NO MATCH THEN CHECK FOR ~ANY POSSIBLE OBVIOUS ROOM EXIT~ (AS LONG AS THAT WASN'T OUR LAST MOVE)
     if (%moveloop > 12) then
          {
               if ($out) then gosub MOVE out
               if (%moved == 1) then return
               if (($north) && ("%lastmoved" != "south")) then gosub MOVE north
               if (($south) && ("%lastmoved" != "north")) then gosub MOVE south
               if (%moved == 1) then return
               if (($east) && ("%lastmoved" != "west")) then gosub MOVE east
               if (($west) && ("%lastmoved" != "east")) then gosub MOVE west
               if (%moved == 1) then return
               if (($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
               if (($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
               if (%moved == 1) then return
               if (($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
               if (($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","narrow hole") && ("%lastmoved" != "go hole")) then gosub MOVE go hole
               if (matchre("$roomobjs $roomdesc","large hole") && ("%lastmoved" != "go hole")) then gosub MOVE go hole
               if (matchre("$roomobjs $roomdesc","\bcrevice") && ("%lastmoved" != "go crevice")) then gosub MOVE go crevice
               if (matchre("$roomobjs $roomdesc","\bdocks") && ("%lastmoved" != "go dock")) then gosub MOVE go dock
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","\bpath\b") && ("%lastmoved" != "go path")) then gosub MOVE go path
               if (matchre("$roomobjs $roomdesc","\btrail\b") && ("%lastmoved" != "go trail")) then gosub MOVE go trail
               if (matchre("$roomobjs $roomdesc","\bpanel\b") && ("%lastmoved" != "go panel")) then gosub MOVE go panel
               if (matchre("$roomobjs $roomdesc","\btent flap\b") && ("%lastmoved" != "go flap")) then gosub MOVE go flap
               if (%moved == 1) then return
               if matchre("$roomname","(Ylono's Repairs|Catrox's Forge|Unspiek's Repair Shop|Kamze's Repair|Storage Shed)") then gosub MOVE out
               if (matchre("$roomobjs $roomdesc","\bdoor") && ("%lastmoved" != "go door")) then gosub MOVE go door
               if (matchre("$roomobjs $roomdesc","double door") && ("%lastmoved" != "go door")) then gosub MOVE go door
               if (matchre("$roomobjs $roomdesc","\btrapdoor\b") && ("%lastmoved" != "go trapdoor")) then gosub MOVE go trapdoor
               if (matchre("$roomobjs $roomdesc","\bcurtain\b") && ("%lastmoved" != "go curtain")) then gosub MOVE go curtain
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","\bnarrow track\b") && ("%lastmoved" != "go track")) then gosub MOVE go track
               if (matchre("$roomobjs $roomdesc","\bsmall crack\b") && ("%lastmoved" != "go crack")) then gosub MOVE go crack
               if (matchre("$roomobjs $roomdesc","\blava field\b") && ("%lastmoved" != "go lava field")) then gosub MOVE go lava field
               if (matchre("$roomobjs $roomdesc","\bgate\b") && ("%lastmoved" != "go gate")) then gosub MOVE go gate
               if (matchre("$roomobjs $roomdesc","\barch\b") && ("%lastmoved" != "go arch")) then gosub MOVE go arch
               if (matchre("$roomobjs $roomdesc","\bexit\b") && ("%lastmoved" != "go exit")) then gosub MOVE go exit
               if (%moved == 1) then return
               if (matchre("$roomexits","\bforward") && ("%lastmoved" != "forward")) then gosub MOVE forward
               if (matchre("$roomexits","\baft\b") && ("%lastmoved" != "aft")) then gosub MOVE aft
               if (%moved == 1) then return
               if (matchre("$roomexits","\bstarboard") && ("%lastmoved" != "starboard")) then gosub MOVE starboard
               if (matchre("$roomexits","\bport\b") && ("%lastmoved" != "port")) then gosub MOVE port
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","\bledge\b") && ("%lastmoved" != "go ledge")) then gosub MOVE go ledge
               if (matchre("$roomobjs $roomdesc","\bportal\b") && ("%lastmoved" != "go portal")) then gosub MOVE go portal
               if (matchre("$roomobjs $roomdesc","\btunnel\b") && ("%lastmoved" != "go tunnel")) then gosub MOVE go tunnel
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","\bjagged crack\b") && ("%lastmoved" != "go crack")) then gosub MOVE go crack
               if (matchre("$roomobjs $roomdesc","\bthe street\b") && ("%lastmoved" != "go street")) then gosub MOVE go street
               if (matchre("$roomobjs $roomdesc","(?i)\ba gate\b") && ("%lastmoved" != "go gate")) then gosub MOVE go gate
               if (%moved == 1) then return
               if (matchre("$roomobjs $roomdesc","\b(stairs|staircase|stairway)\b") && ("%lastmoved" != "climb stair")) then gosub MOVE climb stair
               if (matchre("$roomobjs $roomdesc","\bsteps\b") && ("%lastmoved" != "climb step")) then gosub MOVE climb step
               if (%moved == 1) then return
          }
     if (%moved == 0) then goto RANDOMMOVE_1
     # if ($roomid == 0) then goto RANDOMMOVE
     # if $roomid == 0 then goto moveRandomDirection_2
     return
### RANDOM CARDINAL DIRECTIONS ONLY
RANDOMMOVE_CARDINAL:
     delay 0.00001
     var moved 0
     math randomloop add 1
     if (%randomloop > 50) then
          {
               var lastmoved null
               var randomloop 0
               echo * Cannot find a room exit??
               echo * Attempting to Revert back..
               echo * Trying Alternate Methods..
               if matchre("$roomobjs $roomdesc","pitch black") then gosub LIGHT_SOURCE
               pause 0.2
               gosub TRUE_RANDOM
               return
          }
     if matchre("$roomname", "Deadman's Confide, Beach") || (matchre("$roomobjs","thick fog") || matchre("$roomexits","thick fog")) then
          {
               gosub TRUE_RANDOM
               return
          }
     if matchre("$roomname","Temple Hill Manor, Grounds") then
          {
               gosub MOVE go gate
               return
          }
     if matchre("$roomname","Darkling Wood, Ironwood Tree") then
          {
               gosub MOVE climb pine branches
               return
          }
     if matchre("$roomname","Darkling Wood, Pine Tree") then
          {
               gosub MOVE climb white pine
               return
          }
     if matchre("$roomobjs","strong creeper") then
          {
               gosub MOVE climb ladder
               return
          }
     if matchre("$roomobjs","bank docks") then
          {
               gosub MOVE go dock
               return
          }
     if (%moved == 1) then return
     random 1 11
     if ((%r == 1) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 2) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 3) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 4) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if ((%r == 5) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 6) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 7) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if ((%r == 8) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if (%r == 9) && ($out) then gosub MOVE out
     if ((%r == 10) && ($up) && ("%lastmoved" != "up")) then gosub MOVE up
     if ((%r == 11) && ($down) && ("%lastmoved" != "down")) then gosub MOVE down
     if (%moved == 1) then return
     if ((%r == 1) && ($southwest) && ("%lastmoved" != "northeast")) then gosub MOVE southwest
     if ((%r == 2) && ($west) && ("%lastmoved" != "east")) then gosub MOVE west
     if ((%r == 3) && ($south) && ("%lastmoved" != "north")) then gosub MOVE south
     if ((%r == 4) && ($southeast) && ("%lastmoved" != "northwest")) then gosub MOVE southeast
     if ((%r == 5) && ($east) && ("%lastmoved" != "west")) then gosub MOVE east
     if ((%r == 6) && ($northeast) && ("%lastmoved" != "southwest")) then gosub MOVE northeast
     if ((%r == 7) && ($northwest) && ("%lastmoved" != "southeast")) then gosub MOVE northwest
     if (%r == 8) && ($out) then gosub MOVE out
     if ((%r == 9) && ($north) && ("%lastmoved" != "south")) then gosub MOVE north
     if ((%r == 10) && ($down) && ("%lastmoved" != "up")) then gosub MOVE down
     if ((%r == 11) && ($up) && ("%lastmoved" != "down")) then gosub MOVE up
     if (%moved == 1) then return
     if (%moved == 0) then goto RANDOMMOVE_CARDINAL
     # if ($roomid == 0) then goto RANDOMMOVE
     # if $roomid == 0 then goto moveRandomDirection_2
     return
### GO IN RANDOM DIRECTIONS, PREFER A SOUTHERN / WESTERN DIRECTION IF AVAILABLE
RANDOMMOVE_SOUTH:
     delay 0.0001
     var moved 0
     math randomloop add 1
     if (%randomloop > 5) then
          {
               put look
               pause 0.2
               var lastmoved null
               var randomloop 0
               return
          }
     if $south then
          {
               gosub MOVE south
               return
          }
     if $southwest then
          {
               gosub MOVE southwest
               return
          }
     if $southeast then
          {
               gosub MOVE southeast
               return
          }
     if $northwest then
          {
               gosub MOVE northwest
               return
          }
     if $west then
          {
               gosub MOVE west
               return
          }
     if $north then
          {
               gosub MOVE north
               return
          }
     if $northeast then
          {
               gosub MOVE northeast
               return
          }
     if $east then
          {
               gosub MOVE east
               return
          }

     if $out then
          {
               gosub MOVE out
               return
          }
     if $up then
          {
               gosub MOVE up
               return
          }
     if $down then
          {
               gosub MOVE down
               return
          }
     pause 0.01
     if (%moved == 0) then goto RANDOMMOVE_SOUTH
     # if $roomid == 0 then goto moveRandomDirection_2
     return
### TRUE RANDOM USED FOR MOVING IN PURE RANDOM DIRECTIONS REGARDLESS OF WHATS IN ROOM (FOG FILLED OR DARK ROOMS)
TRUE_RANDOM:
     delay 0.0001
     var moved 0
     math randomloop add 1
     if (%randomloop > 12) then
          {
               put look
               pause 0.2
               var lastmoved null
               var randomloop 0
          }
     random 1 8
     if (%r == 1) then gosub MOVE n
     if (%r == 2) then gosub MOVE ne
     if (%r == 3) then gosub MOVE e
     if (%r == 4) then gosub MOVE nw
     if (%r == 5) then gosub MOVE se
     if (%r == 6) then gosub MOVE s
     if (%r == 7) then gosub MOVE sw
     if (%r == 8) then gosub MOVE w
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bexit\b") && ("%lastmoved" != "go exit")) then gosub MOVE go exit
     if (matchre("$roomobjs $roomdesc","\bdocks\b") && ("%lastmoved" != "go dock")) then gosub MOVE go dock
     if (matchre("$roomobjs $roomdesc","\bpath\b") && ("%lastmoved" != "go path")) then gosub MOVE go path
     if (matchre("$roomobjs $roomdesc","\btrapdoor\b") && ("%lastmoved" != "go trapdoor")) then gosub MOVE go trapdoor
     if (matchre("$roomobjs $roomdesc","\bcurtain\b") && ("%lastmoved" != "go path")) then gosub MOVE go curtain
     if (matchre("$roomobjs $roomdesc","\bdoor") && ("%lastmoved" != "go door")) then gosub MOVE go door
     if (matchre("$roomobjs $roomdesc","\bgate") && ("%lastmoved" != "go gate")) then gosub MOVE go gate
     if (matchre("$roomobjs $roomdesc","\barch") && ("%lastmoved" != "go arch")) then gosub MOVE go arch
     if (matchre("$roomobjs $roomdesc","\barchway") && ("%lastmoved" != "go archway")) then gosub MOVE go archway
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bportal\b") && ("%lastmoved" != "go portal")) then gosub MOVE go portal
     if (matchre("$roomobjs $roomdesc","\btunnel\b") && ("%lastmoved" != "go tunnel")) then gosub MOVE go tunnel
     if (matchre("$roomobjs $roomdesc","\b(stairs|staircase|stairway)\b") && ("%lastmoved" != "climb stair")) then gosub MOVE climb stair
     if (matchre("$roomobjs $roomdesc","\bsteps\b") && ("%lastmoved" != "climb step")) then gosub MOVE climb step
     if (%moved == 1) then return
     if (matchre("$roomobjs $roomdesc","\bpanel\b") && ("%lastmoved" != "go panel")) then gosub MOVE go panel
     if (matchre("$roomobjs $roomdesc","\bsmall crack\b") && ("%lastmoved" != "go crack")) then gosub MOVE go crack
     if (matchre("$roomobjs $roomdesc","\bnarrow track\b") && ("%lastmoved" != "go track")) then gosub MOVE go track
     if (matchre("$roomobjs $roomdesc","\bthe garden\b") && ("%lastmoved" != "go garden")) then gosub MOVE go garden
     if (matchre("$roomobjs $roomdesc","\btent flap\b") && ("%lastmoved" != "go flap")) then gosub MOVE go flap
     if (matchre("$roomobjs $roomdesc","\blava field\b") && ("%lastmoved" != "go lava field")) then gosub MOVE go lava field
     if (%moved == 0) then goto TRUE_RANDOM
     return
RANDOMWEIGHT:
     var weight $1
     var randomweight
     if $%weight then var randomweight %randomweight|%weight
     if $north%weight then var randomweight %randomweight|north%weight
     if $south%weight then var randomweight %randomweight|south%weight
     eval randomweightcount count("%randomweight", "|")
RANDOMWEIGHT_2:
     if ("%randomweight" == "") then return
     random 1 %randomweightcount
     gosub MOVE %randomweight(%r)
     return
RANDOMNORTH:
     if (($north) && ("%lastmoved" != "south")) then
          {
               gosub MOVE north
               goto RANDOMSOUTH_RETURN
          }
     if (($northeast) && ("%lastmoved" != "southwest")) then
          {
               gosub MOVE northeast
               goto RANDOMSOUTH_RETURN
          }
     if (($northwest) && ("%lastmoved" != "southeast")) then
          {
               gosub MOVE northwest
               return
          }
     if (($west) && ("%lastmoved" != "east")) then
          {
               gosub MOVE west
               goto RANDOMSOUTH_RETURN
          }
     if (($east) && ("%lastmoved" != "west")) then
          {
               gosub MOVE east
               goto RANDOMSOUTH_RETURN
          }
     var lastmoved null
     return
RANDOMSOUTH:
     if (($south) && ("%lastmoved" != "north")) then
          {
               gosub MOVE south
               goto RANDOMSOUTH_RETURN
          }
     if (($southeast) && ("%lastmoved" != "northwest")) then
          {
               gosub MOVE southeast
               goto RANDOMSOUTH_RETURN
          }
     if (($southwest) && ("%lastmoved" != "northeast")) then
          {
               gosub MOVE southwest
               goto RANDOMSOUTH_RETURN
          }
     if (($east) && ("%lastmoved" != "west")) then
          {
               gosub MOVE east
               goto RANDOMSOUTH_RETURN
          }
     if (($west) && ("%lastmoved" != "east")) then
          {
               gosub MOVE west
               goto RANDOMSOUTH_RETURN
          }
     var lastmoved null
RANDOMSOUTH_RETURN:
     return
###########################################################
STAND:
     delay 0.0001
     var LOCATION STAND_1
     STAND_1:
     matchre WAIT ^\.\.\.wait|^Sorry,
     matchre WAIT ^.?Roundtime\:?
     matchre WAIT ^The weight of all your possessions prevents you from standing\.
     matchre WAIT ^You are overburdened and cannot manage to stand\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre STAND_RETURN ^You stand (?:back )?up\.
     matchre STAND_RETURN ^You stand up in the water
     matchre STAND_RETURN ^You are already standing\.
     send stand
     matchwait
STAND_RETURN:
     pause 0.1
     if (!$standing) then goto STAND
     return
###########################################################
STAND_RET:
     pause 0.1
     put stand
     pause 0.5
RETREAT_PAUSE:
     pause
RETREAT:
     var retreatLoop 0
1RETREAT:
     delay 0.00001
     math retreatLoop add 1
     var LOCATION RETREAT
     if (%retreatLoop > 5) then goto RETREAT_RETURN
     if ($standing == 0) then gosub STAND
     matchre RETREAT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre WAIT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre RETREAT ^You stop advancing
     matchre 2RETREAT ^You retreat back to pole range\.
     matchre 2RETREAT ^You sneak back out
     matchre STAND_RET ^You must stand first\.
     matchre RETURN ^You retreat from combat\.
     matchre RETURN ^You are already as far away as you can get\!
     matchre RETURN ^You stop
     matchre 1RETREAT ^You try to
     matchre 1RETREAT revealing your hiding place\!
     put retreat
     matchwait 20
     put #echo >Log Crimson *** MISSING MATCH IN RETREAT! (%scriptname.cmd) ***
     put #log $datetime MISSING MATCH IN RETREAT (%scriptname.cmd)
2RETREAT:
     delay 0.00001
     var LOCATION 2RETREAT
     math retreatLoop add 1
     if ($standing == 0) then gosub STAND
     if (%retreatLoop > 6) then goto RETREAT_RETURN
     matchre 2RETREAT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre WAIT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre RETURN ^You stop advancing
     matchre RETURN ^You retreat from combat\.
     matchre RETURN ^You retreat back to pole range\.
     matchre RETURN ^You sneak back out
     matchre RETURN ^You are already as far away as you can get\!
     matchre RETURN ^You stop
     matchre 2RETREAT ^You try to
     matchre 2RETREAT revealing your hiding place\!
     put retreat
     matchwait 20
     put #echo >Log Crimson *** MISSING MATCH IN RETREAT! (%scriptname.cmd) ***
     put #log $datetime MISSING MATCH IN RETREAT (%scriptname.cmd)
     return
RETREAT_RETURN:
     pause 0.001
     return
RETREAT_FLEE:
     var retreatloop 0
RETREAT_FLEE_1:
     var LOCATION RETREAT_FLEE_1
     math retreatloop add 1
     pause 0.01
     pause 0.1
     if ($standing == 0) then gosub STAND
     if (%retreatloop > 6) then goto FLEE_NOW
     matchre RETREAT_FLEE_1 ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre WAIT ^\.\.\.wait|^Sorry,|^Please wait\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre RETREAT_FLEE_1 ^You stop advancing
     matchre RETREAT_FLEE_1 ^You retreat back to pole range\.
     matchre RETREAT_FLEE_1 ^You sneak back out
     matchre RETREAT_FLEE_1 ^You must stand first\.
     matchre RETREAT_FLEE_1 ^You stop
     matchre RETREAT_FLEE_1 ^You try to
     matchre RETREAT_FLEE_1 revealing your hiding place\!
     matchre RETURN ^You retreat from combat\.
     matchre RETURN ^You are already as far away as you can get\!
     put retreat
     matchwait 20
     put #echo >Log Crimson *** MISSING MATCH IN RETREAT_FLEE_1! (%scriptname.cmd) ***
     put #log $datetime MISSING MATCH IN RETREAT_FLEE_1 (%scriptname.cmd)
FLEE_NOW:
     pause 0.1
     if ($standing == 0) then gosub STAND
     pause 0.001
     matchre RETURN ^Obvious|^.?Roundtime\:?|^A master|^Your?
     put flee
     matchwait 5
     return
UNHIDE:
     delay 0.00001
     if ($standing == 0) then gosub STAND
     if ($hidden == 0) then return
     UNHIDE_1:
     pause 0.0001
     matchre UNHIDE ^\.\.\.wait|^Sorry,|^You are still stunned\.
     matchre STUNNED ^You are still stunned
     matchre WEBBED ^You can't do that while entangled in a web
     matchre IMMOBILE ^You don't seem to be able to move to do that
     matchre RETURN ^But you are not hidden\!
     matchre RETURN ^You come out of hiding\.
     matchre RETURN ^Please rephrase that command\.|^I could not find|^Perhaps you should|^I don't|^Weirdly,
     matchre RETURN (You'?r?e?|As|With) (?:accept|add|adjust|allow|already|are|aren't|ask|attach|attempt|.+ to|.+ fan|bash|begin|bend|blow|breathe|briefly|bundle|cannot|can't|chop|circle|close|corruption|count|combine|come|carefully|dance|decide|dodge|don't|drum|draw|effortlessly|gracefully|deftly|desire|detach|drop|drape|exhale|fade|fail|fall|fake|feel(?! fully rested)|feint|fill|find|filter|form|fumble|gesture|gingerly|get|glance|grab|hand|hang|have|icesteel|insert|kiss|kneel|knock|leap|lean|let|lose|lift|loosen|lob|load|move|must|mind|not|now|need|offer|open|parry|place|pick|push|pout|pour|put|pull|press|quietly|quickly|raise|read|reach|ready|realize|recall|remain|release|remove|retreat|reverently|roll|rub|scan|search|secure|sense|set|sheathe|shield|shouldn't|shove|silently|sit|slide|sling|slip|slowly|spin|spread|sprinkle|stop|strap|struggle|swiftly|swing|switch|tap|take|the|though|tie|tilt|toss|trace|try|tug|turn|twist|unload|untie|vigorously|wave|wear|weave|whisper|will|wink|wring|work|yank|you|zills) .*(?:\.|\!|\?)?
     send unhide
     matchwait 5
     return
### NO VALID DESTINATION SET OR FOUND ERROR
NODESTINATION:
  echo ---------------------------------------------------------------------------------------------------------
  echo ## *** TRAVEL ERROR! ***
  echo ## Either you did not enter a destination
  echo ## Or your destination is not recognized.  Please try again!
  echo ##
  echo ## SYNTAX IS:
  echo ## .travel CITYNAME or .travel CITYNAME ROOMNUMBER/LABEL
  echo ##
  echo ## EXAMPLES:
  echo ## .travel cross - Travel to Crossing
  echo ## .travel cross 144 - Travel to crossing THEN move to room 144
  echo ## .travel cross teller - Travel to Crossing THEN move to bank teller
  echo ##
  echo ## Valid Destinations are:               ##
  echo -------------------------------------------
  echo ## Zoluren:
  echo ## Crossing | Arthe Dale | West Gate     ##
  echo ## Tiger Clan | Wolf Clan | Dokt         ##
  echo ## Knife Clan | Kaerna | Stone Clan      ##
  echo ## Caravansary | Dirge | Ushnish         ##
  echo ## Sorrow's | Beisswurms | Misenseor     ##
  echo ## Leucros | Vipers | Malodorous Buccas  ##
  echo ## Alfren's Ferry | Leth Deriel          ##
  echo ## Ilaya Taipa  |  Acenemacra            ##
  echo -------------------------------------------
  echo ## Therengia:
  echo ## Riverhaven | Rossmans | Langenfirth   ##
  echo ## El'Bains | Therenborough | Rakash     ##
  echo ## Zaulfung |  Throne City  | Fornsted   ##
  echo ## Kerleor | Hvaral | Haizen | Oasis     ##
  echo ## Yeehar  | Muspar'i                    ##
  echo -------------------------------------------
  echo ## Ilithi:
  echo ## Shard | Horse Clan | Fayrin's Rest    ##
  echo ## Steelclaw Clan | Spire |Corik's Wall  ##
  echo ## Ylono | Granite Gargoyles | Gondola   ##
  echo ## Bone Wolves | Germishdin | Fang Cove  ##
  echo ## Wyvern Mountain                       ##
  echo -------------------------------------------
  echo ## Forfedhdar:
  echo ## Raven's Point | Ain Ghazal| Outer Hib ##
  echo ## Inner Hib | Hibarnhvidar |Boar Clan   ##
  echo -------------------------------------------
  echo ## Qi:
  echo ## Aesry Surlaenis'a | Ratha | M'riss    ##
  echo ## Mer'Kresh | Hara'jaal (TF ONLY)       ##
  echo ## Taisgath                              ##
  echo -------------------------------------------
  echo -------------------------------------------
  echo ## SPECIAL:
  echo ## YEET (TOP SECRET - DO NOT USE :P)     ##
  echo ## *UNLESS YOU LIKE HARSH SURPRISES ;)   ##
  echo -------------------------------------------
  exit
#### CATCH AND RETRY SUBS
WAIT:
     delay 0.0001
     pause 0.1
     if (!$standing) then gosub STAND
     goto %LOCATION
WEBBED:
     delay 0.0001
     if ($webbed) then waiteval (!$webbed)
     if (!$standing) then gosub STAND
     goto %LOCATION
IMMOBILE:
     delay 0.0001
     if contains("$prompt" , "I") then pause 20
     if (!$standing) then gosub STAND
     goto %LOCATION
STUNNED:
     delay 0.0001
     if ($stunned) then waiteval (!$stunned)
     if (!$standing) then gosub STAND
     goto %LOCATION
CALMED:
     delay 5
     if ($stunned) then waiteval (!$stunned)
     if (!$standing) then gosub STAND
     goto %LOCATION
#### RETURNS
RETURN_CLEAR:
     delay 0.0001
     put #queue clear
     return
RETURN:
     delay 0.0001
     return
