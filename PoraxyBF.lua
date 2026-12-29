--Thuan69392

local _version = "1.6.66"
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/" .. _version .. "/main.lua"))() 

local Window = WindUI:CreateWindow({
    Title = "Poraxy Hub Blox Fruits", 
    Icon = "star", 
    Author = "by Thuan69392", 
    Folder = "PRBX", 
    
    Size = UDim2.fromOffset(730, 580),
    Transparent = true, 
    Theme = "Indigo", 
    Resizable = true,
    SideBarWidth = 200, 
    HideSearchBar = true, 
    ScrollBarEnabled = false, 
    
    User = { 
        Enabled = true, 
        Anonymous = false, 
        Callback = function() 
            --None
        end,
    },
})

local MTab = Window:Tab({
    Title = "Farm Tab",
    Icon = "house",
})

local VTab = Window:Tab({
    Title = "Visual Tab",
    Icon = "eye",
})

local ATab = Window:Tab({
    Title = "Auto Tab",
    Icon = "toggle-right",
})


local FTab = Window:Tab({
    Title = "Fruit Tab",
    Icon = "apple",
})


local SHTab = Window:Tab({
    Title = "Shop Tab",
    Icon = "store",
})

local TPTab = Window:Tab({
    Title = "Teleport Tab",
    Icon = "store",
})


local ETab = Window:Tab({
    Title = "Events Tab",
    Icon = "calendar-fold",
})


local STab = Window:Tab({
    Title = "Setting Tab",
    Icon = "settings",
})


print("Test 1")
-------------------------------------------------------------------------------------------
---------------------------Locals----------------------------------------------------------

local PlaceID = game.PlaceId
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local PlayerHUM = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

local Loops = {}

local function StartLoop(fn)
    table.insert(Loops, { fn = fn, thread = task.spawn(fn) })
end

LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    PlayerHUM = newCharacter:WaitForChild("HumanoidRootPart")
    Humanoid = newCharacter:WaitForChild("Humanoid")
    task.wait(1)

    _G.StartTween = false
    BringMob = false

    for _, loop in ipairs(Loops) do
        pcall(task.cancel, loop.thread)
        loop.thread = task.spawn(loop.fn)
    end
    print("Da khoi dong lai", #Loops, "vong lap")
end)

local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local SelectedWeapon
local SelectWeapon
local SelectChip
local SelectBoss
local SelectArt
local SelectIsland

local Flags = require(ReplicatedStorage.Modules.Flags)
local Global = require(ReplicatedStorage.Global)
local CommEEvent = ReplicatedStorage.Remotes.CommE
local CommFEvent = ReplicatedStorage.Remotes.CommF_
local RegisterAttack = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack")
local RegisterHit = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")
local RealSendHits = nil
for _, v in ipairs(getgc(true)) do
    if type(v) == "table" and rawget(v, "SendHitsToServer") and type(v.SendHitsToServer) == "function" then
        RealSendHits = v.SendHitsToServer
        break
    end
end


local UserInputService = game:GetService("UserInputService")
local CombatController = require(game.ReplicatedStorage.Controllers.CombatController)
local CollectionService = game:GetService("CollectionService")

local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local IsFruit = false
local DefaultPos = CFrame.new(0,20,0)
local FruitPos = CFrame.new(0,3,4)

_G.AutoLevel = false
_G.FastAttack = 0.015
local fastattack = false
-------------------------------------------------------------------------------------------
------------------------Functions----------------------------------------------------------

local Sea1 = false
local Sea2 = false
local Sea3 = false

if PlaceID == 2753915549 or 85211729168715 then
    Sea1 = true
elseif PlaceID == 79091703265657 or 4442272183 then
    Sea2 = true
elseif PlaceID == 7449423635 then
    Sea3 = true
end


local Ms,NameQuest, NameMon,QuestLv,CFrameQ,CFrameMon
local FarmPos, MonName
local BringMob = false

