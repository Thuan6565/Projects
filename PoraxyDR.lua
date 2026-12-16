--Thuan69392
local _version = "1.6.66"
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/" .. _version .. "/main.lua"))() 

local Window = WindUI:CreateWindow({
    Title = "Poraxy Hub Dead Rails", 
    Icon = "door-open",
    Author = "by Thuan69392", 
    Size = UDim2.fromOffset(580, 460), 
    Transparent = true, 
    Theme = "Dark", 
    Resizable = true,
    SideBarWidth = 200,
    HideSearchBar = true, 
    ScrollBarEnabled = false, 
})

local TLPTab = Window:Tab({
    Title = "Teleport",
    Icon = "map", 
})

local CMTab = Window:Tab({
    Title = "Combat",
    Icon = "aim", 
})


--------------------------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------

-------------------PORAXY API-------------------

local TweenService = game:GetService("TweenService")

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local Itemfolder = workspace.ObjectModels
local ItemList = {
    "ammo_heavy",
    "newspaper_cure",
    "crate",
    "maxim_gun",
    "coal",
    "landmine",
    "ammo_arrow",
    "molotov",
    "banjo",
    "mining_helmet",
    "gunpowder_barrel",
    "saddle",
    "tomahawk",
    "camera",
    "ammo_shells",
    "ammo_medium",
    "ammo_light",
    "shotgun",
    "revolver",
    "navy_revolver",
    "gold_bar",
    "bandage",
    "snake_oil",
    "ammo_firework",
    "vase_2",
    "poster_wanted",
    "teapot",
    "flintlock",
    "bucket",
    "barbed_wire",
    "crossbow",
    "ammo_cannon_balls",
    "cavalry_sword",
    "chair",
    "rope",
    "wood_painting"
}

local OthersList = {
    "Model_Horse"
}

local PrimaryPartsList = {}
local ListI = {}
local ListO = {}

local ItemPath = {
    Itemfolder:FindFirstChild("newspaper_cure") and Itemfolder.newspaper_cure.PrimaryPart,
}

local ItemPathSelected
local ItemSelecteds

local SeatPart = {
    Itemfolder:FindFirstChild("chair") and Itemfolder.chair:FindFirstChild("Seat"),
	game:GetService("Workspace"):FindFirstChild("Model_Horse") and game:GetService("Workspace").Model_Horse:FindFirstChild("VehicleSeat")
}

local SeatSelecteds
local vehicleSeatorSeat = SeatPart[1]

----------------------------------------------
-------------------------------Location Locals
----------------------------------------------

local LocationNameL = {
    "StillwaterPrison",
    "TeslaLab",
	"FortConstitution"
}

local LocationSelecteds

local teleportLocations = {
    ["Spawn"] = CFrame.new(56.6396217, 3.24999976, 29936.3516),
    ["10 KM"] = CFrame.new(-160.576843, 2.99617577, 19913.252),
    ["20 KM"] = CFrame.new(-556.92572, 2.98922157, 9956.79883),
    ["30 KM"] = CFrame.new(-569.779663, 2.99999976, 47.5958443),
    ["40 KM"] = CFrame.new(-184.494064, 3.14674306, -9899.91797),
    ["50 KM"] = CFrame.new(55.228714, 3.19885039, -19842.3789),
    ["60 KM"] = CFrame.new(-199.620743, 3.14927387, -29733.9453),
    ["70 KM"] = CFrame.new(-577.781921, 3.49909163, -39654.2148),
}

local Camera = workspace.CurrentCamera
local LocationSelecteds2 = "Spawn"

local LocationNames = {
    "Spawn", "10 KM", "20 KM", "30 KM",
    "40 KM", "50 KM", "60 KM", "70 KM", "80 KM"
}

----Village Locals
local VillageNamesL = {
    "Village 1", "Village 2", "Village 3", "Village 4", "Village 5",
    "Village 6", "Village 7", "Village 8"
}

local VillageSelected = VillageNamesL[1]

----COmbat Locals

_G.KillAuraGun = false

local AutoReloadIsOn = false
local AutoKillAuraIsOn = false

