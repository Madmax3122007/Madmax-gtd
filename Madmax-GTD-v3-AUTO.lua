-- ==============================================
-- MADMAX | GTD TRADE VALUE CALCULATOR v3 (AUTO VALUE + AUTO WIN/LOSE)
-- Values: Game.Guide (Dec 8, 2026) | refreshed values + 3 new priced units
-- Demand/Status: only shown where Game.Guide provides it ("?" = wala sa list)
-- Calculator: pwede ilang copies per unit (qty)
-- ==============================================
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- {Name, Value, Demand, Status, NA}
local UnitList = {
    {"Hypnotus",3650,"Medium","Unstable"},{"Luminalily",1550,"High","Unstable"},{"Terrawood",1100,"Medium","Unstable"},
    {"Gold Infectia",332500,"Low","Overpaid"},{"Gold Chicken Coop",212500,"Low","Unstable"},{"Witchleaf",160000,"Medium","Overpaid"},
    {"Silver Infectia",132500,"Medium","Unstable"},{"Rainbow Golem",77350,"Very Low","Unstable"},{"Grim Gardener",71850,"Very High","Unstable"},
    {"Bronze Infectia",56500,"Medium","Unstable"},{"Gold Axolotl Hideout",48500,"Very Low","Unstable"},{"Gold Astraflora",41350,"Very Low","Unstable"},
    {"Infectia",38000,"Very High","Unstable"},{"Silver Chicken Coop",36250,"Low","Unstable"},{"Silver Astraflora",34750,"Very Low","Unstable"},
    {"Gold Confusiflora",33000,"Low","Unstable"},{"Golem Gift",30000,"Low","-"},{"Prismleaf",28250,"Medium","Unstable"},
    {"Gold Starbud",26000,"Low","Unstable"},{"Gold Bunny Burrow",24700,"Low","Unstable"},{"Bubble Blossom",21300,"Low","Dropping"},
    {"Soulshard Stem",21200,"Very High","Overpaid"},{"Gold Confusion Plant",19750,"Very Low","Unstable"},{"Holographic Clover",20250,"High","Overpaid"},
    {"Silver Bunny Burrow",16950,"Low","Unstable"},{"Champions Bee Stinger",16500,"Very Low","Unstable"},{"Transfiguration Flower",18400,"Very High","Rising"},
    {"Gold Frost Golem",16050,"Very Low","Unstable"},{"Gold Frankensprout",16050,"Very Low","Unstable"},{"Festive Garden Bell",17900,"High","Overpaid"},
    {"Bunny Burrow",15800,"High","Rising"},{"Budyguards",15300,"High","Rising"},{"Corrupted Stem",12850,"Medium","Unstable"},
    {"Silver Frost Golem",12750,"Very Low","Unstable"},{"Bronze Chicken Coop",12050,"Low","Unstable"},{"Gold Regeneration Flower",12000,"Low","Unstable"},
    {"Subzero Stem",11650,"High","Unstable"},{"Bronze Astraflora",11500,"Very Low","Unstable"},{"Sorcerer's Stem",10800,"High","Unstable"},
    {"Gold Spider Lily",10325,"Very Low","Unstable"},{"Gold Voltshade",9500,"Low","Unstable"},{"Gold Big Mushroom",9500,"Very Low","Unstable"},
    {"Teslaflora",9200,"High","Unstable"},{"Bronze Frost Golem",9100,"Very Low","Unstable"},{"Gold Shockroot",8750,"Low","Unstable"},
    {"Masters Banana Peel",8500,"Very Low","Unstable"},{"Garden Dragon Keep",7950,"Very High","Unstable"},{"Snowman",7600,"Medium","Rising"},
    {"Fire Dragon",7400,"Very Low","Unstable"},{"Gold Rafflesia",7400,"Very Low","Unstable"},{"Watering Can",7900,"High","Rising"},
    {"Chomp Man",7200,"Medium","Unstable"},{"Chicken Coop",7550,"High","Rising"},{"Silver Voltshade",7030,"Medium","Unstable"},
    {"Gold Bloodvine",6850,"Very Low","Unstable"},{"Egg Plantinum",6550,"High","Unstable"},{"Bronze Frankensprout",6000,"Very Low","Unstable"},
    {"Blossom Barrage",6300,"High","Rising"},{"100K Seeds Gift",5700,"Very Low","Stable"},{"Silver Big Mushroom",5450,"Low","Unstable"},
    {"Winterray Flower",5150,"Medium","Unstable"},{"Gold Golem",5000},{"Silver Spider Lily",5000},
    {"Silver Bloodvine",4760},{"Silver Starbud",4700},{"Gingerbread Seedmill",4600},
    {"Egg Basketstem",4650},{"Rainbow Confusion Plant",4800},{"Electric Beetroot",6450,"Very High","Overpaid"},
    {"Silver Rafflesia",4320},{"Bronze Regeneration Flower",4270},{"Hypnogaze Stem",4250},
    {"Bronze Confusiflora",4240},{"Sea Dragon",4000},{"Shockolateflora",3800},
    {"Cornucopia",3750},{"Parasite Plant",3600},{"Nullshade",3500},
    {"Silver Confusiflora",3450},{"Grapes",3400},{"Gold Fortunaflora",3400},
    {"x2 Fertilizer",3250},{"Overlord Stem",3150},{"Confusiflora",3150},
    {"Earth Dragon",3100},{"Candycane Supernova",3100},{"Timekeeper",3900},
    {"Strongest Punch Potato",3000},{"x2 Candy Corn Gift",3000},{"Black Clover",2850},
    {"x2 Seeds Gift",2800},{"Blinkbloom",2750},{"Ghost Shroom",2750},
    {"Bronze Venus Flytrap",2600},{"Shockfrost Sprout",2550},{"Bronze Big Mushroom",2500},
    {"Gold Budstrike",2500},{"x2 Candy Gift 2026",2350},{"50K Seeds Gift",2350},
    {"Gold Fisherman",2230},{"Bronze Voltshade",2200},{"Bronze Rafflesia",2150},
    {"Sandbox Mode",2150},{"1st Bloomday Cake",2150},{"x3 Game Speed Gift",2150},
    {"Bronze Spider Lily",2100},{"Turkey Hut",2100},{"Electrosprout",2050},
    {"Diamond Nightshade",2050},{"Silver Golem",2050},{"Oracle Bloom",2050},
    {"Bouncing Shroom",2000},{"Lucky Clover",2000},{"Stickpetal",1950},
    {"Pushpetal",2350},{"Auto Collect Seeds Gift",1800},{"Dual Bellflower",1800},
    {"Bronze Bloodvine",1800},{"Clusterplant",1800},{"VIP Gift",1750},
    {"Chronorchid",1700},{"Festive Glowthorn",1650},{"Rose Royale",1550},
    {"Sprinklord",1550},{"Beehive",1450},{"Luckseer",1450},
    {"Bird Fountain",1450},{"Silkshade",1450},{"Triangrove",1450},
    {"Regeneration Flower",1400},{"Bouncebloom",1350},{"Skeleton Flytrap",1300},
    {"Bronze Golem",1300},{"Rageroot",1300},{"Star Fruit",1300},
    {"Mirror Bloom",1250,"Medium","Unstable"},{"Festive Bulbpetal",1250},{"Treasure Trap",1200},
    {"Spellstem",1200},{"Bunny Mech",1150},{"Confusion Plant",1150},
    {"Shockshroom",1100},{"Big Mushroom",1050},{"Ice Dragon",1050},
    {"Petriflora",1050},{"Graviflora",1000},{"Frost Golem",1000},
    {"x2 Lucky Blocks",985},{"Ghost Lily",950},{"Mortarfern",950},
    {"x2 Golden Tickets Gift",950},{"Seedmill",925},{"Astraflora",910},
    {"Lucky Riftroot",900},{"Bronze Starbud",875},{"Gold Egg Petaladox",870},
    {"Scopeleaf",835},{"Sentry Stem",830},{"Lucky Block Clover",825},
    {"Starbud",820},{"Distortion Flower",810},{"Silver Budstrike",785},
    {"Silver Fortunaflora",750},{"Tremor Tree",750},{"Voidanium",730},
    {"Frankensprout",720},{"Viridian Branch",950},{"Signal Stem",710},
    {"Gold Feastflower",690},{"Silver Feastflower",680},{"Auto Trait Roll",675},
    {"x2 Easter Eggs",673},{"Rosebeam",800},{"Volcaflora",670},
    {"Bee Stinger",650},{"Gold Fungal Barrage",640},{"Gold Echosonic Bloom",630},
    {"Bronze Budstrike",630},{"Rainbow Bloodvine",620},{"Drainroot",615},
    {"Beamstalk",615},{"Sightstalk",600},{"Ampliflora",590},
    {"Limeleaf",585,"Low","Unstable"},{"Medusa Flower",585},{"Lava Golem",580},
    {"Slay Stem",575},{"Shadestool",575},{"Dual Blasterbud",570},
    {"Carrotastrophe",570},{"Fireflies",560},{"Iced Prismflower",560},
    {"Voltshade",550},{"Shufflecap",545},{"Mudmauler",540},
    {"Banana Peel",535},{"Surge Root",525},{"Auranji",700},
    {"Frostshade",520},{"Hydrobloom Cannon",510},{"Mango Cluster",500},
    {"Squid Plant",495},{"Stringshade",495},{"Dynosprout",490},
    {"x2 Presents",485},{"Hellroot",485},{"Axolotl Hideout",485},
    {"Aethervine",480},{"Inversia",475},{"Butterfly Hut",475},
    {"Silver Echosonic Bloom",470},{"Sundialstalk",465},{"Shockroot",445},
    {"Dual Stemstorm",445},{"Venus Flytrap",475},{"Floral Overseer",440},
    {"Luckpod",435},{"Gold Chilly Pepper",435},{"Powerstem",435},
    {"Lullabloom",430},{"Bloomnova",385},{"Sunfire Blossom",425},
    {"Feastflower",420},{"x2 Space Gems",420},{"Dream Petal",420},
    {"Egg Petaladox",410},{"Super Sprout",400},{"Astral Blossom",400},
    {"Gold Gnomeblitz",395},{"Toxileaf",390},{"Coffinroot",390},
    {"Cryolesia",390},{"Stunia",385},{"Snarevine",380},
    {"Silver Egg Petaladox",380},{"Firecore Stem",375},{"Hydranthus",375},
    {"Plasma Stem",375},{"Silver Zapseed",370},{"Garden Fairy Well",370},
    {"Infinity Petal",370},{"Enchanterberries",370},{"Doompetal",365},
    {"Orbarrage Bloom",360},{"Enchanting Rose",360},{"Bronze Echosonic Bloom",355},
    {"Trithorn",355},{"Golem",350},{"Snowmobile Shoveler",350},
    {"Bronze Fortunaflora",345},{"Ooga Booga",340},{"Peppermint Supernova",335},
    {"Magnetroot",330},{"Silver Chilly Pepper",315},{"10K Seeds Gift",315},
    {"Gold RNG Flytrap",315},{"Juggercorn",310},{"Loveburst Bloom",300},
    {"Elemental Bloom",290},{"Rocketroot",290},{"Corn Commander",285},
    {"Dark Shardpetal",280},{"Dreamshroom",275},{"Silver Double Sunflower",275},
    {"Bloominator",700},{"Charm Blossom",270},{"Lava Flower",255},
    {"+1 Equipped Unit Gift",250},{"Gnomebang",245},{"Silver Gnomeblitz",235},
    {"Candycane Bloom",220},{"Rainbow Tomato",210},{"Beaconbud",210},
    {"Seed Mech",210},{"Shroom Overlord",200},{"Ion Iris",200},
    {"Gemspire",200},{"Inferno Bloom",195},{"Deathesia",195},
    {"Bronze Double Sunflower",195},{"Rooted Excalibur",180},{"Iris of Thorns",180},
    {"Gold Boomberries",175},{"Octoshroom",170},{"Multisawflower",170},
    {"Fortunaflora",160},{"Nightspire",540},{"Gold Galactic Shroom",155},
    {"Laser Lily",155},{"Bronze Chilly Pepper",155},{"Stun Flower",155},
    {"5K Seeds Gift",155},{"Bronze Gnomeblitz",155},{"Eggsnare Sprout",150},
    {"Icebuds",150},{"Gnomatic Saw",150},{"Plant In The Box",150},
    {"Silver RNG Flytrap",150},{"Budstrike",150},{"Corn",145},
    {"Garden Wizard",142},{"Obsidian Rose",140},{"Eggfectious Vine",140},
    {"Fungal Barrage",140},{"Blazewood",425},{"Grave Crawler",135},
    {"Tridenthra",135},{"Gold Lawnmower",130},{"Bloomscope",118},
    {"Ashroom",115},{"Solarian Bloom",115},{"Eggbeam Stem",115},
    {"Rafflesia",112},{"Bonsai Tree",110},{"Toxic Mushroom",110},
    {"Bloodvine",110},{"Stretch Plant",110},{"Echosonic Bloom",110},
    {"Silver Boomberries",110},{"Splitjaw Flytrap",110},{"Garden Alien",105},
    {"Kaboom Shroom",100},{"Rainbow Pyropetal",100},{"Glass Cursed Fruit",100},
    {"Petalray",85},{"Toxibud",82.5},{"2.5K Seeds Gift",80},
    {"Silver Galactic Shroom",80},{"Bronze RNG Flytrap",80},{"Maze Creeper",75},
    {"Galaxiflora",72},{"Celestial Stem",66},{"Snowblossom",65},
    {"Glass Snowspore",65},{"Dashroom",65},{"Spiritwood",60},
    {"Bronze Boomberries",55},{"Silver Fisherman",45},{"Bronze Galactic Shroom",45},
    {"Silver Lawnmower",40},{"Shiny Lump Of Coal",40},{"1K Seeds Gift",30},
    {"Nightshade",27.5},{"Mummified Pepper",25},{"500 Seeds Gift",25},
    {"Bronze Fisherman",25},{"Glass Sunflower",22.5},{"Glass Lawnmower",22.5},
    {"Glass Double Sunflower",20},{"Glass Blueberries",20},{"Bronze Lawnmower",20},
    {"Glass Bamboo",17.5},{"Zapseed",15},{"Gold Double Sunflower",15},
    {"Repair Worker",15},{"Glass Bubble Plant",15},{"Tiki Tower",15},
    {"Sporefang",8},{"Fan Flower",7.5},{"Stunflower",7.5},
    {"Quantum Stalk",7},{"Rainbow Dandelion",5},{"Rainbow Pumpkrawler",5},
    {"Rainbow Chili Pepper",5},{"Rainbow Bamboo",5},{"Spider Lily",5},
    {"Rainbow Baby Carrots",5},{"Atomic Pepper",4},{"Passion Shooter",4},
    {"Rainbow Scarecrow",4},{"Rainbow Pumpkin",4},{"Robo Flower",3.5},
    {"Rangeleaf",3},{"Ballistic Banana",3},{"Pyropetal",3},
    {"Electroleaf",3},{"Extra Unit Storage Gift",2.5},{"Lil Stump",2.5},
    {"Double Sunflower",2.5},{"Gnomeblitz",2},{"Walnut",1.5},
    {"Chilly Pepper",1.5},{"Boomberries",1},{"Laser Plant",0.8},
    {"Lawnmower",0.8},{"Cursed Fruit",0.5},{"Saw O'Lantern",0.5},
    {"Galactic Shroom",0.5},{"Pesticider",0.5},{"Bubble Plant",0.5},
    {"Rosemire",0.4},{"UFO Seedling",0.4},{"Fisherman",0.3},
    {"Speed Sprinkler",0.3},{"Watermelon",0.2},{"Sunflower",0.2},
    {"Peas in a Pod",0.2},{"Plasmaspore",0.2},{"Potshade",0.1},
    {"Blackberries",0.1},{"Blueberries",0.1},{"Echofern",0},
    {"Pomegranate",0},{"Onion",0},{"Pak Choi",0},
    {"Rainbow Dual Blasterbud",0},{"Gnome",0},{"Rainbow Blossom Barrage",0},
    {"Sawflower",0},{"Rose Trap",0},{"Money Tree",0},
    {"Potato",0},{"Rainbow Sawflower",0},{"Farmer",0},
    {"Ghost Pepper",0},{"Pineapple Cannon",0},{"Durian",0},
    {"Palm Tree",0},{"Pumpkin",0},{"Eggplant",0},
    {"Tomato",0},{"Strawberry",0},{"Chili Pepper",0},
    {"Bamboo",0},{"Sonic Boom",0},{"Baby Carrots",0},
    {"Cactus",0},{"Broccoli",0},{"Rainbow Dragon Fruit",0},
    {"Thornzilla",0},{"Fruit Molotov",0},{"Aurabloom",0},
    {"Rainbow Mushroom",0},{"Glass Plasma Petal",0},{"Rainbow Pak Choi",0},
    {"Snowspore",0},{"Rainbow Laser Plant",0},{"100 Seeds Gift",0},
    {"Rainbow Money Tree",0},{"Chocoflower",0},{"Mushroom",0},
    {"Silver Sorcerer's Stem",0,nil,nil,true},{"Silver Venus Flytrap",0,nil,nil,true},{"Silver Frankensprout",0,nil,nil,true},
    {"Silver Earth Dragon",0,nil,nil,true},{"Gold Venus Flytrap",0,nil,nil,true},{"Gold Earth Dragon",0,nil,nil,true},
    {"Glass Thornzilla",0,nil,nil,true},{"Glass Dashroom",0,nil,nil,true},{"Venus Floortrap",0,nil,nil,true},
    {"Aloe Vera",0,nil,nil,true},{"Vines",0,nil,nil,true},{"Drone",0,nil,nil,true},
    {"Garlicopter",0,nil,nil,true},{"Inferno Stump",0,nil,nil,true},{"Scarecrow",0,nil,nil,true},
    {"Grandma",0,nil,nil,true},{"Umbra",0,nil,nil,true},{"Kiwi Cannon",0,nil,nil,true},
    {"Radish",0,nil,nil,true},{"Cherries",0,nil,nil,true},{"Cabbage",0,nil,nil,true},
    {"Dandelion",0,nil,nil,true},{"Lemon Tree",0,nil,nil,true},{"Slapleaf",0,nil,nil,true},
    {"Stemstrike",0,nil,nil,true},{"Dragon Fruit",0,nil,nil,true},{"Boombulb",0,nil,nil,true},
    {"Lumberjack",0,nil,nil,true},{"Garden Fairy",0,nil,nil,true},{"Spikeroot",0,nil,nil,true},
    {"Drillbulb",0,nil,nil,true},{"Applepult",0,nil,nil,true},{"Twilight Pod",0,nil,nil,true},
    {"Slingshot",0,nil,nil,true},{"Rolling Log",0,nil,nil,true},{"Linkberry",0,nil,nil,true},
    {"Stunnion",0,nil,nil,true},{"Caulicannon",0,nil,nil,true},{"Daisy",0,nil,nil,true},
    {"Cherry Blossom",0,nil,nil,true},{"Mushroom Girl",0,nil,nil,true},{"Vine Hair",0,nil,nil,true},
    {"Wysteria",0,nil,nil,true},{"Bamboo Pirate",0,nil,nil,true},{"Gooseberries",0,nil,nil,true},
    {"Fragpetal",0,nil,nil,true},{"Pine Tree",0,nil,nil,true},{"Groundbreaker",0,nil,nil,true},
    {"Skeleflower",0,nil,nil,true},{"Pumpkrawler",0,nil,nil,true},{"Headless",0,nil,nil,true},
    {"Molten Pumpkin",0,nil,nil,true},{"Pumpkrow",0,nil,nil,true},{"Decayroot",0,nil,nil,true},
    {"Dual-Barralled Eyeplant",0,nil,nil,true},{"Plantbuster",0,nil,nil,true},{"Woodsmash",0,nil,nil,true},
    {"Floral Ranger",0,nil,nil,true},{"Gluebulb",0,nil,nil,true},{"Turf Tanker",0,nil,nil,true},
    {"Christmas Tree",0,nil,nil,true},{"Frozen Vinejaw",0,nil,nil,true},{"Rolling Wreath",0,nil,nil,true},
    {"Snowballer",0,nil,nil,true},{"Speed Shoot",0,nil,nil,true},{"Garden Elf Grenadier",0,nil,nil,true},
    {"Holly",0,nil,nil,true},{"Bamboo Barrage",0,nil,nil,true},{"Coconut Cannon",0,nil,nil,true},
    {"Vine Sheriff",0,nil,nil,true},{"Rootclaw",0,nil,nil,true},{"Arc Alienstalk",0,nil,nil,true},
    {"Plasma Petal",0,nil,nil,true},{"Triorbital Root",0,nil,nil,true},{"Cyberstem",0,nil,nil,true},
    {"Cyborg Farmer",0,nil,nil,true},{"Wrecking Cornball",0,nil,nil,true},{"Poisonroot",0,nil,nil,true},
    {"Eggsecutor Gnome",0,nil,nil,true},{"Eggapult Plant",0,nil,nil,true},{"Easter Lily",0,nil,nil,true},
    {"Hoppin' Petal",0,nil,nil,true},{"Hot Cross Bunesia",0,nil,nil,true},{"Chocopuddle Petal",0,nil,nil,true},
    {"Bonk Seaweed",0,nil,nil,true},{"Bubble Coral",0,nil,nil,true},{"Mermaid",0,nil,nil,true},
    {"Inkweed",0,nil,nil,true},{"Luminesia",0,nil,nil,true},{"Bubbloom",0,nil,nil,true},
    {"Bronze Axolotl Hideout",0,nil,nil,true},{"Silver Axolotl Hideout",0,nil,nil,true},{"Glass Inkweed",0,nil,nil,true},
    {"Glass Chili Pepper",0,nil,nil,true},{"Glass Pineapple Cannon",0,nil,nil,true},{"Glass Mushroom",0,nil,nil,true},
    {"Glass Palm Tree",0,nil,nil,true},{"Glass Speed Sprinkler",0,nil,nil,true},{"Bronze Ballistic Banana",0,nil,nil,true},
    {"Magmanana Peel",0,nil,nil,true},{"Pyrocopter Root",0,nil,nil,true},{"Pyropod",0,nil,nil,true},
    {"Ignisia",0,nil,nil,true},{"Lava Leaf",0,nil,nil,true},{"Ember Flower",0,nil,nil,true},
    {"Bronze Volcaflora",0,nil,nil,true},{"Silver Volcaflora",0,nil,nil,true},{"Gold Volcaflora",0,nil,nil,true},
    {"Glass Ember Flower",0,nil,nil,true},{"Jinx Plant",0,nil,nil,true},{"Lucky Latchroot",0,nil,nil,true},
    {"RNG Flytrap",0,nil,nil,true},{"Bronze Lucky Latchroot",0,nil,nil,true},{"Silver Lucky Latchroot",0,nil,nil,true},
    {"Gold Lucky Latchroot",0,nil,nil,true},{"Bronze Jinx Plant",0,nil,nil,true},{"Silver Jinx Plant",0,nil,nil,true},
    {"Gold Jinx Plant",0,nil,nil,true},{"Silver Shockroot",0,nil,nil,true},{"Silver Regeneration Flower",0,nil,nil,true},
    {"Glass Echofern",0,nil,nil,true},{"Gnome Bombardier",0,nil,nil,true},{"Cloudstem",0,nil,nil,true},
    {"Uniscopea",0,nil,nil,true},{"Thornbash",0,nil,nil,true},{"Glass Uniscopea",0,nil,nil,true},
    {"Gold Sorcerer's Stem",0,nil,nil,true},{"Bronze Sorcerer's Stem",0,nil,nil,true},{"Cyclopsia",0,nil,nil,true},
    {"Vitalily",0,nil,nil,true},{"Lanternwood",0,nil,nil,true},{"Skeleton Dragon",0,nil,nil,true},
    {"Draculaflora",0,nil,nil,true},{"Bronze Earth Dragon",0,nil,nil,true},
}