print("Test 2")
function CheckLevel()
    local Levels = game:GetService("Players").LocalPlayer.Data.Level.Value
    if Sea1 then
        if ((Levels == 1) or (Levels <= 9) or (SelectMonster == "Bandit")) then
            Ms = "Bandit"
            NameQuest = "BanditQuest1"
            QuestLv = 1
            NameMon = "Bandit"
            CFrameQ = CFrame.new(1050.85, 14.69, 1555.51)
            CFrameMon = CFrame.new(948.84, 14.52, 1555.79)
        elseif ((Levels == 10) or (Levels <= 14) or (SelectMonster == "Monkey")) then
            Ms = "Monkey"
            NameQuest = "JungleQuest"
            QuestLv = 1
            NameMon = "Monkey"
            CFrameQ = CFrame.new(-1681.54, 49.93, 175.11)
            CFrameMon = CFrame.new(-1557.85, 28.10, 281.01)
        elseif ((Levels == 15) or (Levels <= 29) or (SelectMonster == "Gorilla")) then
            Ms = "Gorilla"
            NameQuest = "JungleQuest"
            QuestLv = 2
            NameMon = "Gorilla"
            CFrameQ = CFrame.new(-1681.54, 49.93, 175.11)
            CFrameMon = CFrame.new(-1420.70, 26.63, -546.97)
        elseif ((Levels == 30) or (Levels <= 39) or (SelectMonster == "Pirate")) then
            Ms = "Pirate"
            NameQuest = "BuggyQuest1"
            QuestLv = 1
            NameMon = "Pirate"
            CFrameQ = CFrame.new(-1151.86, 17.30, 3861.34)
            CFrameMon = CFrame.new(-1215.83, 17.30, 3954.84)
        elseif ((Levels == 40) or (Levels <= 59) or (SelectMonster == "Brute")) then
            Ms = "Brute"
            NameQuest = "BuggyQuest1"
            QuestLv = 2
            NameMon = "Brute"
            CFrameQ = CFrame.new(-1151.86, 17.30, 3861.34)
            CFrameMon = CFrame.new(-1266.87, 36.46, 4355.20)
        elseif ((Levels == 60) or (Levels <= 74) or (SelectMonster == "Desert Bandit")) then
            Ms = "Desert Bandit"
            NameQuest = "DesertQuest"
            QuestLv = 1
            NameMon = "Desert Bandit"
            CFrameQ = CFrame.new(920.54, 5.90, 4206.49)
            CFrameMon = CFrame.new(923.33, 5.90, 4510.57)
        elseif ((Levels == 75) or (Levels <= 89) or (SelectMonster == "Desert Officer")) then
            Ms = "Desert Officer"
            NameQuest = "DesertQuest"
            QuestLv = 2
            NameMon = "Desert Officer"
            CFrameQ = CFrame.new(920.54, 5.90, 4206.49)
            CFrameMon = CFrame.new(1487.45, 13.73, 4224.99)
        elseif ((Levels == 90) or (Levels <= 99) or (SelectMonster == "Snow Bandit")) then
            Ms = "Snow Bandit"
            NameQuest = "SnowQuest"
            QuestLv = 1
            NameMon = "Snow Bandit"
            CFrameQ = CFrame.new(1399.98, 78.03, -1309.64)
            CFrameMon = CFrame.new(1301.92, 90.53, -1365.20)
        elseif ((Levels == 100) or (Levels <= 119) or (SelectMonster == "Snowman")) then
            Ms = "Snowman"
            NameQuest = "SnowQuest"
            QuestLv = 2
            NameMon = "Snowman"
            CFrameQ = CFrame.new(1399.98, 78.03, -1309.64)
            CFrameMon = CFrame.new(1229.41, 97.39, -1489.50)
            local Yetis = game.workspace.Enemies:FindFirstChild("Yeti") or game:GetService("ReplicatedStorage"):FindFirstChild("Yeti")
            if Levels >= 105 and Yetis and Yetis:FindFirstChild("Humanoid") and Yetis.Humanoid.Health > 0 then
                Ms = "Yeti"
                NameQuest = "SnowQuest"
                QuestLv = 3
                NameMon = "Yeti"
                CFrameQ = CFrame.new(1399.98, 78.03, -1309.64)
                CFrameMon = CFrame.new(1205.86, 112.98, -1578.85)
            end
        elseif ((Levels == 120) or (Levels <= 149) or (SelectMonster == "Chief Petty Officer")) then
            Ms = "Chief Petty Officer"
            NameQuest = "MarineQuest2"
            QuestLv = 1
            NameMon = "Chief Petty Officer"
            CFrameQ = CFrame.new(-4700.81, 5.89, 4225.60)
            CFrameMon = CFrame.new(-4809.95, 14.21, 4261.48)
        elseif ((Levels == 150) or (Levels <= 174) or (SelectMonster == "Sky Bandit")) then
            Ms = "Sky Bandit"
            NameQuest = "SkyQuest"
            QuestLv = 1
            NameMon = "Sky Bandit"
            CFrameQ = CFrame.new(-5404.85, 410.73, -696.33)
            CFrameMon = CFrame.new(-5116.85, 279.19, -968.18)
        elseif ((Levels == 175) or (Levels <= 189) or (SelectMonster == "Dark Master")) then
            Ms = "Dark Master"
            NameQuest = "SkyQuest"
            QuestLv = 2
            NameMon = "Dark Master"
            CFrameQ = CFrame.new(-5404.85, 410.73, -696.33)
            CFrameMon = CFrame.new(-5319.40, 501.51, -373.08)
        elseif ((Levels == 190) or (Levels <= 209) or (SelectMonster == "Prisoner")) then
            Ms = "Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 1
            NameMon = "Prisoner"
            CFrameQ = CFrame.new(5207.78, 19.56, 731.94)
            CFrameMon = CFrame.new(5285.28, 10.32, 454.42)
        elseif ((Levels == 210) or (Levels <= 249) or (SelectMonster == "Dangerous Prisoner")) then
            Ms = "Dangerous Prisoner"
            NameQuest = "PrisonerQuest"
            QuestLv = 2
            NameMon = "Dangerous Prisoner"
            CFrameQ = CFrame.new(5207.78, 19.56, 731.94)
            CFrameMon = CFrame.new(5290.91, 10.32, 1029.11)
        elseif ((Levels == 250) or (Levels <= 274) or (SelectMonster == "Toga Warrior")) then
            Ms = "Toga Warrior"
            NameQuest = "ColosseumQuest"
            QuestLv = 1
            NameMon = "Toga Warrior"
            CFrameQ = CFrame.new(-1339.46, 12.48, -2928.00)
            CFrameMon = CFrame.new(-1635.29, 12.21, -2746.66)
        elseif ((Levels == 275) or (Levels <= 299) or (SelectMonster == "Gladiator")) then
            Ms = "Gladiator"
            NameQuest = "ColosseumQuest"
            QuestLv = 2
            NameMon = "Gladiator"
            CFrameQ = CFrame.new(-1339.46, 12.48, -2928.00)
            CFrameMon = CFrame.new(-1169.26, 12.21, -3253.44)
        elseif ((Levels == 300) or (Levels <= 324) or (SelectMonster == "Military Soldier")) then
            Ms = "Military Soldier"
            NameQuest = "MagmaQuest"
            QuestLv = 1
            NameMon = "Military Soldier"
            CFrameQ =  CFrame.new(-5310.51, 18.47, 8483.42)
            CFrameMon = CFrame.new(-5635.54, 33.83, 8389.80)
        elseif ((Levels == 325) or (Levels <= 374) or (SelectMonster == "Military Spy")) then
            Ms = "Military Spy"
            NameQuest = "MagmaQuest"
            QuestLv = 2
            NameMon = "Military Spy"
            CFrameQ = CFrame.new(-5310.51, 18.47, 8483.42)
            CFrameMon = CFrame.new(-5844.06, 96.74, 8813.41)
        elseif ((Levels == 375) or (Levels <= 399) or (SelectMonster == "Fishman Warrior")) then
            Ms = "Fishman Warrior"
            NameQuest = "FishmanQuest"
            QuestLv = 1
            NameMon = "Fishman Warrior"
            CFrameQ = CFrame.new(61406.62, 24.94, 1624.13)
            CFrameMon = CFrame.new(60844.10546875, 98.462875366211, 1298.3985595703)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif ((Levels == 400) or (Levels <= 449) or (SelectMonster == "Fishman Commando")) then
            Ms = "Fishman Commando"
            NameQuest = "FishmanQuest"
            QuestLv = 2
            NameMon = "Fishman Commando"
            CFrameQ = CFrame.new(61406.62, 24.94, 1624.13)
            CFrameMon = CFrame.new(61810.52, 24.93, 1424.98)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
            end
        elseif ((Levels == 450) or (Levels <= 474) or (SelectMonster == "God's Guard")) then
            Ms = "God's Guard"
            NameQuest = "SkyExp1Quest"
            QuestLv = 1
            NameMon = "God's Guard"
            CFrameQ = CFrame.new(-4312.24, 1087.13, -557.96)
            CFrameMon = CFrame.new(-4275.97, 1089.61, -439.91)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 4607.82275, 872.54248, - 1667.55688))
            end
        elseif ((Levels == 475) or (Levels <= 524) or (SelectMonster == "Shanda")) then
            Ms = "Shanda"
            NameQuest = "SkyExp1Quest"
            QuestLv = 2
            NameMon = "Shanda"
            CFrameQ = CFrame.new(-5951.07, 5469.16, 2086.44)
            CFrameMon = CFrame.new(-5923.47, 5480.90, 1870.65)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 3000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 7894.6176757813, 5547.1416015625, - 380.29119873047))
            end
        elseif ((Levels == 525) or (Levels <= 549) or (SelectMonster == "Royal Squad")) then
            Ms = "Royal Squad"
            NameQuest = "SkyExp2Quest"
            QuestLv = 1
            NameMon = "Royal Squad"
            CFrameQ = CFrame.new(-7031.45, 5591.91, 1352.32)
            CFrameMon = CFrame.new(-6830.30, 5556.64, 1222.09)
        elseif ((Levels == 550) or (Levels <= 624) or (SelectMonster == "Royal Soldier")) then
            Ms = "Royal Soldier"
            NameQuest = "SkyExp2Quest"
            QuestLv = 2
            NameMon = "Royal Soldier"
            CFrameQ = CFrame.new(-7031.45, 5591.91, 1352.32)
            CFrameMon = CFrame.new(-7013.39, 5540.59, 938.14)
        elseif ((Levels == 625) or (Levels <= 649) or (SelectMonster == "Galley Pirate")) then
            Ms = "Galley Pirate"
            NameQuest = "FountainQuest"
            QuestLv = 1
            NameMon = "Galley Pirate"
            CFrameQ = CFrame.new(5262.87, 76.09, 4089.96)
            CFrameMon = CFrame.new(5530.00, 71.14, 3996.04)
        elseif ((Levels >= 650) or (SelectMonster == "Galley Captain")) then
            Ms = "Galley Captain"
            NameQuest = "FountainQuest"
            QuestLv = 2
            NameMon = "Galley Captain"
            CFrameQ = CFrame.new(5262.87, 76.09, 4089.96)
            CFrameMon = CFrame.new(5467.56, 90.99, 4801.28)
        end
    end
    if Sea2 then
        if ((Levels == 700) or (Levels <= 724) or (SelectMonster == "Raider")) then
            Ms = "Raider"
            NameQuest = "Area1Quest"
            QuestLv = 1
            NameMon = "Raider"
            CFrameQ = CFrame.new(-427.16, 73.00, 1835.24)
            CFrameMon = CFrame.new(-532.01, 39.17, 2390.80)
        elseif ((Levels == 725) or (Levels <= 774) or (SelectMonster == "Mercenary")) then
            Ms = "Mercenary"
            NameQuest = "Area1Quest"
            QuestLv = 2
            NameMon = "Mercenary"
            CFrameQ = CFrame.new(-427.16, 73.00, 1835.24)
            CFrameMon = CFrame.new(-967.36, 73.04, 1474.12)

            local Diamond = game.workspace.Enemies:FindFirstChild("Diamond") or game:GetService("ReplicatedStorage"):FindFirstChild("Diamond")
            if Levels >= 750 and Diamond and Diamond:FindFirstChild("Humanoid") and Diamond.Humanoid.Health > 0 then
                Ms = "Diamond"
                NameQuest = "Area1Quest"
                QuestLv = 3
                NameMon = "Diamond"
                CFrameQ = CFrame.new(-427.16, 73.00, 1835.24)
                CFrameMon = CFrame.new(-1669.27, 198.71, -34.17)
            end
        elseif ((Levels == 775) or (Levels <= 799) or (SelectMonster == "Swan Pirate")) then
            Ms = "Swan Pirate"
            NameQuest = "Area2Quest"
            QuestLv = 1
            NameMon = "Swan Pirate"
            CFrameQ = CFrame.new(636.85, 73.10, 919.07)
            CFrameMon = CFrame.new(1021.14, 73.06, 1218.74)
        elseif ((Levels == 800) or (Levels <= 874) or (SelectMonster == "Factory Staff")) then
            Ms = "Factory Staff"
            NameQuest = "Area2Quest"
            QuestLv = 2
            NameMon = "Factory Staff"
            CFrameQ = CFrame.new(636.85, 73.10, 919.07)
            CFrameMon = CFrame.new(519.17, 72.99, -33.05)
             local Jeremys = game.workspace.Enemies:FindFirstChild("Jeremy") or game:GetService("ReplicatedStorage"):FindFirstChild("Jeremy")
            if Levels >= 850 and Jeremys and Jeremys:FindFirstChild("Humanoid") and Jeremys.Humanoid.Health > 0 then
                Ms = "Jeremy"
                NameQuest = "Area2Quest"
                QuestLv = 3
                NameMon = "Jeremy"
                CFrameQ = CFrame.new(636.85, 73.10, 919.07)
                CFrameMon = CFrame.new(2292.47, 448.96, 707.24)
            end
        elseif ((Levels == 875) or (Levels <= 899) or (SelectMonster == "Marine Lieutenan")) then
            Ms = "Marine Lieutenant"
            NameQuest = "MarineQuest3"
            QuestLv = 1
            NameMon = "Marine Lieutenant"
            CFrameQ = CFrame.new(-2442.10, 73.05, -3214.83)
            CFrameMon = CFrame.new(-2831.69, 73.20, -3062.24)
        elseif ((Levels == 900) or (Levels <= 949) or (SelectMonster == "Marine Captain")) then
            Ms = "Marine Captain"
            NameQuest = "MarineQuest3"
            QuestLv = 2
            NameMon = "Marine Captain"
            CFrameQ = CFrame.new(-2442.10, 73.05, -3214.83)
            CFrameMon = CFrame.new(-1913.64, 73.00, -3349.48)
        elseif ((Levels == 950) or (Levels <= 974) or (SelectMonster == "Zombie")) then
            Ms = "Zombie"
            NameQuest = "ZombieQuest"
            QuestLv = 1
            NameMon = "Zombie"
            CFrameQ = CFrame.new(-5494.93, 48.51, -794.92)
            CFrameMon = CFrame.new(-5534.59, 100.91, -835.53)
        elseif ((Levels == 975) or (Levels <= 999) or (SelectMonster == "Vampire")) then
            Ms = "Vampire"
            NameQuest = "ZombieQuest"
            QuestLv = 2
            NameMon = "Vampire"
            CFrameQ = CFrame.new(-5494.93, 48.51, -794.92)
            CFrameMon = CFrame.new(-6009.81, 6.43, -1271.64)
        elseif ((Levels == 1000) or (Levels <= 1049) or (SelectMonster == "Snow Trooper")) then
            Ms = "Snow Trooper"
            NameQuest = "SnowMountainQuest"
            QuestLv = 1
            NameMon = "Snow Trooper"
            CFrameQ = CFrame.new(610.42, 401.45, -5370.46)
            CFrameMon = CFrame.new(564.66, 401.45, -5444.99)
        elseif ((Levels == 1050) or (Levels <= 1099) or (SelectMonster == "Winter Warrior")) then
            Ms = "Winter Warrior"
            NameQuest = "SnowMountainQuest"
            QuestLv = 2
            NameMon = "Winter Warrior"
            CFrameQ = CFrame.new(610.42, 401.45, -5370.46)
            CFrameMon = CFrame.new(1096.60, 429.45, -5164.45)
        elseif ((Levels == 1100) or (Levels <= 1124) or (SelectMonster == "Lab Subordinate")) then
            Ms = "Lab Subordinate"
            NameQuest = "IceSideQuest"
            QuestLv = 1
            NameMon = "Lab Subordinate"
            CFrameQ = CFrame.new(-6229.57, 81.85, -4853.74)
            CFrameMon = CFrame.new(-5812.80, 81.85, -4459.58)
        elseif ((Levels == 1125) or (Levels <= 1174) or (SelectMonster == "Horned Warrior")) then
            Ms = "Horned Warrior"
            NameQuest = "IceSideQuest"
            QuestLv = 2
            NameMon = "Horned Warrior"
            CFrameQ = CFrame.new(-6229.57, 81.85, -4853.74)
            CFrameMon = CFrame.new(-6365.58, 29.21, -5745.78)
        elseif ((Levels == 1175) or (Levels <= 1199) or (SelectMonster == "Magma Ninja")) then
            Ms = "Magma Ninja"
            NameQuest = "FireSideQuest"
            QuestLv = 1
            NameMon = "Magma Ninja"
            CFrameQ = CFrame.new(-5403.60, 29.20, -5367.35)
            CFrameMon = CFrame.new(-5756.82, 29.20, -5516.67)
        elseif ((Levels == 1200) or (Levels <= 1249) or (SelectMonster == "Lava Pirate")) then
            Ms = "Lava Pirate"
            NameQuest = "FireSideQuest"
            QuestLv = 2
            NameMon = "Lava Pirate"
            CFrameQ = CFrame.new(-5403.60, 29.20, -5367.35)
            CFrameMon = CFrame.new(-5098.79, 29.20, -4974.50)
        elseif ((Levels == 1250) or (Levels <= 1274) or (SelectMonster == "Ship Deckhand")) then
            Ms = "Ship Deckhand"
            NameQuest = "ShipQuest1"
            QuestLv = 1
            NameMon = "Ship Deckhand"
            CFrameQ = CFrame.new(1038.01, 125.09, 32908.63)
            CFrameMon = CFrame.new(973.40, 125.09, 32949.36)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif ((Levels == 1275) or (Levels <= 1299) or (SelectMonster == "Ship Engineer")) then
            Ms = "Ship Engineer"
            NameQuest = "ShipQuest1"
            QuestLv = 2
            NameMon = "Ship Engineer"
            CFrameQ = CFrame.new(1038.01, 125.09, 32908.63)
            CFrameMon = CFrame.new(913.25, 43.58, 32777.38)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif ((Levels == 1300) or (Levels <= 1324) or (SelectMonster == "Ship Steward")) then
            Ms = "Ship Steward"
            NameQuest = "ShipQuest2"
            QuestLv = 1
            NameMon = "Ship Steward"
            CFrameQ = CFrame.new(971.82, 125.09, 33251.27)
            CFrameMon = CFrame.new(917.98, 129.59, 33436.09)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif ((Levels == 1325) or (Levels <= 1349) or (SelectMonster == "Ship Officer")) then
            Ms = "Ship Officer"
            NameQuest = "ShipQuest2"
            QuestLv = 2
            NameMon = "Ship Officer"
            CFrameQ = CFrame.new(971.82, 125.09, 33251.27)
            CFrameMon = CFrame.new(758.12, 181.47, 33321.24)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21252441406, 126.9760055542, 32852.83203125))
            end
        elseif ((Levels == 1350) or (Levels <= 1374) or (SelectMonster == "Arctic Warrior")) then
            Ms = "Arctic Warrior"
            NameQuest = "FrostQuest"
            QuestLv = 1
            NameMon = "Arctic Warrior"
            CFrameQ = CFrame.new(5667.31, 28.21, -6483.29)
            CFrameMon = CFrame.new(6105.41, 28.40, -6246.18)
            if (_G.AutoLevel and ((CFrameMon.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 20000)) then
                game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 6508.5581054688, 89.034996032715, - 132.83953857422))
            end
        elseif ((Levels == 1375) or (Levels <= 1424) or (SelectMonster == "Snow Lurker")) then
            Ms = "Snow Lurker"
            NameQuest = "FrostQuest"
            QuestLv = 2
            NameMon = "Snow Lurker"
            CFrameQ = CFrame.new(5667.31, 28.21, -6483.29)
            CFrameMon = CFrame.new(5532.41, 28.16, -6799.95)
        elseif ((Levels == 1425) or (Levels <= 1449) or (SelectMonster == "Sea Soldier")) then
            Ms = "Sea Soldier"
            NameQuest = "ForgottenQuest"
            QuestLv = 1
            NameMon = "Sea Soldier"
            CFrameQ = CFrame.new(-3053.46, 239.68, -10145.72)
            CFrameMon = CFrame.new(-3026.58, 6.15, -9618.11)
        elseif ((Levels >= 1450) or (SelectMonster == "Water Fighter")) then
            Ms = "Water Fighter"
            NameQuest = "ForgottenQuest"
            QuestLv = 2
            NameMon = "Water Fighter"
            CFrameQ = CFrame.new(-3053.46, 239.68, -10145.72)
            CFrameMon = CFrame.new(-3237.10, 298.70, -10546.46)
        end
    end
    if Sea3 then
        if ((Levels == 1500) or (Levels <= 1524) or (SelectMonster == "Pirate Millionaire")) then
            Ms = "Pirate Millionaire"
            NameQuest = "PiratePortQuest"
            QuestLv = 1
            NameMon = "Pirate Millionaire"
            CFrameQ = CFrame.new(- 450.1046447753906, 107.68145751953125, 5950.72607421875)
            CFrameMon = CFrame.new(- 193.99227905273438, 56.12502670288086, 5755.7880859375)
        elseif ((Levels == 1525) or (Levels <= 1574) or (SelectMonster == "Pistol Billionaire")) then
            Ms = "Pistol Billionaire"
            NameQuest = "PiratePortQuest"
            QuestLv = 2
            NameMon = "Pistol Billionaire"
            CFrameQ = CFrame.new(- 450.1046447753906, 107.68145751953125, 5950.72607421875)
            CFrameMon = CFrame.new(- 188.14462280273438, 84.49613189697266, 6337.0419921875)
        elseif ((Levels == 1575) or (Levels <= 1599) or (SelectMonster == "Dragon Crew Warrior")) then
            Ms = "Dragon Crew Warrior"
            NameQuest = "DragonCrewQuest"
            QuestLv = 1
            NameMon = "Dragon Crew Warrior"
            CFrameQ = CFrame.new(6735.11083984375, 126.99046325683594, - 711.0979614257812)
            CFrameMon = CFrame.new(6615.2333984375, 50.847679138183594, - 978.93408203125)
        elseif ((Levels == 1600) or (Levels <= 1624) or (SelectMonster == "Dragon Crew Archer")) then
            Ms = "Dragon Crew Archer"
            NameQuest = "DragonCrewQuest"
            QuestLv = 2
            NameMon = "Dragon Crew Archer"
            CFrameQ = CFrame.new(6735.11083984375, 126.99046325683594, - 711.0979614257812)
            CFrameMon = CFrame.new(6818.58935546875, 483.718994140625, 512.726806640625)
        elseif ((Levels == 1625) or (Levels <= 1649) or (SelectMonster == "Hydra Enforcer")) then
            Ms = "Hydra Enforcer"
            NameQuest = "VenomCrewQuest"
            QuestLv = 1
            NameMon = "Hydra Enforcer"
            CFrameQ = CFrame.new(5446.8793945313, 601.62945556641, 749.45672607422)
            CFrameMon = CFrame.new(4547.115234375, 1001.60205078125, 334.1954650878906)
        elseif ((Levels == 1650) or (Levels <= 1699) or (SelectMonster == "Venomous Assailant")) then
            Ms = "Venomous Assailant"
            NameQuest = "VenomCrewQuest"
            QuestLv = 2
            NameMon = "Venomous Assailant"
            CFrameQ = CFrame.new(5446.8793945313, 601.62945556641, 749.45672607422)
            CFrameMon = CFrame.new(4637.88525390625, 1077.85595703125, 882.4183959960938)
        elseif ((Levels == 1700) or (Levels <= 1724) or (SelectMonster == "Marine Commodore")) then
            Ms = "Marine Commodore"
            NameQuest = "MarineTreeIsland"
            QuestLv = 1
            NameMon = "Marine Commodore"
            CFrameQ = CFrame.new(2179.98828125, 28.731239318848, - 6740.0551757813)
            CFrameMon = CFrame.new(2198.0063476563, 128.71075439453, - 7109.5043945313)
        elseif ((Levels == 1725) or (Levels <= 1774) or (SelectMonster == "Marine Rear Admiral")) then
            Ms = "Marine Rear Admiral"
            NameQuest = "MarineTreeIsland"
            QuestLv = 2
            NameMon = "Marine Rear Admiral"
            CFrameQ = CFrame.new(2179.98828125, 28.731239318848, - 6740.0551757813)
            CFrameMon = CFrame.new(3294.3142089844, 385.41125488281, - 7048.6342773438)
        elseif ((Levels == 1775) or (Levels <= 1799) or (SelectMonster == "Fishman Raider")) then
            Ms = "Fishman Raider"
            NameQuest = "DeepForestIsland3"
            QuestLv = 1
            NameMon = "Fishman Raider"
            CFrameQ = CFrame.new(- 10582.759765625, 331.78845214844, - 8757.666015625)
            CFrameMon = CFrame.new(- 10553.268554688, 521.38439941406, - 8176.9458007813)
        elseif ((Levels == 1800) or (Levels <= 1824) or (SelectMonster == "Fishman Captain")) then
            Ms = "Fishman Captain"
            NameQuest = "DeepForestIsland3"
            QuestLv = 2
            NameMon = "Fishman Captain"
            CFrameQ = CFrame.new(- 10583.099609375, 331.78845214844, - 8759.4638671875)
            CFrameMon = CFrame.new(- 10789.401367188, 427.18637084961, - 9131.4423828125)
        elseif ((Levels == 1825) or (Levels <= 1849) or (SelectMonster == "Forest Pirate")) then
            Ms = "Forest Pirate"
            NameQuest = "DeepForestIsland"
            QuestLv = 1
            NameMon = "Forest Pirate"
            CFrameQ = CFrame.new(- 13232.662109375, 332.40396118164, - 7626.4819335938)
            CFrameMon = CFrame.new(- 13489.397460938, 400.30349731445, - 7770.251953125)
        elseif ((Levels == 1850) or (Levels <= 1899) or (SelectMonster == "Mythological Pirate")) then
            Ms = "Mythological Pirate"
            NameQuest = "DeepForestIsland"
            QuestLv = 2
            NameMon = "Mythological Pirate"
            CFrameQ = CFrame.new(- 13232.662109375, 332.40396118164, - 7626.4819335938)
            CFrameMon = CFrame.new(- 13508.616210938, 582.46228027344, - 6985.3037109375)
        elseif ((Levels == 1900) or (Levels <= 1924) or (SelectMonster == "Jungle Pirate")) then
            Ms = "Jungle Pirate"
            NameQuest = "DeepForestIsland2"
            QuestLv = 1
            NameMon = "Jungle Pirate"
            CFrameQ = CFrame.new(- 12682.096679688, 390.88653564453, - 9902.1240234375)
            CFrameMon = CFrame.new(- 12267.103515625, 459.75262451172, - 10277.200195313)
        elseif ((Levels == 1925) or (Levels <= 1974) or (SelectMonster == "Musketeer Pirate")) then
            Ms = "Musketeer Pirate"
            NameQuest = "DeepForestIsland2"
            QuestLv = 2
            NameMon = "Musketeer Pirate"
            CFrameQ = CFrame.new(- 12682.096679688, 390.88653564453, - 9902.1240234375)
            CFrameMon = CFrame.new(- 13291.5078125, 520.47338867188, - 9904.638671875)
        elseif ((Levels == 1975) or (Levels <= 1999) or (SelectMonster == "Reborn Skeleton")) then
            Ms = "Reborn Skeleton"
            NameQuest = "HauntedQuest1"
            QuestLv = 1
            NameMon = "Reborn Skeleton"
            CFrameQ = CFrame.new(- 9480.80762, 142.130661, 5566.37305, - 0.00655503059, 4.5295423e-8, - 0.999978542, 2.0492047e-8, 1, 4.5162068e-8, 0.999978542, - 2.0195568e-8, - 0.00655503059)
            CFrameMon = CFrame.new(- 8761.77148, 183.431747, 6168.33301, 0.978073597, - 0.000013950732, - 0.208259016, - 0.0000010807393, 1, - 0.00007206303, 0.208259016, 0.00007070804, 0.978073597)
        elseif ((Levels == 2000) or (Levels <= 2024) or (SelectMonster == "Living Zombie")) then
            Ms = "Living Zombie"
            NameQuest = "HauntedQuest1"
            QuestLv = 2
            NameMon = "Living Zombie"
            CFrameQ = CFrame.new(- 9480.80762, 142.130661, 5566.37305, - 0.00655503059, 4.5295423e-8, - 0.999978542, 2.0492047e-8, 1, 4.5162068e-8, 0.999978542, - 2.0195568e-8, - 0.00655503059)
            CFrameMon = CFrame.new(- 10103.7529, 238.565979, 6179.75977, 0.999474227, 2.7754714e-8, 0.0324240364, - 2.5800633e-8, 1, - 6.068485e-8, - 0.0324240364, 5.981639e-8, 0.999474227)
        elseif ((Levels == 2025) or (Levels <= 2049) or (SelectMonster == "Demonic Soul")) then
            Ms = "Demonic Soul"
            NameQuest = "HauntedQuest2"
            QuestLv = 1
            NameMon = "Demonic Soul"
            CFrameQ = CFrame.new(- 9516.9931640625, 178.00651550293, 6078.4653320313)
            CFrameMon = CFrame.new(- 9712.03125, 204.69589233398, 6193.322265625)
        elseif ((Levels == 2050) or (Levels <= 2074) or (SelectMonster == "Posessed Mummy")) then
            Ms = "Posessed Mummy"
            NameQuest = "HauntedQuest2"
            QuestLv = 2
            NameMon = "Posessed Mummy"
            CFrameQ = CFrame.new(- 9516.9931640625, 178.00651550293, 6078.4653320313)
            CFrameMon = CFrame.new(- 9545.7763671875, 69.619895935059, 6339.5615234375)
        elseif ((Levels == 2075) or (Levels <= 2099) or (SelectMonster == "Peanut Scout")) then
            Ms = "Peanut Scout"
            NameQuest = "NutsIslandQuest"
            QuestLv = 1
            NameMon = "Peanut Scout"
            CFrameQ = CFrame.new(- 2105.53198, 37.2495995, - 10195.5088, - 0.766061664, 0, - 0.642767608, 0, 1, 0, 0.642767608, 0, - 0.766061664)
            CFrameMon = CFrame.new(- 2150.587890625, 122.49767303467, - 10358.994140625)
        elseif ((Levels == 2100) or (Levels <= 2124) or (SelectMonster == "Peanut President")) then
            Ms = "Peanut President"
            NameQuest = "NutsIslandQuest"
            QuestLv = 2
            NameMon = "Peanut President"
            CFrameQ = CFrame.new(- 2105.53198, 37.2495995, - 10195.5088, - 0.766061664, 0, - 0.642767608, 0, 1, 0, 0.642767608, 0, - 0.766061664)
            CFrameMon = CFrame.new(- 2150.587890625, 122.49767303467, - 10358.994140625)
        elseif ((Levels == 2125) or (Levels <= 2149) or (SelectMonster == "Ice Cream Chef")) then
            Ms = "Ice Cream Chef"
            NameQuest = "IceCreamIslandQuest"
            QuestLv = 1
            NameMon = "Ice Cream Chef"
            CFrameQ = CFrame.new(- 819.376709, 64.9259796, - 10967.2832, - 0.766061664, 0, 0.642767608, 0, 1, 0, - 0.642767608, 0, - 0.766061664)
            CFrameMon = CFrame.new(- 789.941528, 209.382889, - 11009.9805, - 0.0703101531, "-0", - 0.997525156, "-0", 1.00000012, "-0", 0.997525275, 0, - 0.0703101456)
        elseif ((Levels == 2150) or (Levels <= 2199) or (SelectMonster == "Ice Cream Commander")) then
            Ms = "Ice Cream Commander"
            NameQuest = "IceCreamIslandQuest"
            QuestLv = 2
            NameMon = "Ice Cream Commander"
            CFrameQ = CFrame.new(- 819.376709, 64.9259796, - 10967.2832, - 0.766061664, 0, 0.642767608, 0, 1, 0, - 0.642767608, 0, - 0.766061664)
            CFrameMon = CFrame.new(- 789.941528, 209.382889, - 11009.9805, - 0.0703101531, "-0", - 0.997525156, "-0", 1.00000012, "-0", 0.997525275, 0, - 0.0703101456)
        elseif ((Levels == 2200) or (Levels <= 2224) or (SelectMonster == "Cookie Crafter")) then
            Ms = "Cookie Crafter"
            NameQuest = "CakeQuest1"
            QuestLv = 1
            NameMon = "Cookie Crafter"
            CFrameQ = CFrame.new(- 2022.29858, 36.9275894, - 12030.9766, - 0.961273909, 0, - 0.275594592, 0, 1, 0, 0.275594592, 0, - 0.961273909)
            CFrameMon = CFrame.new(- 2321.71216, 36.699482, - 12216.7871, - 0.780074954, 0, 0.625686109, 0, 1, 0, - 0.625686109, 0, - 0.780074954)
        elseif ((Levels == 2225) or (Levels <= 2249) or (SelectMonster == "Cake Guard")) then
            Ms = "Cake Guard"
            NameQuest = "CakeQuest1"
            QuestLv = 2
            NameMon = "Cake Guard"
            CFrameQ = CFrame.new(- 2022.29858, 36.9275894, - 12030.9766, - 0.961273909, 0, - 0.275594592, 0, 1, 0, 0.275594592, 0, - 0.961273909)
            CFrameMon = CFrame.new(- 1418.11011, 36.6718941, - 12255.7324, 0.0677844882, 0, 0.997700036, 0, 1, 0, - 0.997700036, 0, 0.0677844882)
        elseif ((Levels == 2250) or (Levels <= 2274) or (SelectMonster == "Baking Staff")) then
            Ms = "Baking Staff"
            NameQuest = "CakeQuest2"
            QuestLv = 1
            NameMon = "Baking Staff"
            CFrameQ = CFrame.new(- 1928.31763, 37.7296638, - 12840.626, 0.951068401, "-0", - 0.308980465, 0, 1, "-0", 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(- 1980.43848, 36.6716766, - 12983.8418, - 0.254443765, 0, - 0.967087567, 0, 1, 0, 0.967087567, 0, - 0.254443765)
        elseif ((Levels == 2275) or (Levels <= 2299) or (SelectMonster == "Head Baker")) then
            Ms = "Head Baker"
            NameQuest = "CakeQuest2"
            QuestLv = 2
            NameMon = "Head Baker"
            CFrameQ = CFrame.new(- 1928.31763, 37.7296638, - 12840.626, 0.951068401, "-0", - 0.308980465, 0, 1, "-0", 0.308980465, 0, 0.951068401)
            CFrameMon = CFrame.new(- 2251.5791, 52.2714615, - 13033.3965, - 0.991971016, 0, - 0.126466095, 0, 1, 0, 0.126466095, 0, - 0.991971016)
        elseif ((Levels == 2300) or (Levels <= 2324) or (SelectMonster == "Cocoa Warrior")) then
            Ms = "Cocoa Warrior"
            NameQuest = "ChocQuest1"
            QuestLv = 1
            NameMon = "Cocoa Warrior"
            CFrameQ = CFrame.new(231.75, 23.9003029, - 12200.292, - 1, 0, 0, 0, 1, 0, 0, 0, - 1)
            CFrameMon = CFrame.new(167.978516, 26.2254658, - 12238.874, - 0.939700961, 0, 0.341998369, 0, 1, 0, - 0.341998369, 0, - 0.939700961)
        elseif ((Levels == 2325) or (Levels <= 2349) or (SelectMonster == "Chocolate Bar Battler")) then
            Ms = "Chocolate Bar Battler"
            NameQuest = "ChocQuest1"
            QuestLv = 2
            NameMon = "Chocolate Bar Battler"
            CFrameQ = CFrame.new(231.75, 23.9003029, - 12200.292, - 1, 0, 0, 0, 1, 0, 0, 0, - 1)
            CFrameMon = CFrame.new(701.312073, 25.5824986, - 12708.2148, - 0.342042685, 0, - 0.939684391, 0, 1, 0, 0.939684391, 0, - 0.342042685)
        elseif ((Levels == 2350) or (Levels <= 2374) or (SelectMonster == "Sweet Thief")) then
            Ms = "Sweet Thief"
            NameQuest = "ChocQuest2"
            QuestLv = 1
            NameMon = "Sweet Thief"
            CFrameQ = CFrame.new(151.198242, 23.8907146, - 12774.6172, 0.422592998, 0, 0.906319618, 0, 1, 0, - 0.906319618, 0, 0.422592998)
            CFrameMon = CFrame.new(- 140.258301, 25.5824986, - 12652.3115, 0.173624337, "-0", - 0.984811902, 0, 1, "-0", 0.984811902, 0, 0.173624337)
        elseif ((Levels == 2375) or (Levels <= 2400) or (SelectMonster == "Candy Rebel")) then
            Ms = "Candy Rebel"
            NameQuest = "ChocQuest2"
            QuestLv = 2
            NameMon = "Candy Rebel"
            CFrameQ = CFrame.new(151.198242, 23.8907146, - 12774.6172, 0.422592998, 0, 0.906319618, 0, 1, 0, - 0.906319618, 0, 0.422592998)
            CFrameMon = CFrame.new(47.9231453, 25.5824986, - 13029.2402, - 0.819156051, 0, - 0.573571265, 0, 1, 0, 0.573571265, 0, - 0.819156051)
        elseif ((Levels == 2400) or (Levels <= 2424) or (SelectMonster == "Candy Pirate")) then
            Ms = "Candy Pirate"
            NameQuest = "CandyQuest1"
            QuestLv = 1
            NameMon = "Candy Pirate"
            CFrameQ = CFrame.new(- 1149.328, 13.5759039, - 14445.6143, - 0.156446099, 0, - 0.987686574, 0, 1, 0, 0.987686574, 0, - 0.156446099)
            CFrameMon = CFrame.new(- 1437.56348, 17.1481285, - 14385.6934, 0.173624337, "-0", - 0.984811902, 0, 1, "-0", 0.984811902, 0, 0.173624337)
        elseif ((Levels == 2425) or (Levels <= 2449) or (SelectMonster == "Snow Demon")) then
            Ms = "Snow Demon"
            NameQuest = "CandyQuest1"
            QuestLv = 2
            NameMon = "Snow Demon"
            CFrameQ = CFrame.new(- 1149.328, 13.5759039, - 14445.6143, - 0.156446099, 0, - 0.987686574, 0, 1, 0, 0.987686574, 0, - 0.156446099)
            CFrameMon = CFrame.new(- 916.222656, 17.1481285, - 14638.8125, 0.866007268, 0, 0.500031412, 0, 1, 0, - 0.500031412, 0, 0.866007268)
        elseif ((Levels == 2450) or (Levels <= 2474) or (SelectMonster == "Isle Outlaw")) then
            Ms = "Isle Outlaw"
            NameQuest = "TikiQuest1"
            QuestLv = 1
            NameMon = "Isle Outlaw"
            CFrameQ = CFrame.new(- 16549.890625, 55.68635559082031, - 179.91360473632812)
            CFrameMon = CFrame.new(- 16162.8193359375, 11.6863374710083, - 96.45481872558594)
        elseif ((Levels == 2475) or (Levels <= 2499) or (SelectMonster == "Island Boy")) then
            Ms = "Island Boy"
            NameQuest = "TikiQuest1"
            QuestLv = 2
            NameMon = "Island Boy"
            CFrameQ = CFrame.new(- 16549.890625, 55.68635559082031, - 179.91360473632812)
            CFrameMon = CFrame.new(- 16357.3125, 20.632822036743164, 1005.64892578125)
        elseif ((Levels == 2500) or (Levels <= 2524) or (SelectMonster == "Sun-kissed Warrior")) then
            Ms = "Sun-kissed Warrior"
            NameQuest = "TikiQuest2"
            QuestLv = 1
            NameMon = "Sun-kissed Warrior"
            CFrameQ = CFrame.new(- 16541.021484375, 54.77081298828125, 1051.461181640625)
            CFrameMon = CFrame.new(- 16357.3125, 20.632822036743164, 1005.64892578125)
        elseif ((Levels == 2525) or (Levels <= 2549) or (SelectMonster == "Isle Champion")) then
            Ms = "Isle Champion"
            NameQuest = "TikiQuest2"
            QuestLv = 2
            NameMon = "Isle Champion"
            CFrameQ = CFrame.new(- 16541.021484375, 54.77081298828125, 1051.461181640625)
            CFrameMon = CFrame.new(- 16848.94140625, 21.68633460998535, 1041.4490966796875)
        elseif ((Levels == 2550) or (Levels <= 2574) or (SelectMonster == "Serpent Hunter")) then
            Ms = "Serpent Hunter"
            NameQuest = "TikiQuest3"
            QuestLv = 1
            NameMon = "Serpent Hunter"
            CFrameQ = CFrame.new(- 16665.19140625, 104.59640502929688, 1579.6943359375)
            CFrameMon = CFrame.new(- 16621.4140625, 121.40631103515625, 1290.6881103515625)
        elseif ((Levels == 2575) or (Levels <= 2599) or (SelectMonster == "Skull Slayer") or (Levels == 2600)) then
            Ms = "Skull Slayer"
            NameQuest = "TikiQuest3"
            QuestLv = 2
            NameMon = "Skull Slayer"
            CFrameQ = CFrame.new(- 16665.19140625, 104.59640502929688, 1579.6943359375)
            CFrameMon = CFrame.new(- 16811.5703125, 84.625244140625, 1542.235107421875)
       elseif ((Levels == 2600) or (Levels <= 2799) or (SelectMonster == "Sea Chanter") or (Levels == 2800)) then
            Ms = "Sea Chanter"
            NameQuest = "SubmergedQuest2"
            QuestLv = 2
            NameMon = "Sea Chanter"
            CFrameQ = CFrame.new(10883.5986, -2086.88892, 10034.0195)
            CFrameMon = CFrame.new(10816.8477, -2088.41479, 10082.3506)
        end
    end
    return Ms, NameQuest, QuestLv, NameMon, CFrameQ, CFrameMon
end



function CheckBossQuest()
    if Sea1 then
        if (SelectBoss == "The Gorilla King") then
            BossMon = "The Gorilla King";
            NameBoss = "The Gorrila King";
            NameQuestBoss = "JungleQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$2,000\n7,000 Exp.";
            CFrameQBoss = CFrame.new(- 1601.6553955078, 36.85213470459, 153.38809204102);
            CFrameBoss = CFrame.new(- 1088.75977, 8.13463783, - 488.559906, - 0.707134247, 0, 0.707079291, 0, 1, 0, - 0.707079291, 0, - 0.707134247);
        elseif (SelectBoss == "Bobby") then
            BossMon = "Bobby";
            NameBoss = "Bobby";
            NameQuestBoss = "BuggyQuest1";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$8,000\n35,000 Exp.";
            CFrameQBoss = CFrame.new(- 1140.1761474609, 4.752049446106, 3827.4057617188);
            CFrameBoss = CFrame.new(- 1087.3760986328, 46.949409484863, 4040.1462402344);
        elseif (SelectBoss == "The Saw") then
            BossMon = "The Saw";
            NameBoss = "The Saw";
            CFrameBoss = CFrame.new(- 784.89715576172, 72.427383422852, 1603.5822753906);
        elseif (SelectBoss == "Yeti") then
            BossMon = "Yeti";
            NameBoss = "Yeti";
            NameQuestBoss = "SnowQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$10,000\n180,000 Exp.";
            CFrameQBoss = CFrame.new(1386.8073730469, 87.272789001465, - 1298.3576660156);
            CFrameBoss = CFrame.new(1218.7956542969, 138.01184082031, - 1488.0262451172);
        elseif (SelectBoss == "Mob Leader") then
            BossMon = "Mob Leader";
            NameBoss = "Mob Leader";
            CFrameBoss = CFrame.new(- 2844.7307128906, 7.4180502891541, 5356.6723632813);
        elseif (SelectBoss == "Vice Admiral") then
            BossMon = "Vice Admiral";
            NameBoss = "Vice Admiral";
            NameQuestBoss = "MarineQuest2";
            QuestLvBoss = 2;
            RewardBoss = "Reward:\n$10,000\n180,000 Exp.";
            CFrameQBoss = CFrame.new(- 5036.2465820313, 28.677835464478, 4324.56640625);
            CFrameBoss = CFrame.new(- 5006.5454101563, 88.032081604004, 4353.162109375);
        elseif (SelectBoss == "Saber Expert") then
            NameBoss = "Saber Expert";
            BossMon = "Saber Expert";
            CFrameBoss = CFrame.new(- 1458.89502, 29.8870335, - 50.633564);
        elseif (SelectBoss == "Warden") then
            BossMon = "Warden";
            NameBoss = "Warden";
            NameQuestBoss = "ImpelQuest";
            QuestLvBoss = 1;
            RewardBoss = "Reward:\n$6,000\n850,000 Exp.";
            CFrameBoss = CFrame.new(5278.04932, 2.15167475, 944.101929, 0.220546961, - 0.000004499464, 0.975376427, - 0.000019541258, 1, 0.000009031621, - 0.975376427, - 0.000021051976, 0.220546961);
            CFrameQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, - 0.731384635, 0, 0.681965172, 0, 1, 0, - 0.681965172, 0, - 0.731384635);
        elseif (SelectBoss == "Chief Warden") then
            BossMon = "Chief Warden";
            NameBoss = "Chief Warden";
            NameQuestBoss = "ImpelQuest";
            QuestLvBoss = 2;
            RewardBoss = "Reward:\n$10,000\n1,000,000 Exp.";
            CFrameBoss = CFrame.new(5206.92578, 0.997753382, 814.976746, 0.342041343, - 0.00062915677, 0.939684749, 0.00191645394, 0.999998152, - 0.000028042234, - 0.939682961, 0.00181045406, 0.342041939);
            CFrameQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, - 0.731384635, 0, 0.681965172, 0, 1, 0, - 0.681965172, 0, - 0.731384635);
        elseif (SelectBoss == "Swan") then
            BossMon = "Swan";
            NameBoss = "Swan";
            NameQuestBoss = "ImpelQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$15,000\n1,600,000 Exp.";
            CFrameBoss = CFrame.new(5325.09619, 7.03906584, 719.570679, - 0.309060812, 0, 0.951042235, 0, 1, 0, - 0.951042235, 0, - 0.309060812);
            CFrameQBoss = CFrame.new(5191.86133, 2.84020686, 686.438721, - 0.731384635, 0, 0.681965172, 0, 1, 0, - 0.681965172, 0, - 0.731384635);
        elseif (SelectBoss == "Magma Admiral") then
            BossMon = "Magma Admiral";
            NameBoss = "Magma Admiral";
            NameQuestBoss = "MagmaQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$15,000\n2,800,000 Exp.";
            CFrameQBoss = CFrame.new(- 5314.6220703125, 12.262420654297, 8517.279296875);
            CFrameBoss = CFrame.new(- 5765.8969726563, 82.92064666748, 8718.3046875);
        elseif (SelectBoss == "Fishman Lord") then
            BossMon = "Fishman Lord";
            NameBoss = "Fishman Lord";
            NameQuestBoss = "FishmanQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$15,000\n4,000,000 Exp.";
            CFrameQBoss = CFrame.new(61122.65234375, 18.497442245483, 1569.3997802734);
            CFrameBoss = CFrame.new(61260.15234375, 30.950881958008, 1193.4329833984);
        elseif (SelectBoss == "Wysper") then
            BossMon = "Wysper";
            NameBoss = "Wysper";
            NameQuestBoss = "SkyExp1Quest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$15,000\n4,800,000 Exp.";
            CFrameQBoss = CFrame.new(- 7861.947265625, 5545.517578125, - 379.85974121094);
            CFrameBoss = CFrame.new(- 7866.1333007813, 5576.4311523438, - 546.74816894531);
        elseif (SelectBoss == "Thunder God") then
            BossMon = "Thunder God";
            NameBoss = "Thunder God";
            NameQuestBoss = "SkyExp2Quest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$20,000\n5,800,000 Exp.";
            CFrameQBoss = CFrame.new(- 7903.3828125, 5635.9897460938, - 1410.923828125);
            CFrameBoss = CFrame.new(- 7994.984375, 5761.025390625, - 2088.6479492188);
        elseif (SelectBoss == "Cyborg") then
            BossMon = "Cyborg";
            NameBoss = "Cyborg";
            NameQuestBoss = "FountainQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$20,000\n7,500,000 Exp.";
            CFrameQBoss = CFrame.new(5258.2788085938, 38.526931762695, 4050.044921875);
            CFrameBoss = CFrame.new(6094.0249023438, 73.770050048828, 3825.7348632813);
        elseif (SelectBoss == "Ice Admiral") then
            BossMon = "Ice Admiral";
            NameBoss = "Ice Admiral";
            CFrameBoss = CFrame.new(1266.08948, 26.1757946, - 1399.57678, - 0.573599219, 0, - 0.81913656, 0, 1, 0, 0.81913656, 0, - 0.573599219);
        elseif (SelectBoss == "Greybeard") then
            BossMon = "Greybeard";
            NameBoss = "Greybeard";
            CFrameBoss = CFrame.new(- 5081.3452148438, 85.221641540527, 4257.3588867188);
        end
    end
    if Sea2 then
        if (SelectBoss == "Diamond") then
            BossMon = "Diamond";
            NameBoss = "Diamond";
            NameQuestBoss = "Area1Quest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$25,000\n9,000,000 Exp.";
            CFrameQBoss = CFrame.new(-429.79, 73.14, 1834.38)
            CFrameBoss = CFrame.new(-1604.47, 198.62, 6.21)
        elseif (SelectBoss == "Jeremy") then
            BossMon = "Jeremy";
            NameBoss = "Jeremy";
            NameQuestBoss = "Area2Quest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$25,000\n11,500,000 Exp.";
            CFrameQBoss = CFrame.new(639.88, 73.10, 919.07)
            CFrameBoss = CFrame.new(2272.66, 448.96, 703.29)
        elseif (SelectBoss == "Orbitus") then
            BossMon = "Orbitus";
            NameBoss = "Orbitus";
            NameQuestBoss = "MarineQuest3";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$25,000\n15,000,000 Exp.";
            CFrameQBoss = CFrame.new(-2442.32, 73.05, -3216.83)
            CFrameBoss = CFrame.new(-2183.08, 73.00, -4284.68)
        elseif (SelectBoss == "Don Swan") then
            BossMon = "Don Swan";
            NameBoss = "Don Swan";
            CFrameBoss = CFrame.new(2286.2004394531, 15.177839279175, 863.8388671875);
        elseif (SelectBoss == "Smoke Admiral") then
            BossMon = "Smoke Admiral";
            NameBoss = "Smoke Admiral";
            NameQuestBoss = "IceSideQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$20,000\n25,000,000 Exp.";
            CFrameQBoss = CFrame.new(- 5429.0473632813, 15.977565765381, - 5297.9614257813);
            CFrameBoss = CFrame.new(- 5275.1987304688, 20.757257461548, - 5260.6669921875);
        elseif (SelectBoss == "Awakened Ice Admiral") then
            BossMon = "Awakened Ice Admiral";
            NameBoss = "Awakened Ice Admiral";
            NameQuestBoss = "FrostQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$20,000\n36,000,000 Exp.";
            CFrameQBoss = CFrame.new(5668.9780273438, 28.519989013672, - 6483.3520507813);
            CFrameBoss = CFrame.new(6403.5439453125, 340.29766845703, - 6894.5595703125);
        elseif (SelectBoss == "Tide Keeper") then
            BossMon = "Tide Keeper";
            NameBoss = "Tide Keeper";
            NameQuestBoss = "ForgottenQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$12,500\n38,000,000 Exp.";
            CFrameQBoss = CFrame.new(- 3053.9814453125, 237.18954467773, - 10145.0390625);
            CFrameBoss = CFrame.new(- 3795.6423339844, 105.88877105713, - 11421.307617188);
        elseif (SelectBoss == "Darkbeard") then
            BossMon = "Darkbeard";
            NameBoss = "Darkbeard";
            CFrameMon = CFrame.new(3677.08203125, 62.751937866211, - 3144.8332519531);
        elseif (SelectBoss == "Cursed Captain") then
            BossMon = "Cursed Captain";
            NameBoss = "Cursed Captain";
            CFrameBoss = CFrame.new(916.928589, 181.092773, 33422);
        elseif (SelectBoss == "Order") then
            BossMon = "Order";
            NameBoss = "Order";
            CFrameBoss = CFrame.new(- 6217.2021484375, 28.047645568848, - 5053.1357421875);
        end
    end
    if Sea3 then
        if (SelectBoss == "Stone") then
            BossMon = "Stone";
            NameBoss = "Stone";
            NameQuestBoss = "PiratePortQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$25,000\n40,000,000 Exp.";
            CFrameQBoss = CFrame.new(- 289.76705932617, 43.819011688232, 5579.9384765625);
            CFrameBoss = CFrame.new(- 1027.6512451172, 92.404174804688, 6578.8530273438);
        elseif (SelectBoss == "Hydra Leader") then
            BossMon = "Hydra Leader";
            NameBoss = "Hydra Leader";
            NameQuestBoss = "VenomCrewQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$30,000\n52,000,000 Exp.";
            CFrameQBoss = CFrame.new(5445.9541015625, 601.62945556641, 751.43792724609);
            CFrameBoss = CFrame.new(5543.86328125, 668.97399902344, 199.0341796875);
        elseif (SelectBoss == "Kilo Admiral") then
            BossMon = "Kilo Admiral";
            NameBoss = "Kilo Admiral";
            NameQuestBoss = "MarineTreeIsland";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$35,000\n56,000,000 Exp.";
            CFrameQBoss = CFrame.new(2179.3010253906, 28.731239318848, - 6739.9741210938);
            CFrameBoss = CFrame.new(2764.2233886719, 432.46154785156, - 7144.4580078125);
        elseif (SelectBoss == "Captain Elephant") then
            BossMon = "Captain Elephant";
            NameBoss = "Captain Elephant";
            NameQuestBoss = "DeepForestIsland";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$40,000\n67,000,000 Exp.";
            CFrameQBoss = CFrame.new(- 13232.682617188, 332.40396118164, - 7626.01171875);
            CFrameBoss = CFrame.new(- 13376.7578125, 433.28689575195, - 8071.392578125);
        elseif (SelectBoss == "Beautiful Pirate") then
            BossMon = "Beautiful Pirate";
            NameBoss = "Beautiful Pirate";
            NameQuestBoss = "DeepForestIsland2";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$50,000\n70,000,000 Exp.";
            CFrameQBoss = CFrame.new(- 12682.096679688, 390.88653564453, - 9902.1240234375);
            CFrameBoss = CFrame.new(5283.609375, 22.56223487854, - 110.78285217285);
        elseif (SelectBoss == "Cake Queen") then
            BossMon = "Cake Queen";
            NameBoss = "Cake Queen";
            NameQuestBoss = "IceCreamIslandQuest";
            QuestLvBoss = 3;
            RewardBoss = "Reward:\n$30,000\n112,500,000 Exp.";
            CFrameQBoss = CFrame.new(- 819.376709, 64.9259796, - 10967.2832, - 0.766061664, 0, 0.642767608, 0, 1, 0, - 0.642767608, 0, - 0.766061664);
            CFrameBoss = CFrame.new(- 678.648804, 381.353943, - 11114.2012, - 0.908641815, 0.00149294338, 0.41757378, 0.00837114919, 0.999857843, 0.0146408929, - 0.417492568, 0.0167988986, - 0.90852499);
        elseif (SelectBoss == "Longma") then
            BossMon = "Longma";
            NameBoss = "Longma";
            CFrameBoss = CFrame.new(- 10238.875976563, 389.7912902832, - 9549.7939453125);
        elseif (SelectBoss == "Soul Reaper") then
            BossMon = "Soul Reaper";
            NameBoss = "Soul Reaper";
            CFrameBoss = CFrame.new(- 9524.7890625, 315.80429077148, 6655.7192382813);
        elseif (SelectBoss == "rip_indra True Form") then
            BossMon = "rip_indra True Form";
            NameBoss = "rip_indra True Form";
            CFrameBoss = CFrame.new(- 5415.3920898438, 505.74133300781, - 2814.0166015625);
        end
    end
    return BossMon, NameBoss, NameQuestBoss, QuestLvBoss, RewardBoss, CFrameQBoss, CFrameBoss