local Weapons = {
    ["Revolver"] = true,
    ["Rifle"] = true,
    ["Sawed-Off Shotgun"] = true,
    ["Bolt Action Rifle"] = true,
    ["Navy Revolver"] = true,
    ["Mauser"] = true,
    ["Shotgun"] = true
}

local AutoGunCouriter = nil
----Local Functions here

local function GetItemID(list)
    for _, itemName in ipairs(ItemList) do
        local model = Itemfolder:FindFirstChild(itemName)

        if model and model:IsA("Model") then
            local id = model:GetAttribute("ServerEntityId")

            table.insert(list, {
                model.Name,
                id
            })
        end
    end
end

local function GetOthersID(list)
   for _, ONamw in ipairs(OthersList) do
        local model = game.workspace:FindFirstChild(ONamw)
        if model and model:IsA("Model") then
            local id = model:GetAttribute("ServerEntityId")

            table.insert(list, {
                model.Name,
                id
            })
        end
    end
end


local function BringBackItemID(itemName)
    local itemlist = {}
    local othrtlist = {}
    GetItemID(itemlist)
    GetOthersID(othrtlist)

    for _, item in ipairs(itemlist) do
        if item[1] == itemName then
            return item[2]
        end
    end
    for _, items in ipairs(othrtlist) do
        if items[1] == itemName then
            return items[2]
        end
    end

    return nil
end

local function FindNearSeat(Tam)
    if not Tam then return nil end
    local NearSeat = nil
    local Distance = math.huge
    for _, seat in pairs(game.Workspace:GetDescendants()) do
        if (seat:IsA("VehicleSeat") or seat:IsA("Seat")) and seat.Occupant == nil and not seat.Disabled and seat.Parent and seat.Parent.Name ~= "ConductorSeat" then
            local distance = (Tam.Position - seat.Position).Magnitude
            if distance < Distance then
                Distance = distance
                NearSeat = seat
           end
        end
    end
    return NearSeat
end


local function GetTargetCFrame(locationName)
	local model = workspace:FindFirstChild(locationName)
    if locationName == "80 KM" then
        local Bridge = workspace:FindFirstChild("Baseplates")
            and workspace.Baseplates:FindFirstChild("Baseplate39")
            and workspace.Baseplates.Baseplate39:FindFirstChild("EnemyBase")
            and workspace.Baseplates.Baseplate39.EnemyBase:FindFirstChild("Bridge")

        local BridgeControl = Bridge and Bridge:FindFirstChild("BridgeControl")
        local part = BridgeControl and BridgeControl:FindFirstChildWhichIsA("BasePart", true)

        return part and part.CFrame
    end
	if not model then return nil end

	if locationName == "StillwaterPrison" then
		local part = model:FindFirstChild("walls") 
			and model.walls:FindFirstChild("long_watchtower") 
			and model.walls.long_watchtower:FindFirstChild("Part")
		return part and part.CFrame
	elseif locationName == "TeslaLab" then
		local part = model:FindFirstChild("Generator") 
			and model.Generator:FindFirstChild("Generator")
		return part and part.CFrame
	elseif locationName == "FortConstitution" then
		local part = model:FindFirstChild("SupplyDepot") 
			and model.SupplyDepot:FindFirstChild("StoreFront") 
			and model.SupplyDepot.StoreFront:FindFirstChild("Part")
		return part and part.CFrame
    elseif table.find(VillageNamesL, locationName) then
        local index = table.find(VillageNamesL, locationName)
        local town = workspace.Towns:FindFirstChild("town_" .. index)
        local station = town and town:FindFirstChild("TrainStation")
        local road = station and station:FindFirstChild("Road")

        return road and road.CFrame
	end
	return nil
end

local function GetNextRailCFrame(currentZ)
	local bestRailCF = nil
	local highestZ = -math.huge

	local railFolder = workspace:FindFirstChild("RailSegments")
	if not railFolder then return nil end

	for _, obj in ipairs(railFolder:GetDescendants()) do
		if obj.Name == "Rails" and obj.Parent and obj.Parent.Name == "RailSegment" then
			local cf = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj:GetPivot())
			if cf and cf.Position.Z < (currentZ - 2) then
				if cf.Position.Z > highestZ then
					highestZ = cf.Position.Z
					bestRailCF = cf
				end
			end
		end
	end

	return bestRailCF