-- ===== STATE =====
local YourItems, TheirItems = {}, {}
local Minimized = false
local FULL_SIZE = UDim2.new(0,320,0,240)
local MIN_SIZE  = UDim2.new(0,320,0,42)
local activeSide = "your"
local MAX_QTY = 999

local DemandColor = {
    ["Very High"]=Color3.fromRGB(60,220,100), ["High"]=Color3.fromRGB(120,220,90),
    ["Medium"]=Color3.fromRGB(240,200,60), ["Low"]=Color3.fromRGB(240,150,60),
    ["Very Low"]=Color3.fromRGB(235,80,80),
}
local StatusColor = {
    ["Rising"]=Color3.fromRGB(60,220,100), ["Stable"]=Color3.fromRGB(90,170,255),
    ["Unstable"]=Color3.fromRGB(240,200,60), ["Overpaid"]=Color3.fromRGB(200,120,255),
    ["Dropping"]=Color3.fromRGB(235,80,80), ["-"]=Color3.fromRGB(170,170,170),
}
local GREY = Color3.fromRGB(150,150,150)

-- ===== HELPERS =====
local function fmt(n)
    n = math.floor(n*10+0.5)/10
    local s = (n == math.floor(n)) and string.format("%d", n) or tostring(n)
    local i, d = s:match("^(%d+)(.*)$")
    if not i then return s end
    local r = i:reverse():gsub("(%d%d%d)","%1,"):reverse()
    if r:sub(1,1) == "," then r = r:sub(2) end
    return r .. d