end



local CFrameNPC

local function GetArts(SelectA)
    CFrameNPC = nil
    if Sea1 then
        if SelectA == "BuyFishmanKarate" then
            CFrameNPC = CFrame.new(61714.73, 52.19, 875.27)
        elseif SelectA == "BuyBlackLeg" then
            CFrameNPC = CFrame.new(-992.63, 27.37, 4024.86)
        elseif SelectA == "BuyElectro" then
            CFrameNPC = CFrame.new(-4628.87, 13.46, -352.34)
        end
    end
    if Sea2 then
        if SelectA == "BlackbeardReward" then
            CFrameNPC = CFrame.new(700.59, 186.99, 656.22)
        elseif SelectA == "BuyDeathStep" then
            CFrameNPC = CFrame.new(6356.30, 296.66, -6764.50)
        elseif SelectA == "BuySuperhuman" then
            CFrameNPC = CFrame.new(1379.94, 247.46, -5189.83)
        elseif SelectA == "BuySharkmanKarate" then
            CFrameNPC = CFrame.new(-2602.80, 239.33, -10315.79)
        elseif SelectA == "BuyElectro" then
            CFrameNPC = CFrame.new(-4863.11, 35.07, -4768.97)
        elseif SelectA == "BuyFishmanKarate" then
            CFrameNPC = CFrame.new(-4953.30, 35.07, -4668.49)
        elseif SelectA == "BuyBlackLeg" then
            CFrameNPC = CFrame.new(-4754.12, 35.07, -4850.14)
        end
    end

    return CFrameNPC
