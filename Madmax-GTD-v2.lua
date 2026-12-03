-- ==============================================
-- MADMAX | GTD TRADE VALUE CALCULATOR v2
-- Values: Game.Guide (Dec 2, 2026) | 572 units
-- Demand/Status: available for top units only ("?" = wala sa list)
-- Calculator: pwede ilang copies per unit (qty)
-- ==============================================
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- {Name, Value, Demand, Status, NA}
local UnitList = {
    {"Gold Infectia",332500,"Low","Overpaid"},{"Gold Chicken Coop",212500,"Low","Unstable"},{"Silver Infectia",132500,"Medium","Unstable"},
    {"Witchleaf",132500,"Medium","Overpaid"},{"Rainbow Golem",77350,"Very Low","Unstable"},{"Grim Gardener",69150,"Very High","Overpaid"},
    {"Bronze Infectia",56500,"Medium","Unstable"},{"Gold Axolotl Hideout",48500,"Very Low","Unstable"},{"Gold Astraflora",41350,"Very Low","Unstable"},
    {"Infectia",36500,"High","Unstable"},{"Silver Chicken Coop",36250,"Low","Unstable"},{"Silver Astraflora",34750,"Very Low","Unstable"},
    {"Gold Confusiflora",33000,"Low","Unstable"},{"Golem Gift",30000,"Low","-"},{"Prismleaf",27500,"Medium","Unstable"},
    {"Gold Bunny Burrow",26300,"Medium","Overpaid"},{"Gold Starbud",26000,"Low","Unstable"},{"Bubble Blossom",22650,"Medium","Unstable"},
    {"Gold Confusion Plant",19750,"Very Low","Unstable"},{"Soulshard Stem",17150,"Very High","Overpaid"},{"Silver Bunny Burrow",16900,"Medium","Unstable"},
    {"Champions Bee Stinger",16750,"Very Low","Unstable"},{"Transfiguration Flower",16400,"High","Rising"},{"Gold Frankensprout",16050,"Very Low","Unstable"},
    {"Gold Frost Golem",16050,"Very Low","Unstable"},{"Festive Garden Bell",16000,"High","Rising"},{"Budyguards",15300,"High","Rising"},
    {"Bunny Burrow",14650,"Medium","Unstable"},{"Holographic Clover",14150,"High","Rising"},{"Silver Frost Golem",12750,"Very Low","Unstable"},
    {"Corrupted Stem",12500,"High","Unstable"},{"Bronze Chicken Coop",12050,"Low","Unstable"},{"Gold Regeneration Flower",12000,"Low","Unstable"},
    {"Bronze Astraflora",11500,"Very Low","Unstable"},{"Subzero Stem",11400,"High","Stable"},{"Sorcerer's Stem",10450,"High","Unstable"},
    {"Gold Spider Lily",10325,"Very Low","Unstable"},{"Gold Voltshade",9500,"Low","Unstable"},{"Gold Big Mushroom",9500,"Very Low","Unstable"},
    {"Teslaflora",9200,"High","Unstable"},{"Bronze Frost Golem",9100,"Very Low","Unstable"},{"Gold Shockroot",8750,"Low","Unstable"},
    {"Masters Banana Peel",8500,"Very Low","Unstable"},{"Garden Dragon Keep",7850,"Very High","Unstable"},{"Fire Dragon",7600,"Low","Dropping"},
    {"Snowman",7600,"Medium","Rising"},{"Gold Rafflesia",7400,"Very Low","Unstable"},{"Chomp Man",7200,"Medium","Unstable"},
    {"Chicken Coop",7050,"High","Rising"},{"Silver Voltshade",7030,"Medium","Unstable"},{"Gold Bloodvine",6850,"Very Low","Unstable"},
    {"Watering Can",6750,"High","Rising"},{"Egg Plantinum",6450,"High","Unstable"},{"100K Seeds Gift",5700,"Very Low","Stable"},
    {"Silver Big Mushroom",5450,"Low","Unstable"},{"Blossom Barrage",5250,"Low","Unstable"},{"Winterray Flower",5150,"Medium","Unstable"},
    {"Silver Spider Lily",5000},{"Gold Golem",5000},{"Silver Bloodvine",4760},
    {"Silver Starbud",4700},{"Egg Basketstem",4650},{"Rainbow Confusion Plant",4650},
    {"Electric Beetroot",4400},{"Gingerbread Seedmill",4350},{"Silver Rafflesia",4320},
    {"Bronze Regeneration Flower",4270},{"Shockolateflora",4250},{"Bronze Confusiflora",4240},
    {"Sea Dragon",3750},{"Cornucopia",3750},{"Hypnogaze Stem",3600},
    {"Nullshade",3500},{"Silver Confusiflora",3450},{"Gold Fortunaflora",3400},
    {"x2 Fertilizer",3250},{"Overlord Stem",3150},{"Candycane Supernova",3100},
    {"Confusiflora",3100},{"Earth Dragon",3100},{"Strongest Punch Potato",3000},
    {"x2 Candy Corn Gift",3000},{"Parasite Plant",2900},{"Ghost Shroom",2750},
    {"Black Clover",2700},{"Timekeeper",2650},{"Blinkbloom",2600},
    {"Bronze Venus Flytrap",2600},{"Gold Budstrike",2500},{"Bronze Big Mushroom",2500},
    {"Shockfrost Sprout",2500},{"Turkey Hut",2450},{"x2 Candy Gift 2026",2350},
    {"50K Seeds Gift",2350},{"Oracle Bloom",2300},{"Grapes",2250},
    {"Gold Fisherman",2230},{"Bronze Voltshade",2200},{"1st Bloomday Cake",2150},
    {"Bronze Rafflesia",2150},{"Sandbox Mode",2150},{"Bronze Spider Lily",2100},
    {"Electrosprout",2050},{"Silver Golem",2050},{"Diamond Nightshade",2050},
    {"Stickpetal",2050},{"Bouncing Shroom",2000},{"x3 Game Speed Gift",1850},
    {"Dual Bellflower",1800},{"Clusterplant",1800},{"Bronze Bloodvine",1800},
    {"Auto Collect Seeds Gift",1800,"Medium","Unstable"},{"Lucky Clover",1750},{"Festive Glowthorn",1600},
    {"Pushpetal",1600},{"Sprinklord",1550},{"Rose Royale",1550},
    {"x2 Seeds Gift",1550},{"Silkshade",1450},{"Beehive",1450},
    {"Bird Fountain",1450},{"Regeneration Flower",1400},{"Bouncebloom",1350},
    {"Skeleton Flytrap",1350},{"VIP Gift",1350},{"Rageroot",1300},
    {"Bronze Golem",1300},{"Luckseer",1300},{"Petriflora",1250},
    {"Mirror Bloom",1250,"Medium","Unstable"},{"Festive Bulbpetal",1250},{"Triangrove",1200},
    {"Spellstem",1200},{"Treasure Trap",1200},{"Bunny Mech",1150},
    {"Confusion Plant",1150},{"Shockshroom",1100},{"Lucky Riftroot",1100},
    {"Star Fruit",1050},{"Big Mushroom",1050},{"Chronorchid",1050},
    {"Ice Dragon",1050},{"Frost Golem",1000},{"Graviflora",1000},
    {"x2 Lucky Blocks",985},{"Mortarfern",950},{"Ghost Lily",950},
    {"x2 Golden Tickets Gift",950},{"Astraflora",910},{"Bronze Starbud",875},
    {"Gold Egg Petaladox",870},{"Scopeleaf",835},{"Sentry Stem",830},
    {"Seedmill",830},{"Lucky Block Clover",825},{"Starbud",820},
    {"Distortion Flower",810},{"Silver Budstrike",785},{"Tremor Tree",750},
    {"Silver Fortunaflora",750},{"Voidanium",730},{"Frankensprout",720},
    {"Viridian Branch",715},{"Signal Stem",710},{"Gold Feastflower",690},
    {"Silver Feastflower",680},{"Auto Trait Roll",675},{"x2 Easter Eggs",673},
    {"Rosebeam",670},{"Volcaflora",670},{"Gold Fungal Barrage",640},
    {"Gold Echosonic Bloom",630},{"Bronze Budstrike",630},{"Rainbow Bloodvine",620},
    {"Beamstalk",615},{"Drainroot",615},{"Sightstalk",600},
    {"Ampliflora",590},{"Limeleaf",585,"Low","Unstable"},{"Medusa Flower",585},
    {"Lava Golem",580},{"Shadestool",575},{"Dual Blasterbud",575},
    {"Slay Stem",575},{"Carrotastrophe",570},{"Iced Prismflower",560},
    {"Fireflies",560},{"Voltshade",550},{"Mudmauler",540},
    {"Banana Peel",535},{"Mango Cluster",530},{"Surge Root",525},
    {"Frostshade",520},{"Hydrobloom Cannon",510},{"Sundialstalk",510},
    {"Auranji",500},{"Squid Plant",495},{"Stringshade",495},
    {"Dynosprout",490},{"Hellroot",485},{"Axolotl Hideout",485},
    {"x2 Presents",485},{"Aethervine",480},{"Inversia",475},
    {"Butterfly Hut",475},{"Silver Echosonic Bloom",470},{"Bee Stinger",455},
    {"Venus Flytrap",445},{"Dual Stemstorm",445},{"Shockroot",445},
    {"Floral Overseer",440},{"Luckpod",435},{"Gold Chilly Pepper",435},
    {"Powerstem",435},{"Lullabloom",430},{"Bloomnova",425},
    {"Sunfire Blossom",425},{"Feastflower",420},{"Dream Petal",420},
    {"x2 Space Gems",420},{"Egg Petaladox",410},{"Gold Gnomeblitz",395},
    {"Cryolesia",390},{"Toxileaf",390},{"Coffinroot",390},
    {"Stunia",385},{"Silver Egg Petaladox",380},{"Snarevine",380},
    {"Firecore Stem",375},{"Plasma Stem",375},{"Hydranthus",375},
    {"Garden Fairy Well",370},{"Enchanterberries",370},{"Silver Zapseed",370},
    {"Infinity Petal",370},{"Doompetal",365},{"Enchanting Rose",360},
    {"Orbarrage Bloom",360},{"Trithorn",355},{"Bronze Echosonic Bloom",355},
    {"Snowmobile Shoveler",350},{"Golem",350},{"Bronze Fortunaflora",345},
    {"Ooga Booga",340},{"Peppermint Supernova",335},{"Magnetroot",330},
    {"Gold RNG Flytrap",315},{"Silver Chilly Pepper",315},{"10K Seeds Gift",315},
    {"Juggercorn",310},{"Loveburst Bloom",300},{"Elemental Bloom",290},
    {"Rocketroot",290},{"Corn Commander",285},{"Dark Shardpetal",280},
    {"Bloominator",275},{"Silver Double Sunflower",275},{"Charm Blossom",270},
    {"Lava Flower",255},{"+1 Equipped Unit Gift",250},{"Gnomebang",245},
    {"Silver Gnomeblitz",235},{"Candycane Bloom",220},{"Rainbow Tomato",210},
    {"Beaconbud",210},{"Seed Mech",210},{"Fortunaflora",200},
    {"Shroom Overlord",200},{"Ion Iris",200},{"Gemspire",200},
    {"Inferno Bloom",195},{"Deathesia",195},{"Bronze Double Sunflower",195},
    {"Super Sprout",180},{"Rooted Excalibur",180},{"Iris of Thorns",180},
    {"Gold Boomberries",175},{"Octoshroom",170},{"Multisawflower",170},
    {"Dreamshroom",160},{"Nightspire",160},{"Gold Galactic Shroom",155},
    {"Bronze Chilly Pepper",155},{"Stun Flower",155},{"Laser Lily",155},
    {"Bronze Gnomeblitz",155},{"5K Seeds Gift",155},{"Gnomatic Saw",150},
    {"Astral Blossom",150},{"Silver RNG Flytrap",150},{"Budstrike",150},
    {"Plant In The Box",150},{"Eggsnare Sprout",150},{"Icebuds",150},
    {"Corn",145},{"Garden Wizard",142},{"Fungal Barrage",140},
    {"Obsidian Rose",140},{"Shufflecap",140},{"Blazewood",140},
    {"Eggfectious Vine",140},{"Tridenthra",135},{"Grave Crawler",135},
    {"Gold Lawnmower",130},{"Bloomscope",118},{"Ashroom",115},
    {"Eggbeam Stem",115},{"Solarian Bloom",115},{"Rafflesia",112},
    {"Stretch Plant",110},{"Toxic Mushroom",110},{"Silver Boomberries",110},
    {"Bloodvine",110},{"Echosonic Bloom",110},{"Bonsai Tree",110},
    {"Splitjaw Flytrap",110},{"Garden Alien",105},{"Rainbow Pyropetal",100},
    {"Kaboom Shroom",100},{"Petalray",85},{"Toxibud",82.5},
    {"Bronze RNG Flytrap",80},{"Silver Galactic Shroom",80},{"2.5K Seeds Gift",80},
    {"Maze Creeper",75},{"Galaxiflora",72},{"Celestial Stem",66},
    {"Dashroom",65},{"Snowblossom",65},{"Glass Snowspore",65},
    {"Spiritwood",60},{"Bronze Boomberries",55},{"Bronze Galactic Shroom",45},
    {"Silver Fisherman",45},{"Silver Lawnmower",40},{"Shiny Lump Of Coal",40},
    {"1K Seeds Gift",30},{"Nightshade",27.5},{"Mummified Pepper",25},
    {"Bronze Fisherman",25},{"500 Seeds Gift",25},{"Glass Lawnmower",22.5},
    {"Glass Sunflower",22.5},{"Glass Double Sunflower",20},{"Glass Cursed Fruit",20},
    {"Bronze Lawnmower",20},{"Glass Blueberries",20},{"Glass Bamboo",17.5},
    {"Tiki Tower",15},{"Zapseed",15},{"Glass Bubble Plant",15},
    {"Gold Double Sunflower",15},{"Sporefang",8},{"Fan Flower",7.5},
    {"Stunflower",7.5},{"Quantum Stalk",7},{"Rainbow Dandelion",5},
    {"Rainbow Chili Pepper",5},{"Rainbow Pumpkrawler",5},{"Rainbow Baby Carrots",5},
    {"Spider Lily",5},{"Rainbow Bamboo",5},{"Atomic Pepper",4},
    {"Rainbow Scarecrow",4},{"Passion Shooter",4},{"Rainbow Pumpkin",4},
    {"Robo Flower",3.5},{"Rangeleaf",3},{"Electroleaf",3},
    {"Pyropetal",3},{"Ballistic Banana",3},{"Double Sunflower",2.5},
    {"Lil Stump",2.5},{"Extra Unit Storage Gift",2.5},{"Gnomeblitz",2},
    {"Chilly Pepper",1.5},{"Walnut",1.5},{"Boomberries",1},
    {"Lawnmower",0.8},{"Laser Plant",0.8},{"Saw O'Lantern",0.5},
    {"Cursed Fruit",0.5},{"Bubble Plant",0.5},{"Pesticider",0.5},
    {"Galactic Shroom",0.5},{"Rosemire",0.4},{"UFO Seedling",0.4},
    {"Speed Sprinkler",0.3},{"Fisherman",0.3},{"Peas in a Pod",0.2},
    {"Watermelon",0.2},{"Sunflower",0.2},{"Repair Worker",0.2},
    {"Plasmaspore",0.2},{"Blackberries",0.1},{"Blueberries",0.1},
    {"Potshade",0.1},{"Rainbow Laser Plant",0},{"Snowspore",0},
    {"Money Tree",0},{"Pumpkin",0},{"Rainbow Money Tree",0},
    {"Eggplant",0},{"Rose Trap",0},{"Onion",0},
    {"Pak Choi",0},{"Chili Pepper",0},{"Aurabloom",0},
    {"Rainbow Dragon Fruit",0},{"Bamboo",0},{"Baby Carrots",0},
    {"Cactus",0},{"Broccoli",0},{"Thornzilla",0},
    {"Glass Plasma Petal",0},{"Palm Tree",0},{"Tomato",0},
    {"Gnome",0},{"Sawflower",0},{"Rainbow Blossom Barrage",0},
    {"Fruit Molotov",0},{"Rainbow Sawflower",0},{"Sonic Boom",0},
    {"Strawberry",0},{"Rainbow Dual Blasterbud",0},{"Pomegranate",0},
    {"Chocoflower",0},{"Mushroom",0},{"Echofern",0},
    {"Rainbow Mushroom",0},{"Rainbow Pak Choi",0},{"Farmer",0},
    {"Ghost Pepper",0},{"Pineapple Cannon",0},{"Durian",0},
    {"Potato",0},{"100 Seeds Gift",0},{"Bronze Ballistic Banana",0,nil,nil,true},
    {"Magmanana Peel",0,nil,nil,true},{"Pyrocopter Root",0,nil,nil,true},{"Pyropod",0,nil,nil,true},
    {"Ignisia",0,nil,nil,true},{"Lava Leaf",0,nil,nil,true},{"Ember Flower",0,nil,nil,true},
    {"Bronze Volcaflora",0,nil,nil,true},{"Silver Volcaflora",0,nil,nil,true},{"Gold Volcaflora",0,nil,nil,true},
    {"Glass Ember Flower",0,nil,nil,true},{"Jinx Plant",0,nil,nil,true},{"Lucky Latchroot",0,nil,nil,true},
    {"RNG Flytrap",0,nil,nil,true},{"Bronze Lucky Latchroot",0,nil,nil,true},{"Silver Lucky Latchroot",0,nil,nil,true},
    {"Gold Lucky Latchroot",0,nil,nil,true},{"Bronze Jinx Plant",0,nil,nil,true},{"Silver Jinx Plant",0,nil,nil,true},
    {"Gold Jinx Plant",0,nil,nil,true},{"Silver Shockroot",0,nil,nil,true},{"Silver Regeneration Flower",0,nil,nil,true},
    {"Glass Echofern",0,nil,nil,true},{"Gnome Bombardier",0,nil,nil,true},{"Cloudstem",0,nil,nil,true},
    {"Uniscopea",0,nil,nil,true},{"Thornbash",0,nil,nil,true},{"Glass Uniscopea",0,nil,nil,true},
    {"Gold Sorcerer's Stem",0,nil,nil,true},{"Silver Sorcerer's Stem",0,nil,nil,true},{"Bronze Sorcerer's Stem",0,nil,nil,true},
    {"Cyclopsia",0,nil,nil,true},{"Stunnion",0,nil,nil,true},{"Linkberry",0,nil,nil,true},
    {"Vitalily",0,nil,nil,true},{"Lanternwood",0,nil,nil,true},{"Skeleton Dragon",0,nil,nil,true},
    {"Draculaflora",0,nil,nil,true},{"Rolling Log",0,nil,nil,true},{"Slingshot",0,nil,nil,true},
    {"Twilight Pod",0,nil,nil,true},{"Applepult",0,nil,nil,true},{"Drillbulb",0,nil,nil,true},
    {"Spikeroot",0,nil,nil,true},{"Garden Fairy",0,nil,nil,true},{"Lumberjack",0,nil,nil,true},
    {"Boombulb",0,nil,nil,true},{"Dragon Fruit",0,nil,nil,true},{"Stemstrike",0,nil,nil,true},
    {"Slapleaf",0,nil,nil,true},{"Lemon Tree",0,nil,nil,true},{"Dandelion",0,nil,nil,true},
    {"Cabbage",0,nil,nil,true},{"Cherries",0,nil,nil,true},{"Radish",0,nil,nil,true},
    {"Kiwi Cannon",0,nil,nil,true},{"Umbra",0,nil,nil,true},{"Grandma",0,nil,nil,true},
    {"Scarecrow",0,nil,nil,true},{"Inferno Stump",0,nil,nil,true},{"Garlicopter",0,nil,nil,true},
    {"Drone",0,nil,nil,true},{"Vines",0,nil,nil,true},{"Aloe Vera",0,nil,nil,true},
    {"Venus Floortrap",0,nil,nil,true},{"Bronze Earth Dragon",0,nil,nil,true},{"Bronze Frankensprout",0,nil,nil,true},
    {"Glass Dashroom",0,nil,nil,true},{"Glass Thornzilla",0,nil,nil,true},{"Gold Earth Dragon",0,nil,nil,true},
    {"Gold Venus Flytrap",0,nil,nil,true},{"Silver Earth Dragon",0,nil,nil,true},{"Silver Frankensprout",0,nil,nil,true},
    {"Silver Venus Flytrap",0,nil,nil,true},{"Daisy",0,nil,nil,true},{"Caulicannon",0,nil,nil,true},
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
    {"Glass Palm Tree",0,nil,nil,true},{"Glass Speed Sprinkler",0,nil,nil,true},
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

-- ===== INIT =====
RefreshUnitList(""); RefreshAdded(); setActiveTab(1)