end
local function corner(ud, r)
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0,r or 10); c.Parent = ud
end
local function mk(cls, props, parent)
    local o = Instance.new(cls)
    for k,v in pairs(props) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end
local function valText(d) return d[5] and "N/A" or fmt(d[2]) end

-- ===== ROOT GUI =====
local ScreenGui = mk("ScreenGui",{Name="Madmax",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PlayerGui)

local Bubble = mk("TextButton",{
    Name="ReopenBubble",Size=UDim2.new(0,46,0,46),Position=UDim2.new(0,14,0.4,0),
    BackgroundColor3=Color3.fromRGB(34,139,64),BorderSizePixel=0,Text="MM",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=16,Visible=false
},ScreenGui)
corner(Bubble,23)

local MainFrame = mk("Frame",{
    Name="Main",Size=FULL_SIZE,Position=UDim2.new(0,14,0.2,0),
    BackgroundColor3=Color3.fromRGB(22,24,22),BorderSizePixel=0,ClipsDescendants=true
},ScreenGui)
corner(MainFrame,12)
mk("UIStroke",{Color=Color3.fromRGB(45,160,80),Thickness=1.5},MainFrame)

-- ===== DRAG BAR =====
local DragFrame = mk("Frame",{Size=UDim2.new(1,0,0,38),BackgroundColor3=Color3.fromRGB(34,139,64),BorderSizePixel=0},MainFrame)
corner(DragFrame,12)
mk("Frame",{Size=UDim2.new(1,0,0,12),Position=UDim2.new(0,0,1,-12),BackgroundColor3=DragFrame.BackgroundColor3,BorderSizePixel=0},DragFrame)

do
    local dragging, dragStart, startPos
    DragFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, dragStart, startPos = true, input.Position, MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    DragFrame.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
        end
    end)