end




local function firesignal(signal, ...)
    if type(getconnections) == "function" then
        for _, connection in ipairs(getconnections(signal)) do
            if connection.Function then
                task.spawn(connection.Function, ...)
            elseif connection.Fire then
                connection:Fire(...)
            end
        end
    end
end


firesignal(CommEEvent.OnClientEvent, "Notify", "<Color=Yellow>WELCOME TO Poraxy Hub<Color=/>")
firesignal(CommEEvent.OnClientEvent, "Notify", "<Color=Yellow>By Thuan69392<Color=/>")
firesignal(CommEEvent.OnClientEvent, "Notify", "<Color=Blue>Poraxy is Loading...<Color=/>")
firesignal(CommEEvent.OnClientEvent, "Notify", "<Color=Green>Load successfuly!<Color=/>")

local function Noclip()
    for _, parts in pairs(Character:GetChildren()) do
        if parts:IsA("BasePart") then
            parts.CanCollide = false
        end
    end
end

local function UnNoclip()
    for _, parts in pairs(Character:GetChildren()) do
        if parts:IsA("BasePart") then
            parts.CanCollide = true
        end
    end
end

RunService.Stepped:Connect(function()
    if (_G.StartTween or _G.AutoRengoku) and LocalPlayer.Character then
        for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

local function IsAlive()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    return hum ~= nil and root ~= nil and hum.Health > 0 and root == PlayerHUM
end

local function SafeTween(tween, root, duration)
    local function Wait()
        local start = os.clock()
        while (tween.PlaybackState == Enum.PlaybackState.Playing or tween.PlaybackState == Enum.PlaybackState.Delayed)
            and root.Parent and IsAlive() and os.clock() - start < duration + 1 do
            task.wait()
        end
        if not IsAlive() then tween:Cancel() end
    end
    return { Completed = { Wait = Wait, wait = Wait } }
end

_G.StartTween = false
_G.StopTween = false
local TweenSpeed = 185
local CurrentTween = nil

local function TweenToLocation(pos)
    if not IsAlive() then task.wait(0.5) return nil end
    _G.StopTween = false
    local PlayerHUMS = PlayerHUM
    local Speed = TweenSpeed

    if Speed > 185 then
        Speed = 185
    end


    local TweenInfos = TweenInfo.new(math.max((PlayerHUMS.Position - pos.Position).Magnitude / Speed, 0.015), Enum.EasingStyle.Linear)

    local Tween = TweenService:Create(PlayerHUMS, TweenInfos, {CFrame = pos})

    local LBV = PlayerHUMS:FindFirstChild("LBodyVel")
    _G.StartTween = true
    local ATT = PlayerHUMS:FindFirstChild("Atacc")
    if _G.StartTween == true and _G.StopTween == false then
        if not LBV then
            local Attachment = Instance.new("Attachment", PlayerHUMS)
            Attachment.Name = "Atacc"

            local lbv = Instance.new("LinearVelocity", PlayerHUMS)
            lbv.Attachment0 = Attachment
            lbv.VectorVelocity = Vector3.new(0,0,0)
            lbv.MaxForce = math.huge
            lbv.Name = "LBodyVel"

            local hum = PlayerHUMS.Parent:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = true end
        end
        if CurrentTween then CurrentTween:Cancel() end
        CurrentTween = Tween
        Noclip()
        Tween:Play()
    end

    Tween.Completed:Connect(function()
        if CurrentTween == Tween then
            _G.StartTween = false
        end
        if _G.StopTween == true then
            local LBV = PlayerHUMS:FindFirstChild("LBodyVel")
            local ATT = PlayerHUMS:FindFirstChild("Atacc")
            if LBV then LBV:Destroy() end
            if ATT then ATT:Destroy() end
        end
    end)

    return SafeTween(Tween, PlayerHUMS, TweenInfos.Time)
end

local function StopTween()
    TweenToLocation(PlayerHUM.CFrame)
    task.wait()
    _G.StartTween = false
end

local function EquipToolWithName(name)
    local Char = LocalPlayer.Character
    local Hum = Char:FindFirstChildOfClass("Humanoid")

    if Char:FindFirstChild(name) or LocalPlayer.Backpack:FindFirstChild(name) then
        local tool = LocalPlayer.Backpack:FindFirstChild(name)
        Hum:EquipTool(tool)
    end
end

local function EquipWeapon(tooltip)
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not char or not hum or hum.Health <= 0 or not tooltip then return end

	local targetTool
	for _, c in ipairs(char:GetChildren()) do
		if c:IsA("Tool") and c.ToolTip == tooltip then
			targetTool = c
			break
		end
	end

	if not targetTool then
		local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
		if backpack then
			if tooltip == "Blox Fruit" and SelectWeapon then
				local named = backpack:FindFirstChild(SelectWeapon)
				if named and named:IsA("Tool") then targetTool = named end
			end
			if not targetTool then
				for _, v in ipairs(backpack:GetChildren()) do
					if v:IsA("Tool") and v.ToolTip == tooltip then
						targetTool = v
						break
					end
				end
			end
		end
	end
	if not targetTool then return end

	SelectWeapon = targetTool.Name
	if targetTool.Parent == char then return end

	pcall(function() hum:UnequipTools() end)
	task.wait(0.05)
	pcall(function() hum:EquipTool(targetTool) end)
end

local function GetNearEnemy(list, folder)
    local Nil = nil
    local Characters = (LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()):GetPivot().Position

    for _, enemy in ipairs(folder) do
        if (not enemy:GetAttribute("IsBoat")) and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
            local Head = enemy:FindFirstChild("Head") or enemy:FindFirstChild("UpperTorso")
            if Head and (Characters - Head.Position).Magnitude < 50 then
                if enemy ~= Character then
                    if not Nil then
                        Nil = Head
                    else
                        table.insert(list, { enemy, Head })
                    end
                end
            end
        end
    end

    for _, playerss in pairs(Players:GetPlayers()) do
        if playerss.Character and playerss.Character:FindFirstChild("HumanoidRootPart") and playerss.Character:FindFirstChild("Humanoid") and playerss.Character.Humanoid.Health > 0 then
            local Headp = playerss.Character:FindFirstChild("Head")
            if Headp and (Characters - Headp.Position).Magnitude < 50 then
                if playerss.Character ~= LocalPlayer.Character then
                    if not Nil then Nil = Headp else table.insert(list, { playerss.Character, Headp }) end
                end
            end
        end
    end
    return Nil
end
print("Test 5")

local function GetEquipedTool()
    local Char = LocalPlayer.Character

    if not Char then return nil end

    for _, p in ipairs(Char:GetChildren()) do
        if p:IsA("Tool") then
            return p
        end
    end

    return nil
end

local function BusoEnabled()
    local char = LocalPlayer.Character
    if char and not char:FindFirstChild("HasBuso") then
        CommFEvent:InvokeServer("Buso")
    end
end

--[[
local function GetAttack()
    local List = {}
    local EFolder = game.workspace.Enemies:GetChildren()
    local enemy = GetNearEnemy(List, EFolder)

    if not enemy then return end
    local etool = GetEquipedTool()

    if not etool then return end

    local ok, err = pcall(function() 
        RegisterAttack:FireServer(9e-9)
        if RealSendHits then
            RealSendHits(enemy, List)
        else
            RegisterHit:FireServer(enemy, List)
        end
    end)
    if not ok then warn("Loi GetAttack:", err) end
end


local function GetAttack()
    local List = {}
    local EFolder = game.workspace.Enemies:GetChildren()
    local enemy = GetNearEnemy(List, EFolder)

    if not enemy then return end
    local etool = GetEquipedTool()

    if not etool then return end

    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local tapRemote = hum and hum:FindFirstChild("")
    if etool.ToolTip == "Blox Fruit" and tapRemote and tapRemote:IsA("RemoteFunction") then
        local rootChar = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if rootChar then
            local diff = Vector3.new(enemy.Position.X - rootChar.Position.X, 0, enemy.Position.Z - rootChar.Position.Z)
            local flatDir = diff.Magnitude > 0 and diff.Unit or rootChar.CFrame.LookVector
            task.spawn(function()
                pcall(function()
                    tapRemote:InvokeServer("TAP", flatDir, 1)
                end)
            end)
        end
        return
    end

    local ok, err = pcall(function() 
        RegisterAttack:FireServer(9e-9)
        if RealSendHits then
            RealSendHits(enemy, List)
        else
            RegisterHit:FireServer(enemy, List)
        end
    end)
    if not ok then warn("Loi GetAttack:", err) end
end
]]

local CachedTapRemote = nil
local CachedTapHum = nil
local LastWeaponMode = nil
local SwitchingFruit = false

local function SyncFruitSwitch()
	if SelectedWeapon == LastWeaponMode or SwitchingFruit then return end

	if SelectedWeapon ~= "Blox Fruit" then
		LastWeaponMode = SelectedWeapon
		return
	end

	SwitchingFruit = true
	CachedTapRemote = nil
	CachedTapHum = nil

	local char = LocalPlayer.Character or Character
	local hum = char and char:FindFirstChildOfClass("Humanoid") or Humanoid
	if hum then
		pcall(function() hum:UnequipTools() end)
		task.wait(0.08)
		EquipWeapon("Blox Fruit")
		local equipped = GetEquipedTool()
		if equipped and (equipped.ToolTip == "Blox Fruit" or SelectedWeapon == "Blox Fruit") then
			LastWeaponMode = SelectedWeapon
		end
	end

	SwitchingFruit = false
end

local function GetAttack()
SyncFruitSwitch()
	local List = {}
	local EFolder = workspace.Enemies:GetChildren()
	local enemy = GetNearEnemy(List, EFolder)
	if not enemy then return end

	local etool = GetEquipedTool()
	if not etool then return end

	local char = LocalPlayer.Character or Character
	local hum = char and char:FindFirstChildOfClass("Humanoid") or Humanoid
	local rootChar = char and char:FindFirstChild("HumanoidRootPart") or PlayerHUM
	local targetPart = enemy:IsA("BasePart") and enemy or enemy:FindFirstChild("HumanoidRootPart")

	local isFruitMode = (SelectedWeapon == "Blox Fruit") or (etool.ToolTip == "Blox Fruit")

	if isFruitMode and hum and rootChar and targetPart then
		local tapRemotes = {}
		for _, child in ipairs(hum:GetChildren()) do
			if child.Name == "" and child:IsA("RemoteFunction") then
				table.insert(tapRemotes, child)
			end
		end

		if #tapRemotes > 0 then
			local diff = Vector3.new(
				targetPart.Position.X - rootChar.Position.X,
				0,
				targetPart.Position.Z - rootChar.Position.Z
			)
			local flatDir = diff.Magnitude > 0 and diff.Unit or rootChar.CFrame.LookVector

			for _, rf in ipairs(tapRemotes) do
				task.spawn(function()
					pcall(function()
						rf:InvokeServer("TAP", flatDir, 1)
					end)
				end)
			end
			return
		end

		pcall(function()
			etool:Activate()
			if RegisterAttack then
				RegisterAttack:FireServer(0)
			end
			if RealSendHits then
				RealSendHits(enemy, List)
			elseif RegisterHit then
				RegisterHit:FireServer(enemy, List)
			end
		end)
		return
	end

	pcall(function()
		if RegisterAttack then
			RegisterAttack:FireServer(9e-9)
		end
		if RealSendHits then
			RealSendHits(enemy, List)
		elseif RegisterHit then
			RegisterHit:FireServer(enemy, List)
		end
	end)
end

local function GetMyBoat()
    local BoatF = game.workspace.Boats
    
    for _, boat in pairs(BoatF:GetChildren()) do
        if boat:IsA("Model") then
            if boat:FindFirstChild("Owner") and boat:FindFirstChild("Humanoid") and boat.Owner.Value == LocalPlayer.Name and boat.Humanoid.Value > 0 then
                local Vehicle = boat:FindFirstChildOfClass("VehicleSeat") or boat:FindFirstChild("VehicleSeat")
                return Vehicle
            end
        end
    end
    CommFEvent:InvokeServer("BuyBoat", "Dinghy")
    task.wait(2)
    return nil
end

local GiftFolder = workspace:FindFirstChild("ChristmasGiftBoxes")

local function GetNearGiftBox()
    local nearestPart = nil
    local minDist = math.huge
    local rootChar = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not GiftFolder or not rootChar then return nil end

    for _, box in ipairs(GiftFolder:GetChildren()) do
        if box:IsA("Model") then
            local targetPart = box:FindFirstChild("RootPart", true)
            if not (targetPart and targetPart:IsA("BasePart") and targetPart:HasTag("M1HitRegistry")) then
                targetPart = nil
                for _, desc in ipairs(box:GetDescendants()) do
                    if desc:IsA("BasePart") and desc:HasTag("M1HitRegistry") then
                        targetPart = desc
                        break
                    end
                end
            end

            if targetPart then
                local dist = (targetPart.Position - rootChar.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    nearestPart = targetPart
                end
            end
        end
    end

    return nearestPart
end

local function AttackGift()
    local nearPart = GetNearGiftBox()
    local et = GetEquipedTool()
    if not nearPart or not et then return end

    local rootChar = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if rootChar and (nearPart.Position - rootChar.Position).Magnitude <= 50 then
        pcall(function()
            RegisterAttack:FireServer(0)
            RegisterHit:FireServer(nearPart)
        end)
    end
end


StartLoop(function()
    while task.wait() do
        if SelectedWeapon == "Melee" then
            for _, we in pairs(LocalPlayer.Backpack:GetChildren()) do
                if we.ToolTip == "Melee" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(we.Name)) then
                        IsFruit = false
                        SelectWeapon = we.Name
                    end
                end
            end
        elseif SelectedWeapon == "Blox Fruit" then
            for _, fwe in pairs(LocalPlayer.Backpack:GetChildren()) do
                if fwe.ToolTip == "Blox Fruit" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(fwe.Name)) then
                        IsFruit = true
                        SelectWeapon = fwe.Name
                    end
                end
            end
        elseif SelectedWeapon == "Sword" then
            for _, swe in pairs(LocalPlayer.Backpack:GetChildren()) do
                if swe.ToolTip == "Sword" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(swe.Name)) then
                        IsFruit = false
                        SelectWeapon = swe.Name
                    end
                end
            end
        end
    end