end

local function MovePlayerTo(targetCF)
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	if humanoid and humanoid.SeatPart then
		local seatModel = humanoid.SeatPart:FindFirstAncestorOfClass("Model") or humanoid.SeatPart
		seatModel:PivotTo(targetCF)
	else
		character:PivotTo(targetCF)
	end
end


local function GetSortedRailsCFrames(startZ)
	local railList = {}
	local railFolder = workspace:FindFirstChild("RailSegments")
	if not railFolder then return railList end

	for _, obj in ipairs(railFolder:GetDescendants()) do
		if obj.Name == "Rails" and obj.Parent and obj.Parent.Name == "Decor" then
			local cf = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj:GetPivot())
			if cf and cf.Position.Z <= startZ then
				table.insert(railList, cf)
			end
		end
	end

	table.sort(railList, function(a, b)
		return a.Position.Z > b.Position.Z
	end)

	return railList
end


local function forceSitLocal()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local vehicleSeat = FindNearSeat(rootPart)

	if humanoid and rootPart and vehicleSeat and vehicleSeat.Occupant == nil and not vehicleSeat.Disabled then
		humanoid.Sit = false
		
		local canCollideStates = {}
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				canCollideStates[part] = part.CanCollide
				part.CanCollide = false
			end
		end

		rootPart.AssemblyLinearVelocity = Vector3.zero
		character:PivotTo(vehicleSeat.CFrame * CFrame.new(0, 0.5, 0))
		vehicleSeat:Sit(humanoid)
		task.wait()

		for part, state in pairs(canCollideStates) do
			if part and part.Parent then
				part.CanCollide = state
			end
		end
	end
end

local function TeleportToLocation(Location)
    local HumanoidRootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    forceSitLocal()
    task.wait(2)
    HumanoidRootPart.CFrame = Location * CFrame.new(0, 5, 0)
end

local function TeleportToMapLocation(locationName)
	local character = player.Character
	local rootPart = character and character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return end

	forceSitLocal()
	task.wait(2)

	local targetCFrame = GetTargetCFrame(locationName)

	if not targetCFrame then
		local startCFrame = CFrame.new(55.25, 3.50, 29822.34)
		MovePlayerTo(startCFrame)
		task.wait(0.5)

		local currentZ = startCFrame.Position.Z
		local retryCount = 0

		while not targetCFrame do
			local nextRailCF = GetNextRailCFrame(currentZ)

			if nextRailCF then
				retryCount = 0
				currentZ = nextRailCF.Position.Z
				MovePlayerTo(nextRailCF * CFrame.new(0, 30, 0))
				task.wait(0.1)
			else
				retryCount += 1
				if retryCount > 10 then
					warn("Out of rails, rail now:", currentZ)
					break
				end
				task.wait(0.1)
			end

			targetCFrame = GetTargetCFrame(locationName)
		end
	end
	targetCFrame = targetCFrame or GetTargetCFrame(locationName)
	if targetCFrame and rootPart then
		rootPart.CFrame = targetCFrame * CFrame.new(0, 5, 0)
	end
end


-----------------------------------COMBAT FUNCTIONS-----------------------------------

local function GetWeapon()
    local char = game.Players.LocalPlayer:WaitForChild("Character")
    if not char then return nil end

    if char then
        for name, _ in pairs(char) do
            local tool = char:FindFirstChild(Weapons)
            if tool then
                return tool
            end
        end
    end
    return nil
end

local function isNPC(obj)
    if not obj:IsA("Model") then return false end
    if workspace:FindFirstChild("Horse") and obj:IsDescendantOf(workspace.Horse) then
        return false
    end
    local hum = obj:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    return obj:FindFirstChild("Head") and obj:FindFirstChild("HumanoidRootPart") and not Players:GetPlayerFromCharacter(obj)
end