end

mk("TextLabel",{Size=UDim2.new(1,-78,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,
    Text="MADMAX  |  GTD CALC",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,
    TextSize=14,TextXAlignment=Enum.TextXAlignment.Left},DragFrame)

local MinBtn = mk("TextButton",{Size=UDim2.new(0,30,0,26),Position=UDim2.new(1,-66,0,6),
    BackgroundColor3=Color3.fromRGB(50,50,50),Text="_",TextColor3=Color3.new(1,1,1),
    Font=Enum.Font.GothamBold,TextSize=14},DragFrame)
corner(MinBtn,6)

local CloseBtn = mk("TextButton",{Size=UDim2.new(0,30,0,26),Position=UDim2.new(1,-32,0,6),
    BackgroundColor3=Color3.fromRGB(170,30,30),Text="X",TextColor3=Color3.new(1,1,1),
    Font=Enum.Font.GothamBold,TextSize=14},DragFrame)
corner(CloseBtn,6)

CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible=false; Bubble.Visible=true end)
Bubble.MouseButton1Click:Connect(function() MainFrame.Visible=true; Bubble.Visible=false end)
MinBtn.MouseButton1Click:Connect(function() Minimized=not Minimized; MainFrame.Size=Minimized and MIN_SIZE or FULL_SIZE end)