end)


local WasFarming = false
StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoLevel == true then
            WasFarming = true
            pcall(function()
                local Ms, NameQuest, QuestLv, NameMon, CFrameQ, CFrameMon = CheckLevel()
                local QuestWin = LocalPlayer.PlayerGui.HUDRoot.Root.HUD.CoreSafeArea:FindFirstChild("QuestWindow")
                if not QuestWin or not QuestWin.Visible or (not string.find(string.lower(QuestWin.Title_1.Text), string.lower(NameMon))) then
                    if QuestWin and QuestWin.Visible then
                        CommFEvent:InvokeServer("AbandonQuest")
                        task.wait(0.3)
                    end
                    if (CFrameQ.Position - PlayerHUM.Position).Magnitude >= 5 then
                        local t = TweenToLocation(CFrameQ)
                        if t then t.Completed:Wait() end
                    else
                        CommFEvent:InvokeServer("StartQuest", NameQuest, QuestLv)
                        task.wait(0.8)
                    end
                else
                    local HaveEnemy = false
                    for _, enemy in pairs(game.workspace.Enemies:GetChildren()) do
                        if not _G.AutoLevel then break end
                        if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                            if enemy.Name == Ms then
                                local PosC = enemy.HumanoidRootPart.CFrame * DefaultPos
                                local tween = TweenToLocation(PosC)
                                if tween then tween.Completed:Wait() end
                                enemy.Humanoid.WalkSpeed = 0
                                enemy.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                HaveEnemy = true
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    PlayerHUM.CFrame = enemy.HumanoidRootPart.CFrame * DefaultPos
                                    GetAttack()
                                    BusoEnabled()
                                    BringMob = true
                                    local targetPos = enemy.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                    FarmPos = enemy.HumanoidRootPart.CFrame
                                    MonName = enemy.Name
                                until _G.AutoLevel == false or not enemy.Parent or enemy.Humanoid.Health <= 0 or not QuestWin.Parent or not IsAlive()
                                BringMob = false
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end
                                if not _G.AutoLevel then break end
                            end
                        end
                    end
                    if not HaveEnemy then
                        local FoundSpawn = false
                        for _, en in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
                            if string.find(en.Name, NameMon) then
                                local dist = (PlayerHUM.Position - en.Position).Magnitude
                                if dist > 25 and dist < 100 then
                                    FoundSpawn = true
                                    local t = TweenToLocation(en.CFrame * DefaultPos)
                                if t then t.Completed:Wait() end
                                    break
                               end
                            end
                        end
                        if not FoundSpawn and (CFrameMon.Position - PlayerHUM.Position).Magnitude > 10 then
                            local t = TweenToLocation(CFrameMon)
                            if t then t.Completed:Wait() end
                        end
                    end
                end
            end)
        elseif WasFarming == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            WasFarming = false
            BringMob = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.PlatformStand = false end
        end
    end
end)

_G.AutoFarmNearest = false
local Dissss = Distancesss
local Distancesss 

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoFarmNearest == true then
            pcall(function()
                local nearestEnemy = nil
                local minDist = Dissss or 5500

                for _, enemys in pairs(workspace.Enemies:GetChildren()) do
                    local hrp = enemys:FindFirstChild("HumanoidRootPart")
                    local hum = enemys:FindFirstChild("Humanoid")
                    if hrp and hum and hum.Health > 0 then
                        local dist = (PlayerHUM.Position - hrp.Position).Magnitude
                        if dist < minDist then
                            minDist = dist
                            nearestEnemy = enemys
                        end
                    end
                end

                if nearestEnemy then
                    local PosF = nearestEnemy.HumanoidRootPart.CFrame * DefaultPos
                    local Tween = TweenToLocation(PosF)
                    if Tween then Tween.Completed:Wait() end
                    nearestEnemy.Humanoid.WalkSpeed = 0
                    nearestEnemy.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
                    repeat
                        task.wait(_G.FastAttack)
                        EquipWeapon(SelectedWeapon)
                        PlayerHUM.CFrame = nearestEnemy.HumanoidRootPart.CFrame * DefaultPos
                        GetAttack()
                        BusoEnabled()
                        BringMob = true
                        local targetPos = nearestEnemy.HumanoidRootPart.CFrame * DefaultPos
                        if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                            TweenToLocation(targetPos)
                        end
                        FarmPos = nearestEnemy.HumanoidRootPart.CFrame
                        MonName = nearestEnemy.Name
                    until _G.AutoFarmNearest == false or not nearestEnemy.Parent or nearestEnemy.Humanoid.Health <= 0 or (PlayerHUM.Position - nearestEnemy.HumanoidRootPart.Position).Magnitude > (Dissss or 5500) or not IsAlive()
                    local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                    local AT = PlayerHUM:FindFirstChild("Atacc")
                    if BLV then BLV:Destroy() end
                    if AT then AT:Destroy() end
                    BringMob = false
                end
            end)
        end
    end
end)

_G.BringMob = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.BringMob == true and BringMob == true then
            pcall(function()
                sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
                for _, enemys in pairs(game.workspace.Enemies:GetChildren()) do
                    if enemys:FindFirstChild("HumanoidRootPart") and enemys:FindFirstChild("Humanoid") and enemys.Humanoid.Health > 0 then
                        if (PlayerHUM.Position - enemys.HumanoidRootPart.Position).Magnitude < 350 then
                            if enemys.Name == MonName then
                                local EH = enemys.HumanoidRootPart
                                local EHM = enemys.Humanoid
                                EH.CFrame = FarmPos
                                EH.CanCollide = false
                                EHM.WalkSpeed = 0
                                if EHM:FindFirstChild("Animator") then
                                    EHM.Animator:Destroy() 
                                end
                            end
                        end
                    end
                end
            end)
        end
    end
end)