local function GetNearEnemy()
    local EnemyList = {}
    for _, enemy in pairs(workspace:GetDescendants()) do
        if isNPC(enemy) then
            local head = enemy:FindFirstChild("Head")
            local MaxDistanceS = 100
            if (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - head.Position).Magnitude <= MaxDistanceS then
                table.insert(EnemyList, {
                    hum = enemy.Humanoid,
                    Model = enemy,
                    Head = head
                })
            end
        end
    end
    table.sort(EnemyList, function(a, b)
        return (a.Head.Position - Camera.CFrame.Position).Magnitude < (b.Head.Position - Camera.CFrame.Position).Magnitude
    end)
    return EnemyList
end

local function ShotAura()
    while AutoKillAuraIsOn == true do
        local tool = GetWeapon()
        if tool then
            local enemies = _G.KillAuraGun and GetNearEnemy() or {}
            for _, enemy in ipairs(enemies) do
                if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                    local pelletTable = {}
                    if tool.Name:lower():find("shotgun") then
                        for i = 1, 6 do
                            pelletTable[tostring(i)] = enemy.Humanoid
                        end
                    else
                        pelletTable["1"]= enemy.Humanoid
                    end
                    local ShotArgs = {
                        game.workspace:GetServerTimeNow(),
                        tool,
                        CFrame.new(enemy.Head.Position + Vector3.new(0,0.1,0), enemy.Head.Position),
                        pelletTable
                    }
                    local ReloadRemote = ReplicatedStorage.Remotes.Weapon.Reload
                    local ShootRemote = ReplicatedStorage.Remotes.Weapon.Shoot
                    local success, err = pcall(function()
                        ShootRemote:FireServer(unpack(ShotArgs))
                        print("OK")
                    end)

                    if AutoReloadIsOn == true then
                        success, err = pcall(function()
                            ReloadRemote:FireServer(game.workspace:GetServerTimeNow(), tool)
                        end)
                    end
                end
            end
        end
        task.wait(0.2)
    end
end
------------------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------UI FUNCTIONS--------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------

local LTLPSection = TLPTab:Section({ 
    Title = "Location Teleportation",
})

local LocationDR = TLPTab:Dropdown({
    Title = "Select Location",
    Desc = "Select a location to teleport to.",
    Values = LocationNameL,
    Value = LocationNameL[1],
    Callback = function(option) 
		LocationSelecteds = option
    end
})

local Button = TLPTab:Button({
    Title = "Teleport to Location",
    Desc = "Teleport to the selected location.",
    Locked = false,
    Callback = function()
        TeleportToMapLocation(LocationSelecteds)
    end
})

local TravelSection = TLPTab:Section({ 
    Title = "Travel Teleportation",
})

local TRLocationDR = TLPTab:Dropdown({
    Title = "Select Travel",
    Desc = "Select a Travel to teleport to.",
    Values = LocationNames,
    Value = LocationNames[1],
    Callback = function(option) 
		LocationSelecteds2 = option
    end
})

local Button2 = TLPTab:Button({
    Title = "Teleport to Location",
    Desc = "Teleport to the selected location.",
    Locked = false,
    Callback = function()
        if LocationSelecteds2 == "80 KM" then
            TeleportToMapLocation("80 KM")
        else
            TeleportToLocation(teleportLocations[LocationSelecteds2])
        end
    end
})

local TravelSection = TLPTab:Section({ 
    Title = "Village Teleportation",
    Box = false,
    BoxBorder = true,
    Opened = false, 
})

TLPTab:Paragraph({
    Title = "Teleport to Villages",
    Desc = "Teleport to Village is Patched"
})


---------------------------------------------------------------------------
---------------------------------------------------------------------------

local AutoKillGunS = CMTab:Toggle({
    Title = "Gun Aura",
    Desc = "Kill near enemies with gun (gun equip requires)", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle", 
    Locked = false, 
    Flag = "autokillgun_toggle",
    Callback = function(state)
        AutoKillAuraIsOn = state
        if state then
            if not AutoGunCouriter then
                AutoGunCouriter = task.spawn(ShotAura())
            end
        else
            AutoKillAuraIsOn = false
        end
    end
})

local AutoKillGunS = CMTab:Toggle({
    Title = "Auto Reload",
    Desc = "", 
    Icon = "power", 
    Value = false, 
    Type = "Toggle", 
    Locked = false, 
    Flag = "autokillgun_toggle",
    Callback = function(state)
        AutoReloadIsOn = state
    end
})