-- ===== TABS =====
local TabBar = mk("Frame",{Size=UDim2.new(1,-16,0,30),Position=UDim2.new(0,8,0,44),BackgroundTransparency=1},MainFrame)
local onC, offC = Color3.fromRGB(45,150,80), Color3.fromRGB(40,40,40)

local Tab1 = mk("TextButton",{Size=UDim2.new(0.5,-2,1,0),BackgroundColor3=onC,Text="UNIT LIST",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12},TabBar)
corner(Tab1,7)

local Tab2 = mk("TextButton",{Size=UDim2.new(0.5,-2,1,0),Position=UDim2.new(0.5,2,0,0),BackgroundColor3=offC,
    Text="TRADE CALC",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12},TabBar)
corner(Tab2,7)

-- ===== UNIT LIST TAB =====
local UnitTab = mk("Frame",{Size=UDim2.new(1,-16,1,-84),Position=UDim2.new(0,8,0,80),BackgroundTransparency=1},MainFrame)

local SearchBar = mk("TextBox",{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(50,50,50),
    PlaceholderText="Search unit...",Text="",TextColor3=Color3.new(1,1,1),
    PlaceholderColor3=Color3.fromRGB(165,165,165),Font=Enum.Font.Gotham,TextSize=13,ClearTextOnFocus=false},UnitTab)
corner(SearchBar,7)
mk("UIPadding",{PaddingLeft=UDim.new(0,8)},SearchBar)

local UnitScroll = mk("ScrollingFrame",{Size=UDim2.new(1,0,1,-56),Position=UDim2.new(0,0,0,34),
    BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,
    AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0)},UnitTab)
mk("UIListLayout",{Padding=UDim.new(0,3)},UnitScroll)

local CountLabel = mk("TextLabel",{Size=UDim2.new(1,0,0,18),Position=UDim2.new(0,0,1,-18),BackgroundTransparency=1,
    Text="",TextColor3=GREY,Font=Enum.Font.Gotham,TextSize=11},UnitTab)

-- build rows ONCE (mabilis mag-search, toggle lang ng Visible)
local UnitRows = {}
for idx, d in ipairs(UnitList) do
    local row = mk("Frame",{Size=UDim2.new(1,0,0,36),BackgroundColor3=Color3.fromRGB(52,54,52),
        BorderSizePixel=0,LayoutOrder=idx},UnitScroll)
    corner(row,5)
    mk("TextLabel",{Size=UDim2.new(0.62,0,0,18),Position=UDim2.new(0,6,0,1),BackgroundTransparency=1,
        Text=d[1],TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},row)
    mk("TextLabel",{Size=UDim2.new(0.38,-8,0,18),Position=UDim2.new(0.62,0,0,1),BackgroundTransparency=1,
        Text=valText(d),TextColor3=Color3.fromRGB(255,225,120),Font=Enum.Font.GothamBold,TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Right},row)
    local dem, st = d[3], d[4]
    mk("TextLabel",{Size=UDim2.new(0.5,0,0,14),Position=UDim2.new(0,6,0,19),BackgroundTransparency=1,
        Text="Demand: "..(dem or "?"),TextColor3=DemandColor[dem] or GREY,Font=Enum.Font.Gotham,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Left},row)
    mk("TextLabel",{Size=UDim2.new(0.5,-6,0,14),Position=UDim2.new(0.5,0,0,19),BackgroundTransparency=1,
        Text="Status: "..(st or "?"),TextColor3=StatusColor[st] or GREY,Font=Enum.Font.Gotham,TextSize=10,
        TextXAlignment=Enum.TextXAlignment.Right},row)
    UnitRows[idx] = {row=row, key=string.lower(d[1])}
end

local function RefreshUnitList(query)
    query = string.lower(query or "")
    local n = 0
    for _, r in ipairs(UnitRows) do
        local show = (query=="" or string.find(r.key, query, 1, true) ~= nil)
        r.row.Visible = show
        if show then n = n + 1 end
    end
    CountLabel.Text = n.." / "..#UnitList.." units"
end
SearchBar:GetPropertyChangedSignal("Text"):Connect(function() RefreshUnitList(SearchBar.Text) end)

-- ===== TRADE CALC TAB =====
local CalcTab = mk("Frame",{Size=UDim2.new(1,-16,1,-84),Position=UDim2.new(0,8,0,80),
    BackgroundTransparency=1,Visible=false},MainFrame)

local SideBar = mk("Frame",{Size=UDim2.new(1,0,0,26),BackgroundTransparency=1},CalcTab)

local YourBtn = mk("TextButton",{Size=UDim2.new(0.5,-2,1,0),BackgroundColor3=onC,Text="YOUR SIDE",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11},SideBar)
corner(YourBtn,6)

local TheirBtn = mk("TextButton",{Size=UDim2.new(0.5,-2,1,0),Position=UDim2.new(0.5,2,0,0),
    BackgroundColor3=offC,Text="THEIR SIDE",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11},SideBar)
corner(TheirBtn,6)

local CalcSearch = mk("TextBox",{Size=UDim2.new(1,-30,0,28),Position=UDim2.new(0,0,0,30),
    BackgroundColor3=Color3.fromRGB(50,50,50),PlaceholderText="Search to add unit...",Text="",
    TextColor3=Color3.new(1,1,1),PlaceholderColor3=Color3.fromRGB(165,165,165),
    Font=Enum.Font.Gotham,TextSize=12,ClearTextOnFocus=false},CalcTab)
corner(CalcSearch,7)
mk("UIPadding",{PaddingLeft=UDim.new(0,8)},CalcSearch)

local ClearBtn = mk("TextButton",{Size=UDim2.new(0,26,0,28),Position=UDim2.new(1,-26,0,30),ZIndex=3,
    BackgroundColor3=Color3.fromRGB(170,30,30),BorderSizePixel=0,Text="C",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11},CalcTab)
corner(ClearBtn,5)