_G.AutoChest = false
local GetChest = false
StartLoop(function()
    while task.wait(0.1) do
        if _G.AutoChest == true then
            GetChest = true
            pcall(function()
                local CharDis = Character:GetPivot().Position
                local minDis, NearChest = math.huge, nil
                local ChestTag = CollectionService:GetTagged("_ChestTagged")

                for num = 1, # ChestTag do
                    local ChestL = ChestTag[num]
                    local Distance = (ChestL:GetPivot().Position - CharDis).Magnitude
                    if (not ChestL:GetAttribute("IsDisabled")) and (Distance < minDis) then
                       minDis, NearChest = Distance, ChestL 
                    end
                end
                if NearChest then
                    local ChestCFrame = CFrame.new(NearChest:GetPivot().Position)
                    local tween = TweenToLocation(ChestCFrame)
                    if tween then
                        tween.Completed:Wait()
                    end
                else
                    local Atacc = PlayerHUM:FindFirstChild("Atacc")
                    local BVL = PlayerHUM:FindFirstChild("LBodyVel")

                    if BVL then BVL:Destroy() end
                    if Atacc then Atacc:Destroy() end
                end
            end)
        elseif GetChest == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            GetChest = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.ESPChest = false
_G.ESPPlayer = false
_G.ESPFlower = false
_G.ESPFruit = false
_G.ESPIsland = false

local function CreateESP(object, color, types)
    if not object or object:FindFirstChild("CustomESP_Highlight") then return end

    local Highlight = Instance.new("Highlight")
    Highlight.Name = "CustomESP_Highlight"
    Highlight.FillColor = color
    Highlight.OutlineColor = color
    Highlight.FillTransparency = 0.5
    Highlight.OutlineTransparency = 0
    Highlight.Parent = object

    local bill = Instance.new("BillboardGui")
    bill.Name = "CustomESP_Bill"
    bill.Adornee = object:FindFirstChild("HumanoidRootPart") or object:FindFirstChild("Handle") or object
    bill.Size = UDim2.new(0, 200, 0, 50)
    bill.StudsOffset = Vector3.new(0, 2.5, 0)
    bill.AlwaysOnTop = true
    bill.Parent = object

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.TextColor3 = color
    text.TextStrokeTransparency = 0 
    text.TextSize = 14
    text.Font = Enum.Font.GothamBold
    text.Parent = bill
    
    Highlight:SetAttribute("ESPType", types)
    bill:SetAttribute("ESPType", types)

    local connection
    connection = RunService.Heartbeat:Connect(function()
        if not object or not object.Parent or not bill.Parent then
            if connection then connection:Disconnect() end
            return
        end
        if not PlayerHUM or not PlayerHUM.Parent then return end

        local dist = math.floor((object:GetPivot().Position - PlayerHUM.Position).Magnitude)

        if types == "Fruit" then
            text.Text = "Fruit: " .. object.Name .. "\n[" .. dist .. "m]"
        elseif types == "Player" then
            local hum = object:FindFirstChildOfClass("Humanoid")
            local hp = hum and math.floor(hum.Health) or 0
            text.Text = object.Name .. " [" .. hp .. " HP]\n[" .. dist .. "m]"
        elseif types == "Flower" then
            text.Text = "Flower: " .. object.Name .. "\n[" .. dist .. "m]"
        elseif types == "Chest" then
            text.Text = "Chest\n[" .. dist .. "m]"
        elseif types == "Island" then
            text.Text = "Island: " .. object.Name .. "\n[" .. dist .. "m]"
        end
    end)
end

local function DeleteESP(types)
    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name == "CustomESP_Highlight" or v.Name == "CustomESP_Bill" then
            if not types or v:GetAttribute("ESPType") == types then
                v:Destroy()
            end
        end
    end
end



StartLoop(function()
    while task.wait(0.5) do
        if (_G.ESPPlayer == true) then
            local Color = nil
            for _, playerssss in pairs(Players:GetPlayers()) do
                if playerssss ~= LocalPlayer and playerssss.Character then
                    if playerssss.Character:FindFirstChild("HumanoidRootPart") and playerssss.Character:FindFirstChild("Humanoid") and playerssss.Character.Humanoid.Health > 0 then
                        if playerssss.Team == LocalPlayer.Team then
                            Color = Color3.fromRGB(0, 0, 254)
                        else
                            Color = Color3.fromRGB(255,0,0)
                        end
                        CreateESP(playerssss.Character, Color, "Player")
                    end
                end
            end
        else
            DeleteESP("Player")
        end
        if _G.ESPChest == true then
           local ChestTag = game:GetService("CollectionService"):GetTagged("_ChestTagged")
           for _, chest in pairs(ChestTag) do
               if not chest:GetAttribute("IsDisabled") then
                    CreateESP(chest, Color3.fromRGB(255, 215, 0), "Chest") 
                else
                    if chest:FindFirstChild("CustomESP_Highlight") then
                        chest.CustomESP_Highlight:Destroy()
                    end
                    if chest:FindFirstChild("CustomESP_Bill") then
                        chest.CustomESP_Bill:Destroy()
                    end
                end
            end
        end
        if _G.ESPFruit == true then
            for _, fr in pairs(game.workspace:GetChildren()) do
                if string.find(fr.Name, "Fruit") then
                    if fr:IsA("Tool") and fr:FindFirstChild("Handle") then
                        --local handleF = fr:FindFirstChild("Handle")
                        CreateESP(fr, Color3.fromRGB(255,255,255), "Fruit")
                    end
                end
            end
        end

        if _G.ESPFlower == true then
            for _, flower in ipairs(workspace:GetChildren()) do
                if flower.Name == "Flower1" then
                    if flower.Transparency == 0 then 
                        local f1color = Color3.fromRGB(164, 245, 255)
                        CreateESP(flower, f1color, "Flower")
                    end
                elseif flower.Name == "Flower2" then
                    if flower.Transparency == 0 then 
                        local f2color = Color3.fromRGB(255, 201, 201)
                        CreateESP(flower, f2color, "Flower")
                    end
                end
            end
        end

        if _G.ESPIsland == true then
            local worldOrigin = workspace:FindFirstChild("_WorldOrigin")
            local locations = worldOrigin and worldOrigin:FindFirstChild("Locations")
    
            if locations then
                local color = Color3.fromRGB(238, 207, 255)
                for _, island in ipairs(locations:GetChildren()) do
                    if not island:FindFirstChild("ESP_Tag") then
                        CreateESP(island, color, "Island")
                    end
                end
            end
        end

    end
end)

_G.AutoSaber = false
local V1 = true
local V2 = false
local V3 = false
local V4 = false
local IsSaberG = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoSaber == true then
            IsSaberG = true
            pcall(function()
                local Jungle = workspace.Map:FindFirstChild("Jungle")
                local finalPart = Jungle and Jungle:FindFirstChild("Final") and Jungle.Final:FindFirstChild("Part")

                if finalPart and finalPart.CanCollide == false then
                    V1 = false; V2 = false; V3 = false; V4 = true
                elseif not V3 and not V4 then
                    local plates = Jungle and Jungle:FindFirstChild("QuestPlates")
                    local door = plates and plates:FindFirstChild("Door")
                    if door then
                        V1 = door.Transparency == 0
                        V2 = not V1
                    elseif not V2 then
                        V1 = true 
                    end
                end

                if not V4 then
                    if V1 == true then
                        local plates = Jungle and Jungle:FindFirstChild("QuestPlates")
                        if not plates then
                            local t = TweenToLocation(CFrame.new(-1658.34, 56.48, 152.14))
                            if t then t.Completed:Wait() end
                        else
                            for i = 1, 5 do
                                if not _G.AutoSaber or not IsAlive() then break end
                                local plate = plates:FindFirstChild("Plate" .. i)
                                local button = plate and plate:FindFirstChild("Button")
                                if button then
                                local t = TweenToLocation(button.CFrame)
                                if t then t.Completed:Wait() end
                                task.wait(1)
                                end
                            end
                        end
                    elseif V2 == true then
                        local Desert = workspace.Map:FindFirstChild("Desert")
                        if Desert and Desert.Burn.Part.Transparency == 1 then
                            V2 = false
                            V3 = true
                        elseif LocalPlayer.Backpack:FindFirstChild("Torch") or Character:FindFirstChild("Torch") then
                            EquipToolWithName("Torch")
                            local tss = TweenToLocation(CFrame.new(1121.81, 0.07, 4389.57))
                            if tss then tss.Completed:Wait() end
                        else
                            local tyy = TweenToLocation(CFrame.new(-1679.32, 20.48, 170.47))
                            if tyy then tyy.Completed:Wait() end
                        end
                    elseif (V3 == true) and (CommFEvent:InvokeServer("ProQuestProgress", "SickMan") ~= 0) then
                        CommFEvent:InvokeServer("ProQuestProgress", "GetCup")
                        task.wait(1)
                        EquipToolWithName("Cup")
                        task.wait(1)
                        CommFEvent:InvokeServer("ProQuestProgress", "FillCup", Character:FindFirstChild("Cup"))
                        task.wait(0.3)
                        CommFEvent:InvokeServer("ProQuestProgress", "SickMan")
                    elseif (V3 == true) and (CommFEvent:InvokeServer("ProQuestProgress", "RichSon") == nil) then
                        CommFEvent:InvokeServer("ProQuestProgress", "RichSon")
                    elseif (V3 == true) and (CommFEvent:InvokeServer("ProQuestProgress", "RichSon") == 0) then
                        if game:GetService("Workspace").Enemies:FindFirstChild("Mob Leader") then
                            TweenToLocation(CFrame.new(-2893.89, 22.34, 5392.63))
                            for _, sabere in pairs(game.workspace.Enemies:GetChildren()) do
                                if sabere.Name == "Mob Leader" then
                                    if (sabere:FindFirstChild("HumanoidRootPart") and sabere:FindFirstChild("Humanoid") and sabere.Humanoid.Health > 0) then
                                        local PosSA = sabere.HumanoidRootPart.CFrame * DefaultPos
                                        local tween = TweenToLocation(PosSA)
                                        if tween then tween.Completed:Wait() end
                                        sabere.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                        sabere.Humanoid.WalkSpeed = 0
                                        repeat
                                            task.wait(_G.FastAttack)
                                            EquipWeapon(SelectedWeapon)
                                            GetAttack()
                                            BusoEnabled()
                                            PlayerHUM.CFrame = sabere.HumanoidRootPart.CFrame * DefaultPos
                                            BringMob = false
                                        until _G.AutoSaber == false or sabere.Humanoid.Health <= 0 or not sabere.Parent or not IsAlive()
                                        local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                        local AT = PlayerHUM:FindFirstChild("Atacc")
                                        if BLV then BLV:Destroy() end
                                        if AT then AT:Destroy() end
                                        BringMob = false
                                    end
                                end
                            end
                        else
                            local tm = TweenToLocation(CFrame.new(-2871.14, 47.43, 5422.98))
                            if tm then tm.Completed:Wait() end
                        end
                    elseif (V3 == true) and (CommFEvent:InvokeServer("ProQuestProgress", "RichSon") == 1) then
                        CommFEvent:InvokeServer("ProQuestProgress", "RichSon")
                        task.wait(1)
                        EquipToolWithName("Relic")
                        task.wait(1)
                        local tr = TweenToLocation(CFrame.new(-1498.39, 43.15, 15.21))
                        if tr then tr.Completed:Wait() end
                        CommFEvent:InvokeServer("ProQuestProgress", "PlaceRelic")
                        V3 = false
                        V4 = true
                    end
                elseif V4 == true then
                    local saberBoss = game:GetService("Workspace").Enemies:FindFirstChild("Saber Expert")
                    if saberBoss then
                        for _, saber in pairs(game.workspace.Enemies:GetChildren()) do 
                            if saber.Name == "Saber Expert" then
                                if saber:FindFirstChild("HumanoidRootPart") and saber:FindFirstChild("Humanoid") and saber.Humanoid.Health > 0 then
                                    local PosSAB = saber.HumanoidRootPart.CFrame * DefaultPos
                                    local tween = TweenToLocation(PosSAB)
                                    if tween then tween.Completed:Wait() end
                                    saber.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                    saber.Humanoid.WalkSpeed = 0
                                    repeat
                                        task.wait(_G.FastAttack)
                                        EquipWeapon(SelectedWeapon)
                                        GetAttack()
                                        BusoEnabled()
                                        PlayerHUM.CFrame = saber.HumanoidRootPart.CFrame * DefaultPos
                                        BringMob = false
                                    until _G.AutoSaber == false or saber.Humanoid.Health <= 0 or not saber.Parent or not IsAlive()
                                    local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                    local AT = PlayerHUM:FindFirstChild("Atacc")
                                    if BLV then BLV:Destroy() end
                                    if AT then AT:Destroy() end
                                    BringMob = false
                                end
                            end
                        end
                    else
                        local tw = TweenToLocation(CFrame.new(-1462.51, 41.84, 45.78))
                        if tw then tw.Completed:Wait() end
                    end
                end
            end)
        elseif IsSaberG == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsSaberG = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)








_G.AutoSea2 = false



local function AttackIceAdmiral()
    for _, icea in pairs(workspace.Enemies:GetChildren()) do
        if icea.Name == "Ice Admiral" and icea:FindFirstChild("HumanoidRootPart") and icea:FindFirstChild("Humanoid") and icea.Humanoid.Health > 0 then
            local tf = TweenToLocation(icea.HumanoidRootPart.CFrame * DefaultPos)
            if tf then tf.Completed:Wait() end
            BusoEnabled()
            repeat
                task.wait(0.05)
                EquipWeapon(SelectedWeapon)
                GetAttack()
                PlayerHUM.CFrame = icea.HumanoidRootPart.CFrame * DefaultPos
            until icea.Humanoid.Health <= 0 or not _G.AutoSea2 or not icea.Parent or not IsAlive()
            local BLV = PlayerHUM:FindFirstChild("LBodyVel")
            local AT = PlayerHUM:FindFirstChild("Atacc")
            if BLV then BLV:Destroy() end
            if AT then AT:Destroy() end
            if not icea.Parent or icea.Humanoid.Health <= 0 then
                task.wait(1)
                CommFEvent:InvokeServer("TravelDressrosa")
            end
        end
    end
end


StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoSea2 == true then
            local PLevel = LocalPlayer.Data.Level.Value
            local IceMap = workspace.Map:FindFirstChild("Ice")
            local IceDoor = IceMap and IceMap:FindFirstChild("Door")
            if (PLevel > 700) then
                if (IceDoor and IceDoor.CanCollide == true and IceDoor.Transparency == 0) or (not IceDoor and CommFEvent:InvokeServer("DressrosaQuestProgress") ~= 1) then
                    local tw = TweenToLocation(CFrame.new(4874.34, 10.55, 715.85))
                    if tw then tw.Completed:Wait() end
                    task.wait(1.5)
                    CommFEvent:InvokeServer("DressrosaQuestProgress", "Detective")
                    task.wait(1)
                    EquipWeapon("Key")
                    task.wait(0.78)
                    local tww = TweenToLocation(CFrame.new(1288.82, 33.28, -1357.06))
                    if tww then tww.Completed:Wait() end
                    task.wait(0.5)
                elseif (IceDoor and IceDoor.CanCollide == false and IceDoor.Transparency == 1) or (not IceDoor and CommFEvent:InvokeServer("DressrosaQuestProgress") == 1) then
                    if game.workspace.Enemies:FindFirstChild("Ice Admiral") then
                        AttackIceAdmiral()
                    elseif ReplicatedStorage:FindFirstChild("Ice Admiral") then
                        local tyy = TweenToLocation(CFrame.new(1264.37, 21.26, -1357.10))
                        if tyy then tyy.Completed:Wait() end
                    end
                end
            end
        end
    end
end)


local FruitChip = {
    "Flame",
    "Ice",
    "Quake",
    "Light",
    "Dark",
    "Spider",
    "Rumble",
    "Magma",
    "Buddha",
    "Sand",
    "Phoenix",
    "Dough"
}

_G.AutoStartRaid = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoStartRaid == true then
            pcall(function()
                if LocalPlayer.PlayerGui:FindFirstChild("Main"):FindFirstChild("Timer").Visible == false then
                    if (not game.workspace["_WorldOrigin"].Locations:FindFirstChild("Island 1")) and LocalPlayer.Backpack:FindFirstChild("Special Microchip") or Character:FindFirstChild("Special Microchip") then
                        if Sea2 then
                            local ty = TweenToLocation(CFrame.new(-6519.39, 307.76, -4654.58))
                            if ty then ty.Completed:Wait() end
                            CommFEvent:InvokeServer("SetSpawnPoint")
                            task.wait(1)
                            fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
                        end
                    end
                end
            end)
        end
    end
end)


_G.GetTFruit = false
local GetFruitP = false
StartLoop(function()
    while task.wait(0.1) do
        if _G.GetTFruit == true then
            GetFruitP = true
            for _, fruit in pairs(game.workspace:GetChildren()) do
                if string.find(fruit.Name, "Fruit") and fruit:IsA("Tool") then
                    local Handle = fruit:FindFirstChild("Handle")
                    if Handle then
                        local tu = TweenToLocation(Handle.CFrame)
                        if tu then tu.Completed:Wait() end
                    end
                end
            end
        elseif GetFruitP == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            GetFruitP = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)


if Sea1 then
    tableBoss = {
        "The Gorilla King",
        "Bobby",
        "Yeti",
        "Mob Leader",
        "Vice Admiral",
        "Warden",
        "Chief Warden",
        "Swan",
        "Magma Admiral",
        "Fishman Lord",
        "Wysper",
        "Thunder God",
        "Cyborg",
        "Saber Expert"
    };
elseif Sea2 then
    tableBoss = {
        "Diamond",
        "Jeremy",
        "Fajita",
        "Don Swan",
        "Smoke Admiral",
        "Cursed Captain",
        "Darkbeard",
        "Order",
        "Awakened Ice Admiral",
        "Tide Keeper"
    };
elseif Sea3 then
    tableBoss = {
        "Stone",
        "Hydra Leader",
        "Kilo Admiral",
        "Captain Elephant",
        "Beautiful Pirate",
        "rip_indra True Form",
        "Longma",
        "Soul Reaper",
        "Cake Queen"
    };
end

_G.AutoSBoss = false

local WasBossFarming = false

StartLoop(function()
    while task.wait(0.2) do 
        if _G.AutoSBoss == true then
            WasBossFarming = true
            local BossMon, NameBoss, NameQuestBoss, QuestLvBoss, RewardBoss, CFrameQBoss, CFrameBoss = CheckBossQuest()
            if BossMon and game.workspace.Enemies:FindFirstChild(BossMon) then
                for _, boss in pairs(game.workspace.Enemies:GetChildren()) do
                    if not _G.AutoSBoss then break end
                    if boss:FindFirstChild("HumanoidRootPart") and boss:FindFirstChild("Humanoid") and boss.Humanoid.Health > 0 then
                        if boss.Name == BossMon then
                            local PosB = boss.HumanoidRootPart.CFrame * DefaultPos
                            local tw = TweenToLocation(PosB)
                            if tw then tw.Completed:Wait() end
                            boss.HumanoidRootPart.Size = Vector3.new(50,50,50)
                            boss.Humanoid.WalkSpeed = 0
                            if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("HasBuso") then BusoEnabled() end
                            repeat
                                task.wait(_G.FastAttack)
                                EquipWeapon(SelectedWeapon)
                                GetAttack() 
                                PlayerHUM.CFrame = boss.HumanoidRootPart.CFrame * DefaultPos
                                sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
                            until boss.Humanoid.Health <= 0 or not boss.Parent or _G.AutoSBoss == false or not IsAlive()
                            local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                            local AT = PlayerHUM:FindFirstChild("Atacc")
                            if BLV then BLV:Destroy() end
                            if AT then AT:Destroy() end
                            if not _G.AutoSBoss then break end
                        end
                    end
                end
            else
                if CFrameBoss then
                    local TW = TweenToLocation(CFrameBoss)
                    if TW then TW.Completed:Wait() end
                end
            end
        elseif WasBossFarming == true then
            WasBossFarming = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

local function Notification(title, content, duration, icon)
    WindUI:Notify({
        Title = title,
        Content = content,
        Icon = icon, 
        Duration = duration, 
    })
end

_G.AutoRengoku = false
local IsRengokuOn = false
StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoRengoku == true then
            IsRengokuOn = true
            pcall(function()
                if (LocalPlayer.Backpack:FindFirstChild("Hidden Key")) or (Character:FindFirstChild("Hidden Key")) then
                    EquipWeapon("Hidden Key")
                    local tu = TweenToLocation(CFrame.new(6572.02, 297.72, -6965.64))
                    if tu then tu.Completed:Wait() end
                elseif game.Workspace.Enemies:FindFirstChild("Awakened Ice Admiral") then
                    for _, aia in pairs(game.workspace.Enemies:GetChildren()) do
                        if aia:FindFirstChild("HumanoidRootPart") and aia:FindFirstChild("Humanoid") and aia.Humanoid.Health > 0 then
                            if aia.Name == "Awakened Ice Admiral" then
                                local PosK = aia.HumanoidRootPart.CFrame * DefaultPos
                                local g = TweenToLocation(PosK)
                                if g then g.Completed:Wait() end
                                aia.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                aia.Humanoid.WalkSpeed = 0
                                if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("HasBuso") then BusoEnabled() end
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    GetAttack()
                                    local targetPos2 = aia.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos2.Position).Magnitude > 10 then
                                       TweenToLocation(targetPos2)
                                    end
                                until LocalPlayer.Backpack:FindFirstChild("Hidden Key") or not aia.Parent or aia.Humanoid.Health <= 0 or _G.AutoRengoku == false or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end
                                if not _G.AutoRengoku then break end
                            end
                        end
                    end
                elseif ReplicatedStorage:FindFirstChild("Awakened Ice Admiral") then
                    local vvav = TweenToLocation(CFrame.new(5997.53, 292.04, -6608.78))
                    if vvav then vvav.Completed:Wait() end
                elseif (game:GetService("Workspace").Enemies:FindFirstChild("Snow Lurker") or game:GetService("Workspace").Enemies:FindFirstChild("Arctic Warrior")) then
                    for _, ene in pairs(game.workspace.Enemies:GetChildren()) do
                        if (ene.Name == "Snow Lurker" or ene.Name == "Arctic Warrior") and ene:FindFirstChild("HumanoidRootPart") and ene:FindFirstChild("Humanoid") and ene.Humanoid.Health > 0 then
                            local PosSD = ene.HumanoidRootPart.CFrame * DefaultPos
                            local gs = TweenToLocation(PosSD)
                            if gs then gs.Completed:Wait() end
                            ene.HumanoidRootPart.Size = Vector3.new(50,50,50)
                            ene.Humanoid.WalkSpeed = 0
                            if LocalPlayer.Character and not LocalPlayer.Character:FindFirstChild("HasBuso") then BusoEnabled() end
                            repeat
                                task.wait(_G.FastAttack)
                                BringMob = true
                                EquipWeapon(SelectedWeapon)
                                GetAttack()
                                local targetPos = ene.HumanoidRootPart.CFrame * DefaultPos
                                if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                    TweenToLocation(targetPos)
                                end
                                FarmPos = ene.HumanoidRootPart.CFrame
                                MonName = ene.Name
                            until LocalPlayer.Backpack:FindFirstChild("Hidden Key") or not ene.Parent or ene.Humanoid.Health <= 0 or _G.AutoRengoku == false or game.Workspace.Enemies:FindFirstChild("Awakened Ice Admiral") or not IsAlive()
                            local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                            local AT = PlayerHUM:FindFirstChild("Atacc")
                            if BLV then BLV:Destroy() end
                            if AT then AT:Destroy() end
                            BringMob = false
                            if not _G.AutoRengoku then break end
                        end
                    end
                else
                    BringMob = false
                    local vvv = TweenToLocation(CFrame.new(5997.53, 292.04, -6608.78))
                    if vvv then vvv.Completed:Wait() end
                end
            end)
        elseif IsRengokuOn == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsRengokuOn = false
            BringMob = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.AutoCollectGiftB = false