local AddedScroll = mk("ScrollingFrame",{Size=UDim2.new(1,0,1,-114),Position=UDim2.new(0,0,0,62),
    BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,
    CanvasSize=UDim2.new(0,0,0,0)},CalcTab)
mk("UIListLayout",{Padding=UDim.new(0,3)},AddedScroll)

-- search results dropdown (nasa ibabaw ng added list)
local CalcScroll = mk("ScrollingFrame",{Size=UDim2.new(1,0,0,130),Position=UDim2.new(0,0,0,60),ZIndex=10,
    BackgroundColor3=Color3.fromRGB(30,32,30),BorderSizePixel=0,ScrollBarThickness=4,
    AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Visible=false},CalcTab)
corner(CalcScroll,6)
mk("UIListLayout",{Padding=UDim.new(0,2)},CalcScroll)

local SideTotal = mk("TextLabel",{Size=UDim2.new(1,0,0,24),Position=UDim2.new(0,0,1,-50),
    BackgroundColor3=Color3.fromRGB(34,139,64),BorderSizePixel=0,Text="YOUR TOTAL: 0",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12},CalcTab)
corner(SideTotal,6)

local ResultBanner = mk("TextLabel",{Size=UDim2.new(1,0,0,24),Position=UDim2.new(0,0,1,-24),
    BackgroundColor3=Color3.fromRGB(60,60,60),BorderSizePixel=0,Text="YOU: 0   THEM: 0   FAIR",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11},CalcTab)
corner(ResultBanner,6)

-- ===== LOGIC =====
local function getList(side) return side=="your" and YourItems or TheirItems end
local function sumList(list)
    local t=0
    for _,it in ipairs(list) do t = t + it.Value * it.Qty end
    return t
end

local RefreshAdded -- forward

local function updateBanner()
    local y,t = sumList(YourItems), sumList(TheirItems)
    local d = y-t
    local v, col
    if math.abs(d) < 0.05 then v, col = "FAIR", Color3.fromRGB(60,60,60)
    elseif d>0 then v, col = "YOU LOSE "..fmt(d), Color3.fromRGB(150,40,40)
    else v, col = "YOU WIN "..fmt(-d), Color3.fromRGB(34,139,64) end
    ResultBanner.Text = "YOU: "..fmt(y).."   THEM: "..fmt(t).."   "..v
    ResultBanner.BackgroundColor3 = col
end

local function addUnit(d, qty)
    local list = getList(activeSide)
    for _, it in ipairs(list) do
        if it.Name == d[1] then
            it.Qty = math.min(MAX_QTY, it.Qty + (qty or 1))
            return
        end
    end
    table.insert(list, {Name=d[1], Value=d[2], NA=d[5], Qty=math.min(MAX_QTY, qty or 1)})
end

RefreshAdded = function()
    for _,v in ipairs(AddedScroll:GetChildren()) do if v:IsA("Frame") then v:Destroy() end end
    local list = getList(activeSide)
    for i, item in ipairs(list) do
        local row = mk("Frame",{Size=UDim2.new(1,0,0,40),BackgroundColor3=Color3.fromRGB(65,65,65),
            BorderSizePixel=0,LayoutOrder=i},AddedScroll)
        corner(row,5)
        mk("TextLabel",{Size=UDim2.new(1,-30,0,18),Position=UDim2.new(0,6,0,1),BackgroundTransparency=1,
            Text=item.Name,TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,
            TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},row)
        local sub = mk("TextLabel",{Size=UDim2.new(0.5,0,0,16),Position=UDim2.new(0,6,0,21),BackgroundTransparency=1,
            Text=(item.NA and "N/A" or fmt(item.Value)).." x "..item.Qty.." = "..fmt(item.Value*item.Qty),
            TextColor3=Color3.fromRGB(255,225,120),Font=Enum.Font.Gotham,TextSize=11,
            TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},row)
        -- remove
        local rm = mk("TextButton",{Size=UDim2.new(0,22,0,18),Position=UDim2.new(1,-26,0,2),
            BackgroundColor3=Color3.fromRGB(150,40,40),BorderSizePixel=0,Text="x",
            TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=11},row)
        corner(rm,4)
        rm.MouseButton1Click:Connect(function() table.remove(list,i); RefreshAdded() end)
        -- qty controls:  [-] [ qty ] [+]
        local minus = mk("TextButton",{Size=UDim2.new(0,24,0,20),Position=UDim2.new(1,-118,0,19),
            BackgroundColor3=Color3.fromRGB(90,90,90),BorderSizePixel=0,Text="-",
            TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14},row)
        corner(minus,4)
        local box = mk("TextBox",{Size=UDim2.new(0,44,0,20),Position=UDim2.new(1,-92,0,19),
            BackgroundColor3=Color3.fromRGB(40,40,40),BorderSizePixel=0,Text=tostring(item.Qty),
            TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,ClearTextOnFocus=true},row)
        corner(box,4)
        local plus = mk("TextButton",{Size=UDim2.new(0,24,0,20),Position=UDim2.new(1,-46,0,19),
            BackgroundColor3=Color3.fromRGB(45,150,80),BorderSizePixel=0,Text="+",
            TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14},row)
        corner(plus,4)
        minus.MouseButton1Click:Connect(function()
            if item.Qty <= 1 then table.remove(list,i) else item.Qty = item.Qty - 1 end
            RefreshAdded()
        end)
        plus.MouseButton1Click:Connect(function() item.Qty = math.min(MAX_QTY, item.Qty + 1); RefreshAdded() end)
        box.FocusLost:Connect(function()
            local n = math.floor(tonumber(box.Text) or item.Qty)
            if n <= 0 then table.remove(list,i) else item.Qty = math.min(MAX_QTY, n) end
            RefreshAdded()
        end)
    end
    local units = 0
    for _,it in ipairs(list) do units = units + it.Qty end
    SideTotal.Text = string.upper(activeSide).." ("..units.." units): "..fmt(sumList(list))
    updateBanner()
end