local IsACGBon = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoCollectGiftB == true then
            IsACGBon = true
            pcall(function()
                local nearPart = GetNearGiftBox()
                if nearPart then
                    local standPos = (nearPart.CFrame * CFrame.new(0, 1, 4)).Position
                    local targetCFrame = CFrame.lookAt(standPos, nearPart.Position)
                    local tw = TweenToLocation(targetCFrame)
                    if tw then tw.Completed:Wait() end

                    repeat
                        task.wait(0.2)
                        EquipWeapon(SelectedWeapon)
                        BusoEnabled()

                        local rootChar = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if rootChar then
                            local newStand = (nearPart.CFrame * CFrame.new(0, 1, 4)).Position
                            if (rootChar.Position - newStand).Magnitude > 6 and not _G.StartTween then
                                TweenToLocation(CFrame.lookAt(newStand, nearPart.Position))
                            end
                        end

                        local tool = GetEquipedTool()
                        if tool then
                            CombatController:Attack(tool)
                        end
                    until not nearPart.Parent or not nearPart:IsDescendantOf(workspace) or not _G.AutoCollectGiftB or not IsAlive()
                end
            end)
        elseif IsACGBon == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsACGBon = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

local IsBArtTweening = false
local function LearnArts(...)
    local A = ...
    if IsBArtTweening == false then
        IsBArtTweening = true
        local CFrameNPC = GetArts(A)
        if not CFrameNPC then IsBArtTweening = false return end
        local TW = TweenToLocation(CFrameNPC)
        if TW then TW.Completed:Wait() end
        task.wait(0.7)
        CommFEvent:InvokeServer(...)
        local BLV = PlayerHUM:FindFirstChild("LBodyVel")
        local AT = PlayerHUM:FindFirstChild("Atacc")
        if BLV then BLV:Destroy() end
        if AT then AT:Destroy() end
        IsBArtTweening = false
    end
end

_G.AutoFruitGift = false

local function FindCountdown()
    local v1 = nil
    local v2 = nil
    local map = workspace:FindFirstChild("Map")
    if not map then return nil end

    for _, model in pairs(map:GetChildren()) do 
        if model:IsA("Model") and (model.Name == "CandyCane" or model:FindFirstChild("ChristmasEvent")) then
            v1 = model
            break
        end
    end

    if not v1 then return nil end

    for _, countdownpart in pairs(v1:GetChildren()) do
        if countdownpart:IsA("Model") and countdownpart:FindFirstChild("Countdown") then
            v2 = countdownpart:FindFirstChild("Countdown")
            break
        end
    end


    local textLabel = v2 and v2:FindFirstChild("SurfaceGui") and v2.SurfaceGui:FindFirstChild("TextLabel")
    if textLabel then
        local minsStr, secsStr = string.match(textLabel.Text, "(%d+):(%d+)")
        if minsStr and secsStr then
            return (tonumber(minsStr) * 60) + tonumber(secsStr) 
        end
    end
    return nil
end

StartLoop(function()
    while task.wait(0.1) do
        if _G.AutoFruitGift == true then
            local CountDown = FindCountdown()
            if CountDown then
                if Sea1 then
                    if CountDown > 0 and CountDown >= 60 then
                        task.wait(1)
                    elseif CountDown <= 60 then
                        local TW = TweenToLocation(CFrame.new(395.54, 24.32, -3643.07))
                        if TW then TW.Completed:wait() end

                        local currentCD = FindCountdown()
                        if not currentCD or currentCD <= 1 then
                            task.wait(15)
                            -- Khi nao co hop qua roi thi lam tiep
                        end
                    end
                end
            end
        end
    end
end)

local SavedCFrame = DefaultPos

StartLoop(function()
    while task.wait(0.2) do
        local etool = GetEquipedTool()
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if etool and etool.ToolTip == "Blox Fruit" and hum and hum:FindFirstChild("") then
            DefaultPos = FruitPos
        else
            DefaultPos = SavedCFrame
        end
    end
end)

_G.AutoGetPole = false
local IsAPole = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoGetPole == true then
            IsAPole = true
            pcall(function()
                if game.workspace.Enemies:FindFirstChild("Thunder God") then
                    for _, god in pairs(game.workspace.Enemies:GetChildren()) do
                        if god:FindFirstChild("HumanoidRootPart") and god:FindFirstChild("Humanoid") and god.Humanoid.Health > 0 then
                            if god.Name == "Thunder God" then
                                local PosGD = god.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosGD)
                                if tw then tw.Completed:wait() end
                                god.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                god.Humanoid.WalkSpeed = 0
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    if (PlayerHUM.Position - god.HumanoidRootPart.Position).Magnitude > 10 then
                                        TweenToLocation(god.HumanoidRootPart.CFrame)
                                    end
                                until god.Humanoid.Health <= 0 or not god.Parent or _G.AutoGetPole == false or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end
                            end
                        end
                    end
                else
                    local t = TweenToLocation(CFrame.new(-7114.33, 5637.73, 304.69))
                    if t then t.Completed:wait() end
                end
            end)
        elseif IsAPole == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsAPole = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.AutoTheSaw = false
local IsAutoSaw = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoTheSaw == true then
            IsAutoSaw = true
            pcall(function()
                if game.Workspace.Enemies:FindFirstChild("The Saw") then
                    for _, saw in pairs(game.workspace.Enemies:GetChildren()) do
                        if saw:FindFirstChild("HumanoidRootPart") and saw:FindFirstChild("Humanoid") and saw.Humanoid.Health > 0 then
                            if saw.Name == "The Saw" then
                                local PosSAW = saw.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosSAW)
                                if tw then tw.Completed:Wait() end
                                saw.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                saw.Humanoid.WalkSpeed = 0
                                repeat 
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    local targetPos = saw.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                until saw.Humanoid.Health <= 0 or not saw.Parent or _G.AutoTheSaw == false or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end
                            end
                        end
                    end
                else
                    local tr = TweenToLocation(CFrame.new(-750.33, 5.02, 1553.57))
                    if tr then tr.Completed:Wait() end
                end
            end)
        elseif IsAutoSaw == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsAutoSaw = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.AutoBazoka = false
local IsBazokaG = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoBazoka == true then
            IsBazokaG = true
            pcall(function()
                if game.workspace.Enemies:FindFirstChild("Wysper") then
                    for _, wys in pairs(game.workspace.Enemies:GetChildren()) do
                        if wys:FindFirstChild("HumanoidRootPart") and wys:FindFirstChild("Humanoid") and wys.Humanoid.Health > 0 then
                            if wys.Name == "Wysper" then
                                local PosWYS = wys.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosWYS)
                                if tw then tw.Completed:Wait() end
                                wys.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                wys.Humanoid.WalkSpeed = 0
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    local targetPos = saw.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                until _G.AutoBazoka == false or wys.Humanoid.Health <= 0 or not wys.Parent or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end
                            end
                        end
                    end
                else
                    local tws = TweenToLocation(CFrame.new(-6134.04, 5512.01, 1892.72))
                    if tws then tws.Completed:Wait() end
                end
            end)
        elseif IsBazokaG == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsBazokaG = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.AutoWardenSword = false
local IsAWS = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoWardenSword == true then
            IsAWS = true
            pcall(function()
                if game.workspace.Enemies:FindFirstChild("Warden") then
                    for _, enemy in pairs(game.workspace.Enemies:GetChildren()) do
                        if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                            if enemy.Name == "Warden" then
                                local PosCW = enemy.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosCW)
                                if tw then tw.Completed:Wait() end
                                enemy.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                enemy.Humanoid.WalkSpeed = 0
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    local targetPos = enemy.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                until _G.AutoWardenSword == false or enemy.Humanoid.Health <= 0 or not enemy.Parent or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end    
                            end
                        end
                    end
                else
                    local tww = TweenToLocation(CFrame.new(5561.54, 10.35, 732.06))
                    if tww then tww.Completed:Wait() end
                end
            end)
        elseif IsAWS == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsAWS = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

if Sea1 then
    AreaList = {
        "Jungle",
        "Marine",
        "Desert",
        "Snow Island",
        "MarineFord",
        "Prison",
        "Colosseum",
        "Magma Village",
        "Under Water Island",
        "Sky Island 1",
        "Sky Area 2",
        "Fountain City"
    }
elseif Sea2 then
    AreaList = {
        "Area 1",
        "Area 2",
        "Zombie",
        "Marine",
        "Snow Mountain",
        "Ice fire",
        "Ship",
        "Frost",
        "Forgotten"
    }
elseif Sea3 then
    AreaList = {
        "Pirate Port",
        "Amazon",
        "Marine Tree",
        "Deep Forest",
        "Haunted Castle",
        "Nut Island",
        "Ice Cream Island",
        "Cake Island",
        "Choco Island",
        "Candy Island",
        "Tiki Outpost"
    }
end

local function TweenDel(pos)
    local Pos = pos
    local Tween = TweenToLocation(Pos)
    if Tween then Tween.Completed:Wait() end
    UnNoclip()
    local BLV = PlayerHUM:FindFirstChild("LBodyVel")
    local AT = PlayerHUM:FindFirstChild("Atacc")
    if BLV then BLV:Destroy() end
    if AT then AT:Destroy() end    
end

_G.AutoCoolShades = false
local IsCoolShades = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoCoolShades == true then
            IsCoolShades = true
            pcall(function()
                if game.Workspace.Enemies:FindFirstChild("Cyborg") then
                    for _, bos in pairs(game.Workspace.Enemies:GetChildren()) do
                        if bos:FindFirstChild("HumanoidRootPart") and bos:FindFirstChild("Humanoid") and bos.Humanoid.Health > 0 then
                            if bos.Name == "Cyborg" then
                                local PosD = bos.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosD)
                                if tw then tw.Completed:Wait() end
                                bos.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                bos.Humanoid.WalkSpeed = 0
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    local targetPos = bos.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                until _G.AutoCoolShades == false or bos.Humanoid.Health <= 0 or not bos.Parent or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end  
                            end
                        end
                    end
                else
                    local TU = TweenToLocation(CFrame.new(6234.13, 7.67, 4875.47))
                    if TU then TU.Completed:Wait() end
                end
            end)
        elseif IsCoolShades == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            IsCoolShades = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)

_G.AutoMarineCape = false
local AMC = false

StartLoop(function()
    while task.wait(_G.FastAttack) do
        if _G.AutoMarineCape == true then
            AMC = true
            pcall(function()
                if game.workspace.Enemies:FindFirstChild("Vice Admiral") then
                    for _, enemy in pairs(game.workspace.Enemies:GetChildren()) do
                        if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                            if enemy.Name == "Vice Admiral" then
                                local PosD = enemy.HumanoidRootPart.CFrame * DefaultPos
                                local tw = TweenToLocation(PosD)
                                if tw then tw.Completed:Wait() end
                                enemy.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                enemy.Humanoid.WalkSpeed = 0
                                repeat
                                    task.wait(_G.FastAttack)
                                    EquipWeapon(SelectedWeapon)
                                    BusoEnabled()
                                    GetAttack()
                                    local targetPos = enemy.HumanoidRootPart.CFrame * DefaultPos
                                    if (PlayerHUM.Position - targetPos.Position).Magnitude > 10 then
                                        TweenToLocation(targetPos)
                                    end
                                until _G.AutoMarineCape == false or enemy.Humanoid.Health <= 0 or not enemy.Parent or not IsAlive()
                                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                                local AT = PlayerHUM:FindFirstChild("Atacc")
                                if BLV then BLV:Destroy() end
                                if AT then AT:Destroy() end  
                            end
                        end
                    end
                else
                    local TU = TweenToLocation(CFrame.new(-4876.09, 25.39, 4308.06))
                    if TU then TU.Completed:Wait() end
                end
            end)
        elseif AMC == true then
            if CurrentTween then CurrentTween:Cancel() end
            UnNoclip()
            AMC = false
            if PlayerHUM then
                local BLV = PlayerHUM:FindFirstChild("LBodyVel")
                local AT = PlayerHUM:FindFirstChild("Atacc")
                if BLV then BLV:Destroy() end
                if AT then AT:Destroy() end
            end
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.PlatformStand then
                hum.PlatformStand = false
            end
        end
    end
end)
----------------------------------------------------------------------------------------------------
------------------------------------------UI--------------------------------------------------------

local WeaponDropdown = MTab:Dropdown({
    Title = "Select Weapon",
    Values = {
        "Melee",
        "Blox Fruit",
        "Sword"
    },
    Value = "Melee",
    Callback = function(selected)
        SelectedWeapon = selected
    end
})

local AutoLevelToggle = MTab:Toggle({
    Title = "Enable Auto Level",
    Desc = "Auto farm level", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autolevel_toggle",
    Callback = function(state)
        _G.AutoLevel = state
    end
})


local AutoNearestToggle = MTab:Toggle({
    Title = "Enable Auto Nearest",
    Desc = "Auto farm Nearest", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autonear_toggle",
    Callback = function(state)
        _G.AutoFarmNearest = state
    end
})


local DistanceNearSlider = MTab:Slider({
    Title = "Auto Nearest Distance",
    Desc = "Change the Distance of Auto Nearest Farm", 
    Value = {
        Min = 0, 
        Max = 10000,
        Default = Distancesss
    },
    Step = 1, 
    Locked = false, 
    Flag = "DNSF_slider", 
    Callback = function(value)
        Dissss = value
    end
})

local AutoChestToggle = MTab:Toggle({
    Title = "Enable Auto Chest",
    Desc = "Auto Tween and collect chests", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autochest_toggle",
    Callback = function(state)
        _G.AutoChest = state
    end
})


local BossDropdown = MTab:Dropdown({
    Title = "Select Boss",
    Values = tableBoss,
    Value = tableBoss[1],
    Callback = function(selected)
        SelectBoss = selected
    end
})


local AutoLevelToggle = MTab:Toggle({
    Title = "Enable Auto Boss",
    Desc = "Auto farm select boss", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autoboss_toggle",
    Callback = function(state)
        _G.AutoSBoss = state
    end
})


local ESPPlayerT = VTab:Toggle({
    Title = "Enable ESP Player",
    Desc = "Esp all player", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "espplr_toggle",
    Callback = function(state)
        _G.ESPPlayer = state
    end
})

local ESPFruitT = VTab:Toggle({
    Title = "Enable ESP Fruits",
    Desc = "Esp all Fruits", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "espfru_toggle",
    Callback = function(state)
        _G.ESPFruit = state
        if _G.ESPFruit == false then
             DeleteESP("Fruit")
        end
    end
})

local ESPChestT = VTab:Toggle({
    Title = "Enable ESP Chests",
    Desc = "Esp all Chests", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "espches_toggle",
    Callback = function(state)
        _G.ESPChest = state
        if _G.ESPChest == false then
             DeleteESP("Chest")
        end
    end
})


local ESPFLT = VTab:Toggle({
    Title = "Enable ESP Flowers",
    Desc = "Esp all Flowers", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "espflowers_toggle",
    Callback = function(state)
        _G.ESPFlower = state
        if _G.ESPFlower == false then
             DeleteESP("Flower")
        end
    end
})

local ESPISLANDT = VTab:Toggle({
    Title = "Enable ESP Island",
    Desc = "Esp all Islands", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "espislands_toggle",
    Callback = function(state)
        _G.ESPIsland = state
        if _G.ESPIsland == false then
             DeleteESP("Island")
        end
    end
})



local AutoSea2Toggle = ATab:Toggle({
    Title = "Auto Travel Sea 2",
    Desc = "Auto Get Quest to Sea 2", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autos2_toggle",
    Callback = function(state)
        _G.AutoSea2 = state
    end
})

local BoxedSection = FTab:Section({
    Title = "Raid",
    Box = true,
    BoxBorder = true,
    Icon = "alert-circle",
    Opened = true
})


local ChipDropdown = FTab:Dropdown({
    Title = "Select Chip",
    Desc = "",
    Values = FruitChip,
    Value = FruitChip[1],
    Multi = false,
    Locked = false,
    Flag = "slcchp_dropdown",
    Callback = function(selected)
        SelectChip = selected
    end
})


local BuyChipButton = FTab:Button({
    Title = "Buy Chip",
    Callback = function()
        local Args = {
            [1] = "RaidsNpc",
            [2] = "Select",
            [3] = SelectChip
        }
        CommFEvent:InvokeServer(unpack(Args))
    end
})

local StartRaidToggle = FTab:Toggle({
    Title = "Auto Start Raid",
    Desc = "", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autostartraid_toggle",
    Callback = function(state)
        _G.AutoStartRaid = state
    end
})


SHTab:Paragraph({
    Title = "Note...",
    Image = "info",
    ImageSize = 24,
    Color = Color3.fromRGB(100, 200, 255),
    Desc = "If you notice that some buttons are locked (unusable), this is neither a bug nor the result of the script being patched; rather, it is because you are not currently in the appropriate sea region where that specific martial arts technique can be purchased."
})


local ArtSection = SHTab:Section({
    Title = "Arts",
    Box = true,
    BoxBorder = true
})

local BuySharkManKarateB = ArtSection:Button({
    Title = "Buy Sharkman Karate",
    Callback = function()
        if Sea1 then
            Notification("Error", "You need go to Sea 2 to learn this art", 8,"triangle-exclamation-point")
        else
            LearnArts("BuySharkmanKarate")
        end
    end
})

local BuyBlackLegB = ArtSection:Button({
    Title = "Buy Dark Step",
    Callback = function()
        LearnArts("BuyBlackLeg")
    end
})

local BuyElectroB = ArtSection:Button({
    Title = "Buy Electro",
    Callback = function()
        LearnArts("BuyElectro")
    end
})

local BuyFishmanKarateB = ArtSection:Button({
    Title = "Buy Fishman Karate",
    Callback = function()
        LearnArts("BuyFishmanKarate")
    end
})

local DragonBreathB = ArtSection:Button({
    Title = "Buy Dragon Breath",
    Callback = function()
        if Sea1 then
            Notification("Error", "You need go to Sea 2 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BlackbeardReward", "DragonClaw", "1")
            LearnArts("BlackbeardReward", "DragonClaw", "2")
        end
    end
})


local BuySuperhumanB = ArtSection:Button({
    Title = "Buy Super human",
    Callback = function()
        if Sea1 then
            Notification("Error", "You need go to Sea 2 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuySuperhuman")
        end
    end
})

local BuyDeathStepB = ArtSection:Button({
    Title = "Buy Death Step",
    Callback = function()
        if Sea1 then
            Notification("Error", "You need go to Sea 2 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuyDeathStep")
        end
    end
})

local BuyElectricClawB = ArtSection:Button({
    Title = "Buy Electric Claw",
    Callback = function()
        if Sea1 or Sea2 then
            Notification("Error", "You need go to Sea 3 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuyElectricClaw")
        end
    end
})

local BuyDragonTalonB = ArtSection:Button({
    Title = "Buy Dragon Talon",
    Callback = function()
        if Sea1 or Sea2 then
            Notification("Error", "You need go to Sea 3 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuyDragonTalon")
        end
    end
})

local BuyGodhumanB = ArtSection:Button({
    Title = "Buy Godhuman",
    Callback = function()
        if Sea1 or Sea2 then
            Notification("Error", "You need go to Sea 3 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuyGodhuman")
        end
    end
})

local BuySanguineArtB = ArtSection:Button({
    Title = "Buy Sanguine Art",
    Callback = function()
        if Sea1 or Sea2 then
            Notification("Error", "You need go to Sea 3 to learn this art", 8, "triangle-exclamation-point")
        else
            LearnArts("BuySanguineArt")
        end
    end
})



local ItemsSection = SHTab:Section({
    Title = "Items",
    Box = true,
    BoxBorder = true
})

local AutoSaberToggle = ItemsSection:Toggle({
    Title = "Auto Saber",
    Desc = "Auto get saber (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autosaber_toggle",
    Callback = function(state)
        _G.AutoSaber = state
    end
})

local AutoRengokuToggle = ItemsSection:Toggle({
    Title = "Auto Rengoku",
    Desc = "Auto get Rengoku (sea 2)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autorengoku_toggle",
    Callback = function(state)
        _G.AutoRengoku = state
    end
})

local AutoSawToggle = ItemsSection:Toggle({
    Title = "Auto Shark Saw",
    Desc = "Auto get Shark Saw (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autosharksaw_toggle",
    Callback = function(state)
        _G.AutoTheSaw = state
    end
})

local AutoPoleToggle = ItemsSection:Toggle({
    Title = "Auto Pole",
    Desc = "Auto get Pole (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autopole_toggle",
    Callback = function(state)
        _G.AutoGetPole = state
    end
})

local AutoWardenSwordToggle = ItemsSection:Toggle({
    Title = "Auto Warden's Sword",
    Desc = "Auto get Warden's Sword (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autowardensword_toggle",
    Callback = function(state)
        _G.AutoWardenSword = state
    end
})


local AutoBazokaToggle = ItemsSection:Toggle({
    Title = "Auto Bazoka",
    Desc = "Auto get Bazoka (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autobazoka_toggle",
    Callback = function(state)
        _G.AutoBazoka = state
    end
})


local AutoCoolShadesToggle = ItemsSection:Toggle({
    Title = "Auto Cool Shades",
    Desc = "Auto get Cool Shades (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autocoolshades_toggle",
    Callback = function(state)
        _G.AutoCoolShades = state
    end
})

local AutoMarineCapeToggle = ItemsSection:Toggle({
    Title = "Auto Marina Cape",
    Desc = "Auto get Marine Cape (sea 1)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "automrncpe_toggle",
    Callback = function(state)
        _G.AutoMarineCape = state
    end
})




local MiscSection = SHTab:Section({
    Title = "Misc",
    Box = true,
    BoxBorder = true
})


local BuyAJumpB = MiscSection:Button({
    Title = "Buy Air Jump",
    Callback = function()
        CommFEvent:InvokeServer("BuyHaki", "Geppo")
    end
})

local BuySoruB = MiscSection:Button({
    Title = "Buy Soru",
    Callback = function()
        CommFEvent:InvokeServer("BuyHaki", "Soru")
    end
})

local BuyBusoB = MiscSection:Button({
    Title = "Buy Buso",
    Callback = function()
        CommFEvent:InvokeServer("BuyHaki", "Buso")
    end
})

local BuyBusoB = MiscSection:Button({
    Title = "Buy Ken",
    Callback = function()
        CommFEvent:InvokeServer("KenTalk", "Buy")
    end
})

local CutlassB = ItemsSection:Button({
    Title = "Buy Cutlass",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Cutlass")
    end
})

local BuyBusoB = ItemsSection:Button({
    Title = "Buy Ken",
    Callback = function()
        CommFEvent:InvokeServer("KenTalk", "Buy")
    end
})

local KatanaB = ItemsSection:Button({
    Title = "Buy Katana",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Katana")
    end
})

local IMaceB = ItemsSection:Button({
    Title = "Buy Iron Mace",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Iron Mace")
    end
})

local DKanataB = ItemsSection:Button({
    Title = "Buy Duel katana",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Duel Katana")
    end
})

local TKanataB = ItemsSection:Button({
    Title = "Buy Triple Katana",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Triple Katana")
    end
})

local PipeB = ItemsSection:Button({
    Title = "Buy Pipe",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Pipe")
    end
})

local DHBB = ItemsSection:Button({
    Title = "Buy Dual-Headed Blade",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Dual-Headed Blade")
    end
})

local BisentoB = ItemsSection:Button({
    Title = "Buy Bisento",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Bisento")
    end
})

local SoulCaneB = ItemsSection:Button({
    Title = "Buy Soul Cane",
    Callback = function()
        CommFEvent:InvokeServer("BuyItem", "Soul Cane")
    end
})

local SS = ItemsSection:Button({
    Title = "Buy Pole V2",
    Callback = function()
        CommFEvent:InvokeServer("ThunderGodTalk")
    end
})





local GetFruitTWT = FTab:Toggle({
    Title = "Auto Collect Fruit",
    Desc = "", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autocollectfruit_toggle",
    Callback = function(state)
        _G.GetTFruit = state
    end
})




local AutoCollectGiftT = ETab:Toggle({
    Title = "Auto Collect Gift Box (2026 Chrismast)",
    Desc = "", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "autocollectgb_toggle",
    Callback = function(state)
        _G.AutoCollectGiftB = state
    end
})





local AreaDropdown = TPTab:Dropdown({
    Title = "Select Island",
    Desc = "",
    Values = AreaList,
    Value = AreaList[1],
    Multi = false,
    Locked = false,
    Flag = "slcisland_dropdown",
    Callback = function(selected)
        SelectIsland = selected
    end
})

local TeleportToIsland = TPTab:Button({
    Title = "Teleport To Island",
    Callback = function()
        if (SelectIsland == "Marine") then
            TweenDel(CFrame.new(-2563.56, 6.00, 2064.98))
        elseif (SelectIsland == "Middle Town") then
            TweenDel(CFrame.new(-681.07, 9.12, 1686.17));
        elseif (SelectIsland == "Jungle") then
            TweenDel(CFrame.new(-1569.19, 30.50, 157.38));
        elseif (SelectIsland == "Pirate Village") then
            TweenDel(CFrame.new(-1134.22, 0.37, 3721.79));
        elseif (SelectIsland == "Desert") then
            TweenDel(CFrame.new(852.12, 2.04, 4123.03));
        elseif (SelectIsland == "Snow Island") then
            TweenDel(CFrame.new(1077.42, 6.90, -1088.52));
        elseif (SelectIsland == "MarineFord") then
            TweenDel(CFrame.new(-4545.67, 5.34, 4100.62));
        elseif (SelectIsland == "Colosseum") then
            TweenDel(CFrame.new(-1213.83, 12.36, -2642.36));
        elseif (SelectIsland == "Sky Island 1") then
            TweenDel(CFrame.new(-4658.16, 4.20, -559.94));
        elseif (SelectIsland == "Sky Area 2") then
            TweenDel(CFrame.new(-5997.52, 5493.77, 2138.77));
        elseif (SelectIsland == "Prison") then
            TweenDel(CFrame.new(4843.94, 20, 744.14));
        elseif (SelectIsland == "Magma Village") then
            TweenDel(CFrame.new(-5216.72, 28, 8370.07));
        elseif (SelectIsland == "Under Water Island") then
            local twg = TweenDel(CFrame.new(3933.55, 10, -1833.10))
            if twg then twg.Completed:Wait() end
            task.wait(3)
            CommFEvent:InvokeServer("requestEntrance", Vector3.new(61163.8515625, 11.6796875, 1819.7841796875))
        elseif (SelectIsland == "Fountain City") then
            TweenDel(CFrame.new(4898.72, 4.84, 3818.18));
        elseif (SelectIsland == "Shank Room") then
            TweenDel(CFrame.new(- 1442.16553, 29.8788261, - 28.3547478));
        elseif (SelectIsland == "Mob Island") then
            TweenDel(CFrame.new(- 2850.20068, 7.39224768, 5354.99268));
        elseif (SelectIsland == "The Cafe") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 281.93707275390625, 306.130615234375, 609.280029296875));
            wait();
            TweenDel(CFrame.new(- 380.47927856445, 77.220390319824, 255.82550048828));
        elseif (SelectIsland == "Frist Spot") then
            TweenDel(CFrame.new(- 11.311455726624, 29.276733398438, 2771.5224609375));
        elseif (SelectIsland == "Dark Area") then
            TweenDel(CFrame.new(3780.0302734375, 22.652164459229, - 3498.5859375));
        elseif (SelectIsland == "Flamingo Mansion") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 281.93707275390625, 306.130615234375, 609.280029296875));
        elseif (SelectIsland == "Flamingo Room") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(2284.912109375, 15.152034759521484, 905.48291015625));
        elseif (SelectIsland == "Green Zone") then
            TweenDel(CFrame.new(- 2448.5300292969, 73.016105651855, - 3210.6306152344));
        elseif (SelectIsland == "Factory") then
            TweenDel(CFrame.new(424.12698364258, 211.16171264648, - 427.54049682617));
        elseif (SelectIsland == "Colossuim") then
            TweenDel(CFrame.new(- 1503.6224365234, 219.7956237793, 1369.3101806641));
        elseif (SelectIsland == "Zombie Island") then
            TweenDel(CFrame.new(- 5622.033203125, 492.19604492188, - 781.78552246094));
        elseif (SelectIsland == "Two Snow Mountain") then
            TweenDel(CFrame.new(753.14288330078, 408.23559570313, - 5274.6147460938));
        elseif (SelectIsland == "Punk Hazard") then
            TweenDel(CFrame.new(- 6127.654296875, 15.951762199402, - 5040.2861328125));
        elseif (SelectIsland == "Cursed Ship") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.40197753906, 125.05712890625, 32885.875));
        elseif (SelectIsland == "Ice Castle") then
            TweenDel(CFrame.new(6148.4116210938, 294.38687133789, - 6741.1166992188));
        elseif (SelectIsland == "Forgotten Island") then
            TweenDel(CFrame.new(- 3032.7641601563, 317.89672851563, - 10075.373046875));
        elseif (SelectIsland == "Ussop Island") then
            TweenDel(CFrame.new(4816.8618164063, 8.4599885940552, 2863.8195800781));
        elseif (SelectIsland == "Mini Sky Island") then
            TweenDel(CFrame.new(- 288.74060058594, 49326.31640625, - 35248.59375));
        elseif (SelectIsland == "Great Tree") then
            TweenDel(CFrame.new(2681.2736816406, 1682.8092041016, - 7190.9853515625));
        elseif (SelectIsland == "Castle On The Sea") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 5075.50927734375, 314.5155029296875, - 3150.0224609375));
        elseif (SelectIsland == "MiniSky") then
            TweenDel(CFrame.new(- 260.65557861328, 49325.8046875, - 35253.5703125));
        elseif (SelectIsland == "Port Town") then
            TweenDel(CFrame.new(- 290.7376708984375, 6.729952812194824, 5343.5537109375));
        elseif (SelectIsland == "Hydra Island") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(5661.5322265625, 1013.0907592773438, - 334.9649963378906));
        elseif (SelectIsland == "Floating Turtle") then
            TweenDel(CFrame.new(- 13274.528320313, 531.82073974609, - 7579.22265625));
        elseif (SelectIsland == "Mansion") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 12468.5380859375, 375.0094299316406, - 7554.62548828125));
        elseif (SelectIsland == "Castle On The Sea") then
            game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(- 5075.50927734375, 314.5155029296875, - 3150.0224609375));
        elseif (SelectIsland == "Haunted Castle") then
            TweenDel(CFrame.new(- 9515.3720703125, 164.00624084473, 5786.0610351562));
        elseif (SelectIsland == "Ice Cream Island") then
            TweenDel(CFrame.new(- 902.56817626953, 79.93204498291, - 10988.84765625));
        elseif (SelectIsland == "Peanut Island") then
            TweenDel(CFrame.new(- 2062.7475585938, 50.473892211914, - 10232.568359375));
        elseif (SelectIsland == "Cake Island") then
            TweenDel(CFrame.new(- 1884.7747802734375, 19.327526092529297, - 11666.8974609375));
        elseif (SelectIsland == "Cocoa Island") then
            TweenDel(CFrame.new(87.94276428222656, 73.55451202392578, - 12319.46484375));
        elseif (SelectIsland == "Candy Island") then
            TweenDel(CFrame.new(- 1014.4241943359375, 149.11068725585938, - 14555.962890625));
        elseif (SelectIsland == "Tiki Outpost") then
            TweenDel(CFrame.new(- 16542.447265625, 55.68632888793945, 1044.41650390625));
        end
    end
})





local BringMobToggle = STab:Toggle({
    Title = "Enable Bring Mob",
    Desc = "Bring mob", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "Bringmob_toggle",
    Callback = function(state)
        _G.BringMob = state
    end
})

local FastAttackToggle = STab:Toggle({
    Title = "Enable Fast Attack",
    Desc = "Farm Fast Attack", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle",
    Locked = false, 
    Flag = "fastattack_toggle",
    Callback = function(state)
        fastattack = state
        if fastattack == true then
            _G.FastAttack = 0.05
        else
            _G.FastAttack = 0.15
        end
    end
})






---------------------------------------------------------------------------
---------------------------UI CONFIG---------------------------------------

if Sea1 then
    BuyElectroB:Unlock()
    BuyBlackLegB:Unlock()
    BuyFishmanKarateB:Unlock()
    BuySharkManKarateB:Lock()
    AutoRengokuToggle:Lock()
    DragonBreathB:Lock()
    BuySuperhumanB:Lock()
    BuyDeathStepB:Lock()
    BuyElectricClawB:Lock()
    BuyDragonTalonB:Lock()
    BuyGodhumanB:Lock()
    BuySanguineArtB:Lock()
elseif Sea2 then
    BuyElectroB:Unlock()
    BuyBlackLegB:Unlock()
    BuyFishmanKarateB:Unlock()
    BuySharkManKarateB:Unlock()
    DragonBreathB:Unlock()
    BuySuperhumanB:Unlock()
    BuyDeathStepB:Unlock()
    AutoRengokuToggle:Unlock()
    BuyElectricClawB:Lock()
    BuyDragonTalonB:Lock()
    BuyGodhumanB:Lock()
    BuySanguineArtB:Lock()
elseif Sea3 then
    BuyElectroB:Unlock()
    BuyBlackLegB:Unlock()
    BuyFishmanKarateB:Unlock()
    BuySharkManKarateB:Unlock()
    DragonBreathB:Unlock()
    BuySuperhumanB:Unlock()
    BuyDeathStepB:Unlock()
    BuyElectricClawB:Unlock()
    BuyDragonTalonB:Unlock()
    BuyGodhumanB:Unlock()
    BuySanguineArtB:Unlock()

    AutoRengokuToggle:Lock()
end

if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    LocalPlayer:Kick("You cannot use Poraxy Hub PC/Laptop on Mobile. Please use the Mobile version when Poraxy Hub releases an update for mobile!")
end