local function RefreshCalcSearch(query)
    for _,v in ipairs(CalcScroll:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    query = string.lower(query or "")
    if query=="" then return end
    local shown = 0
    for _,d in ipairs(UnitList) do
        if string.find(string.lower(d[1]),query,1,true) then
            shown = shown + 1
            if shown > 40 then break end
            local btn = mk("TextButton",{Size=UDim2.new(1,-6,0,24),BackgroundColor3=Color3.fromRGB(58,68,58),
                BorderSizePixel=0,Text="  + "..d[1].."  —  "..valText(d),TextColor3=Color3.new(1,1,1),
                Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,
                TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=11,LayoutOrder=shown},CalcScroll)
            corner(btn,5)
            btn.MouseButton1Click:Connect(function()
                addUnit(d, 1)            -- tap ulit = dagdag ng +1 copy
                RefreshAdded()
            end)
        end
    end
end

CalcSearch:GetPropertyChangedSignal("Text"):Connect(function()
    local q = CalcSearch.Text
    CalcScroll.Visible = (q~="")
    RefreshCalcSearch(q)
end)

local function setSide(side)
    activeSide = side
    YourBtn.BackgroundColor3 = (side=="your") and onC or offC
    TheirBtn.BackgroundColor3 = (side=="their") and onC or offC
    RefreshAdded()
end
YourBtn.MouseButton1Click:Connect(function() setSide("your") end)
TheirBtn.MouseButton1Click:Connect(function() setSide("their") end)
ClearBtn.MouseButton1Click:Connect(function()
    local list=getList(activeSide)
    for i=#list,1,-1 do table.remove(list,i) end
    RefreshAdded()
end)

-- ===== TAB WIRING =====
local function setActiveTab(n)
    UnitTab.Visible=(n==1); CalcTab.Visible=(n==2)
    Tab1.BackgroundColor3=(n==1) and onC or offC
    Tab2.BackgroundColor3=(n==2) and onC or offC
end
Tab1.MouseButton1Click:Connect(function() setActiveTab(1) end)
Tab2.MouseButton1Click:Connect(function() setActiveTab(2) end)

-- ==============================================
-- AUTO VALUE OVERLAY + AUTO WIN/LOSE (v3)
-- Hinahanap lahat ng unit na nakikita sa screen (by name), nilalagyan ng value
-- sa baba, tapos kino-compute kung WIN o LOSE ang trade.
-- YOU = binibigay mo | THEM = binibigay nila
-- ==============================================
do
local AutoGui = mk("ScreenGui",{Name="MadmaxAuto",ResetOnSpawn=false,IgnoreGuiInset=true,
    DisplayOrder=1000,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PlayerGui)

local AUTO = {
    Enabled = true,
    Assign  = false,   -- ON = pindutin ang value tag para itakda YOU / THEM / IGNORE
    Inside  = false,   -- false = value nasa baba ng slot, true = nasa loob ng slot
    -- keywords sa pangalan ng GUI frames para malaman kung kaninong side ang slot
    YourWords  = {"your","mine","self","local"},
    TheirWords = {"their","other","partner","opponent"},
}
local C_YOU  = Color3.fromRGB(130,255,150)
local C_THEM = Color3.fromRGB(255,130,130)
local C_DEF  = Color3.fromRGB(255,225,120)

local ValueByName = {}
for _, d in ipairs(UnitList) do ValueByName[string.lower(d[1])] = d end

local Tracked = {}      -- [slot] = {src, d, qty, tag, side, override}
local flashUntil = 0

-- ===== name matching =====
local function clean(s)
    s = tostring(s or "")
    s = s:gsub("<[^>]->", "")
    s = s:gsub("%s+", " ")
    s = s:gsub("^%s+", ""):gsub("%s+$", "")
    return s
end

local function lookup(raw)
    local s = string.lower(clean(raw))
    if s == "" or #s > 40 then return nil end
    local d = ValueByName[s]
    if d then return d, 1 end
    local n, q = s:match("^(.-)%s*x%s*(%d+)$")          -- "Gold Golem x3"
    if n and ValueByName[n] then return ValueByName[n], tonumber(q) end
    q, n = s:match("^(%d+)%s*x%s*(.+)$")                 -- "3x Gold Golem"
    if n and ValueByName[n] then return ValueByName[n], tonumber(q) end
    return nil
end

local function siblingQty(slot)
    for _, c in ipairs(slot:GetChildren()) do
        if (c:IsA("TextLabel") or c:IsA("TextButton")) and c.Name ~= "MMValue" then
            local q = string.match(c.Text or "", "^%s*[xX]%s*(%d+)%s*$")
            if q then return tonumber(q) end
        end
    end
    return 1
end

local function resolve(src, slot)
    local d, q
    if src:IsA("TextLabel") or src:IsA("TextButton") then
        d, q = lookup(src.Text)
    else
        d, q = lookup(src.Name)
    end
    if d then
        if q == 1 then q = siblingQty(slot) end
        q = math.max(1, math.min(MAX_QTY, q))
    end
    return d, q
end

-- ===== helpers =====
local function isShown(o)
    while o and o ~= PlayerGui do
        if o:IsA("GuiObject") and not o.Visible then return false end
        if o:IsA("ScreenGui") and not o.Enabled then return false end
        o = o.Parent
    end
    return o == PlayerGui
end

local function detectSide(slot)
    local o = slot.Parent
    while o and o ~= PlayerGui do
        local n = string.lower(o.Name)
        for _, w in ipairs(AUTO.TheirWords) do
            if string.find(n, w, 1, true) then return "their" end
        end
        for _, w in ipairs(AUTO.YourWords) do
            if string.find(n, w, 1, true) then return "your" end
        end
        o = o.Parent
    end
    return nil
end

-- ===== tag (value text sa baba ng unit) =====
local function attach(slot, src, d)
    local info = Tracked[slot]
    if info then info.src = src; return end
    local tag = mk("TextButton",{Name="MMValue",Size=UDim2.new(1,0,0,14),
        Position=UDim2.new(0,0,1,0),BackgroundColor3=Color3.fromRGB(20,20,20),
        BackgroundTransparency=0.2,BorderSizePixel=0,AutoButtonColor=false,Active=false,
        Text="",TextColor3=C_DEF,Font=Enum.Font.GothamBold,TextSize=11,TextScaled=true,
        ZIndex=100},slot)
    mk("UITextSizeConstraint",{MaxTextSize=12,MinTextSize=6},tag)
    info = {src=src, d=d, qty=1, tag=tag}
    Tracked[slot] = info
    tag.MouseButton1Click:Connect(function()
        if not AUTO.Assign then return end
        local o = info.override
        if o == nil then info.override = "your"
        elseif o == "your" then info.override = "their"
        elseif o == "their" then info.override = "none"
        else info.override = nil end
    end)
end

local function consider(inst)
    if not inst:IsA("GuiObject") then return end
    if inst.Name == "MMValue" then return end
    local d, slot
    if inst:IsA("TextLabel") or inst:IsA("TextButton") then
        d = lookup(inst.Text)
        if d then
            local p = inst.Parent
            slot = (p and p:IsA("GuiObject")) and p or inst
        end
    elseif inst:IsA("Frame") or inst:IsA("ImageLabel") or inst:IsA("ImageButton") or inst:IsA("ViewportFrame") then
        d = lookup(inst.Name)
        slot = inst
    end
    if not d or not slot then return end
    if inst:IsDescendantOf(ScreenGui) or inst:IsDescendantOf(AutoGui) then return end
    attach(slot, inst, d)
end

local function scan()
    for _, inst in ipairs(PlayerGui:GetDescendants()) do consider(inst) end
end

-- ===== compute =====
local function recompute()
    local y, t, ny, nt, na, count = 0, 0, 0, 0, 0, 0
    for slot, info in pairs(Tracked) do
        local gone = (not slot.Parent) or (not info.src.Parent)
        local d, q
        if not gone then d, q = resolve(info.src, slot) end
        if gone or not d then
            if info.tag then info.tag:Destroy() end
            Tracked[slot] = nil
        else
            info.d, info.qty = d, q
            local side = info.override or detectSide(slot)
            info.side = side
            local tag = info.tag
            tag.Visible = AUTO.Enabled
            tag.Active = AUTO.Assign
            tag.Position = AUTO.Inside and UDim2.new(0,0,1,-14) or UDim2.new(0,0,1,0)
            local mark = (side=="your" and "[Y] ") or (side=="their" and "[T] ") or (side=="none" and "[x] ") or ""
            local val = d[5] and "N/A" or fmt(d[2]*q)
            tag.Text = mark..val..((q > 1) and (" x"..q) or "")
            tag.TextColor3 = (side=="your" and C_YOU) or (side=="their" and C_THEM) or C_DEF
            if AUTO.Enabled and isShown(slot) then
                count = count + 1
                if side == "your" or side == "their" then
                    if d[5] then na = na + 1 end
                    local v = d[2] * q
                    if side == "your" then y = y + v; ny = ny + q
                    else t = t + v; nt = nt + q end
                end
            end
        end
    end
    return y, t, ny, nt, na, count
end

-- ===== BAR (result banner) =====
local Bar = mk("Frame",{Name="MMAutoBar",AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,6),
    Size=UDim2.new(0,330,0,56),BackgroundColor3=Color3.fromRGB(25,25,25),BackgroundTransparency=0.1,
    BorderSizePixel=0},AutoGui)
corner(Bar,8)
local BarText = mk("TextLabel",{Size=UDim2.new(1,-8,0,28),Position=UDim2.new(0,4,0,3),
    BackgroundColor3=Color3.fromRGB(60,60,60),BorderSizePixel=0,Text="AUTO: scanning...",
    TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=10,TextWrapped=true},Bar)
corner(BarText,6)

local function barBtn(i, txt)
    local b = mk("TextButton",{Size=UDim2.new(0.25,-5,0,20),Position=UDim2.new((i-1)*0.25,4,0,33),
        BackgroundColor3=onC,BorderSizePixel=0,Text=txt,TextColor3=Color3.new(1,1,1),
        Font=Enum.Font.GothamBold,TextSize=10},Bar)
    corner(b,5)
    return b
end
local BtnAuto   = barBtn(1,"AUTO: ON")
local BtnAssign = barBtn(2,"ASSIGN: OFF"); BtnAssign.BackgroundColor3 = offC
local BtnPos    = barBtn(3,"POS: BELOW")
local BtnDump   = barBtn(4,"DUMP");        BtnDump.BackgroundColor3 = Color3.fromRGB(60,90,170)

local function updateBar(y, t, ny, nt, na, count)
    if os.clock() < flashUntil then return end
    if not AUTO.Enabled then
        BarText.Text = "AUTO OFF"; BarText.BackgroundColor3 = Color3.fromRGB(60,60,60); return
    end
    if count == 0 then
        BarText.Text = "AUTO: walang unit na nakita sa screen"
        BarText.BackgroundColor3 = Color3.fromRGB(60,60,60); return
    end
    if ny + nt == 0 then
        BarText.Text = count.." unit nakita — di pa alam kung YOU o THEM."..
            (AUTO.Assign and " Pindutin ang value tags (YOU > THEM > IGNORE)." or " Pindutin ang ASSIGN.")
        BarText.BackgroundColor3 = Color3.fromRGB(60,60,60); return
    end
    local d = y - t
    local v, col
    if math.abs(d) < 0.05 then v, col = "FAIR", Color3.fromRGB(60,60,60)
    elseif d > 0 then v, col = "YOU LOSE "..fmt(d), Color3.fromRGB(150,40,40)
    else v, col = "YOU WIN "..fmt(-d), Color3.fromRGB(34,139,64) end
    BarText.Text = "YOU "..fmt(y).." ("..ny..")  THEM "..fmt(t).." ("..nt..")  "..v..
        (na > 0 and ("  +"..na.." N/A") or "")
    BarText.BackgroundColor3 = col
end

-- ===== DUMP (para ma-debug kung may di nakita) =====
local function dump()
    local lines = {"== MADMAX AUTO DUMP =="}
    local n = 0
    for slot, info in pairs(Tracked) do
        n = n + 1
        if n <= 60 then
            lines[#lines+1] = slot:GetFullName().." | "..info.d[1].." x"..tostring(info.qty)..
                " | side="..tostring(info.side).." | shown="..tostring(isShown(slot))
        end
    end
    lines[#lines+1] = "-- unmatched visible text samples --"
    local seen, c = {}, 0
    for _, o in ipairs(PlayerGui:GetDescendants()) do
        if c >= 40 then break end
        if (o:IsA("TextLabel") or o:IsA("TextButton")) and o.Name ~= "MMValue"
            and not o:IsDescendantOf(ScreenGui) and not o:IsDescendantOf(AutoGui) and isShown(o) then
            local tx = clean(o.Text)
            if #tx >= 3 and #tx <= 30 and not seen[tx] and not lookup(tx) then
                seen[tx] = true; c = c + 1
                lines[#lines+1] = o:GetFullName().." = "..tx
            end
        end
    end
    return table.concat(lines, "\n")
end

local function setClip(s)
    local f = setclipboard or toclipboard or (syn and syn.write_clipboard)
    if f then return pcall(f, s) end
    return false
end

-- ===== wiring =====
BtnAuto.MouseButton1Click:Connect(function()
    AUTO.Enabled = not AUTO.Enabled
    BtnAuto.Text = AUTO.Enabled and "AUTO: ON" or "AUTO: OFF"
    BtnAuto.BackgroundColor3 = AUTO.Enabled and onC or offC
end)
BtnAssign.MouseButton1Click:Connect(function()
    AUTO.Assign = not AUTO.Assign
    BtnAssign.Text = AUTO.Assign and "ASSIGN: ON" or "ASSIGN: OFF"
    BtnAssign.BackgroundColor3 = AUTO.Assign and onC or offC
end)
BtnPos.MouseButton1Click:Connect(function()
    AUTO.Inside = not AUTO.Inside
    BtnPos.Text = AUTO.Inside and "POS: INSIDE" or "POS: BELOW"
end)
BtnDump.MouseButton1Click:Connect(function()
    local s = dump()
    local ok = setClip(s)
    warn(s)
    BarText.Text = ok and "DUMP na-copy! I-paste mo sa chat." or "Walang clipboard — tingnan ang console/output."
    flashUntil = os.clock() + 4
end)

PlayerGui.DescendantAdded:Connect(function(inst)
    if AUTO.Enabled then
        task.delay(0.15, function() pcall(consider, inst) end)
    end
end)

task.spawn(function()
    local k = 0
    while AutoGui.Parent do
        if AUTO.Enabled and k % 3 == 0 then pcall(scan) end
        local ok, y, t, ny, nt, na, count = pcall(recompute)
        if ok then updateBar(y, t, ny, nt, na, count) end
        k = k + 1
        task.wait(0.6)
    end
end)
end

-- ===== INIT =====
RefreshUnitList(""); RefreshAdded(); setActiveTab(1)
