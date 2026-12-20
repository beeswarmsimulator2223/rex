-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Bridge
-- Decompile time: 48.52 ms

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local u15 = {}
local LocalPlayer = Players.LocalPlayer
u15.player = LocalPlayer
u15.gui = LocalPlayer:WaitForChild("PlayerGui")
u15.owner = nil
local u25 = Instance.new("BindableEvent")
u15.changed = u25.Event

function u15.emit(a1) -- Line: 17; upvalues: u25 (val)
    u25:Fire(a1)
end

u15.state = {
    page = "A",
    yen = 0,
    quid = 0,
    xp = 0,
    level = 1,
    levelXp = 0,
    levelNeed = 1000,
    serversKnown = false,
    slots = {},
    tierCounts = {},
    publicList = {},
    customList = {},
    friendsCustom = {},
    friendsPublic = {},
    pveList = {},
}

local function levelFromXp(a1) -- Line: 45
    local v1 = tonumber(a1) or 0
    local v2 = 1000
    local v3 = 1

    while v2 <= v1 do
        v1 = v1 - v2
        v2 = v2 + 500
        v3 = v3 + 1
    end

    return v3, v1, v2
end

local function setXp(a1) -- Line: 57; upvalues: u15 (val)
    local v1 = tonumber(a1)

    if not v1 then
        return
    end

    local state = u15.state
    state.xp = v1
    local v2 = tonumber(v1) or 0
    local v3 = 1000
    local v4 = 1

    while v3 <= v2 do
        v2 = v2 - v3
        v3 = v3 + 500
        v4 = v4 + 1
    end

    state.level = v4
    state.levelXp = v2
    state.levelNeed = v3
end

local function absorbData(a1) -- Line: 67; upvalues: u15 (val), u25 (val)
    local v1

    if type(a1) ~= "table" then
        return
    end

    local state = u15.state
    state.data = a1

    for i = 1, 5 do
        v1 = "slot" .. i

        if type(a1[v1]) == "table" then
            state.slots[v1] = a1[v1]
        end
    end

    if a1.currentAslot ~= nil then
        state.page = tostring(a1.currentAslot)
    end

    if type(a1.DailyQuest) == "table"
        and type(a1.DailyQuest[2]) == "table"
        and not state.quests then
        state.quests = a1.DailyQuest[2]
        u25:Fire("quests")
    end

    u25:Fire("slots")
end

local function on(a1, a2) -- Line: 89; upvalues: ReplicatedStorage (val)
    task.spawn(function() -- Line: 90; upvalues: ReplicatedStorage (upval), a1 (val), a2 (val)
        local v1 = ReplicatedStorage:WaitForChild(a1, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(a2)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(a2)
        end
    end)
end

function u15.start() -- Line: 100; upvalues: u15 (val), absorbData (val), u25 (val), ReplicatedStorage (val)
    local state = u15.state
    state.yen = tonumber(shared.yen) or 0
    state.quid = tonumber(shared.pds) or 0

    if tonumber(shared.XP) then
        local v1 = tonumber(shared.XP)

        if v1 then
            local state_2 = u15.state
            state_2.xp = v1
            local v2 = tonumber(v1) or 0
            local v3 = 1000
            local v4 = 1

            while v3 <= v2 do
                v2 = v2 - v3
                v3 = v3 + 500
                v4 = v4 + 1
            end

            state_2.level = v4
            state_2.levelXp = v2
            state_2.levelNeed = v3
        end
    elseif tonumber(shared.level) then
        state.level = tonumber(shared.level)
    end

    state.tier = tonumber(_G.lasttier110)

    local function u54(a1, a2, a3) -- Line: 111; upvalues: absorbData (upval), state (val), u25 (upval)
        if not a3 then
            return
        end

        if a2 == "init" then
            absorbData(a3)
            return
        end

        if type(a2) == "string" and a2:find("slot") and type(a3) == "table" then
            state.slots[a2] = a3
            u25:Fire("slots")
        end
    end

    local spawn = task.spawn
    local u56 = "SlotVP"

    spawn(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u56 (val), u54 (val)
        local v1 = ReplicatedStorage:WaitForChild(u56, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u54)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u54)
        end
    end)

    local function u59(a1, a2, a3, a4, a5, a6) -- Line: 123; upvalues: absorbData (upval)
        absorbData(a6)
    end

    local spawn_2 = task.spawn
    local u61 = "Loaded"

    spawn_2(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u61 (val), u59 (val)
        local v1 = ReplicatedStorage:WaitForChild(u61, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u59)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u59)
        end
    end)

    local function u64(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 127
        -- upvalues: state (val), u15 (upval), u25 (upval), absorbData (upval)
        if tonumber(a2) then
            state.yen = math.floor((tonumber(a2)))
        end

        if tonumber(a3) then
            state.quid = math.floor((tonumber(a3)))
        end

        local v1 = tonumber(a5)

        if v1 then
            local state_2 = u15.state
            state_2.xp = v1
            local v2 = tonumber(v1) or 0
            local v3 = 1000
            local v4 = 1

            while v3 <= v2 do
                v2 = v2 - v3
                v3 = v3 + 500
                v4 = v4 + 1
            end

            state_2.level = v4
            state_2.levelXp = v2
            state_2.levelNeed = v3
        end

        u25:Fire("wallet")
        absorbData(a9)
    end

    local spawn_3 = task.spawn
    local u66 = "Server2Client"

    spawn_3(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u66 (val), u64 (val)
        local v1 = ReplicatedStorage:WaitForChild(u66, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u64)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u64)
        end
    end)

    local function u69(a1) -- Line: 139; upvalues: state (val), u25 (upval)
        if a1 ~= nil then
            state.page = tostring(a1)
            u25:Fire("slots")
        end
    end

    local spawn_4 = task.spawn
    local u71 = "SlotAlphabet"

    spawn_4(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u71 (val), u69 (val)
        local v1 = ReplicatedStorage:WaitForChild(u71, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u69)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u69)
        end
    end)

    local function u74(a1, a2) -- Line: 146; upvalues: state (val), u25 (upval)
        if tonumber(a2) then
            state.tier = tonumber(a2)
            u25:Fire("tier")
        end
    end

    local spawn_5 = task.spawn
    local u76 = "TierXChange"

    spawn_5(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u76 (val), u74 (val)
        local v1 = ReplicatedStorage:WaitForChild(u76, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u74)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u74)
        end
    end)

    local function u79(a1, a2, a3, a4, a5) -- Line: 153; upvalues: state (val), u25 (upval)
        state.publicList = not (type(a1) ~= "table") and a1 or {}
        state.tierCounts = not (type(a2) ~= "table") and a2 or {}
        state.customList = not (type(a3) ~= "table") and a3 or {}
        state.friendsCustom = not (type(a4) ~= "table") and a4 or {}
        state.friendsPublic = not (type(a5) ~= "table") and a5 or {}
        state.serversKnown = true

        u25:Fire("servers")
    end

    local spawn_6 = task.spawn
    local u81 = "ServerMemory"

    spawn_6(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u81 (val), u79 (val)
        local v1 = ReplicatedStorage:WaitForChild(u81, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u79)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u79)
        end
    end)

    local function u84(a1) -- Line: 163; upvalues: state (val), u25 (upval)
        state.pveList = not (type(a1) ~= "table") and a1 or {}
        u25:Fire("pve")
    end

    local spawn_7 = task.spawn
    local u86 = "pve_memory"

    spawn_7(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u86 (val), u84 (val)
        local v1 = ReplicatedStorage:WaitForChild(u86, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u84)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u84)
        end
    end)

    local function u89(a1) -- Line: 168; upvalues: state (val), u25 (upval)
        if type(a1) == "table" then
            state.quests = a1
            u25:Fire("quests")
        end
    end

    local spawn_8 = task.spawn
    local u91 = "DQRemote"

    spawn_8(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u91 (val), u89 (val)
        local v1 = ReplicatedStorage:WaitForChild(u91, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u89)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u89)
        end
    end)

    local function u94(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 175; upvalues: state (val), u25 (upval)
        state.dealer = {
            data = a1,
            owned = a2,
            collectors = a3 or {},
            folders = a4 or {},
            free = a5 or {},
            yen = tonumber(a6) or 0,
            quid = tonumber(a7) or 0,
            tokens = tonumber(a8) or 0,
            ownedCollectors = a9 or {},
            materials = a10 or {},
        }
        state.tokens = tonumber(a8)

        if tonumber(a6) then
            state.yen = math.floor((tonumber(a6)))
        end

        if tonumber(a7) then
            state.quid = math.floor((tonumber(a7)))
        end

        u25:Fire("dealer")
        u25:Fire("wallet")
    end

    local spawn_9 = task.spawn
    local u96 = "datasend"

    spawn_9(function() -- Line: 90; upvalues: ReplicatedStorage (upval), u96 (val), u94 (val)
        local v1 = ReplicatedStorage:WaitForChild(u96, 60)

        if v1 and v1:IsA("RemoteEvent") then
            v1.OnClientEvent:Connect(u94)
            return
        end

        if v1 and v1:IsA("BindableEvent") then
            v1.Event:Connect(u94)
        end
    end)

    task.spawn(function() -- Line: 199; upvalues: ReplicatedStorage (upval)
        local SlotVP = ReplicatedStorage:WaitForChild("SlotVP", 60)

        if SlotVP then
            SlotVP:FireServer("init")
        end
    end)
end

function u15.selectedSlot() -- Line: 207
    local selectedslot = shared.selectedslot
    return selectedslot and tostring(selectedslot.Value) or "1"
end

function u15.slotData(a1) -- Line: 212; upvalues: u15 (val)
    return u15.state.slots["slot" .. tostring(a1)]
end

function u15.storageModel(a1, a2) -- Line: 216; upvalues: ReplicatedStorage (val)
    local Storage = ReplicatedStorage:FindFirstChild("Storage")
    local v1 = Storage and Storage:FindFirstChild(a1)

    return v1 and not (type(a2) ~= "string") and v1:FindFirstChild(a2) or nil
end

function u15.computeTier(a1, a2, a3) -- Line: 222
    if not a1 then
        return nil
    end

    local v1 = tonumber((a1:GetAttribute("Tier"))) or 1

    if not a1:GetAttribute("heli") and not a1:GetAttribute("plane") then
        local v2, v3, v4, v5

        if a1:GetAttribute("TD") == true then
            if a2 and a2:GetAttribute("Weapon") then
                return v1
            end

            if not a3 then
                v2 = v1
                v3 = math.floor(5 * v1 / 9 + 0.99)
            else
                v4 = tonumber((a3:GetAttribute("Tier"))) or 1
                v2 = math.max(v1, v4)
                v3 = math.floor((5 * v1 + 4 * v4) / 9 + 0.99)
            end

            return (math.max(v2 - 1, v3))
        end

        if not a2 then
            if not a2 then
                if not a2 then
                    v2 = v1
                    v3 = math.floor(2 * v1 / 9 + 0.99)
                else
                    v4 = tonumber((a2:GetAttribute("Tier"))) or 1
                    v2 = math.max(v1, v4)
                    v3 = math.floor((2 * v1 + 3 * v4) / 9 + 0.99)
                end
            elseif a3 then
                v4 = tonumber((a2:GetAttribute("Tier"))) or 1
                v5 = tonumber((a3:GetAttribute("Tier"))) or v4
                v2 = math.max(v1, v4, v5)
                v3 = math.floor((2 * v1 + 3 * v4 + 4 * v5) / 9 + 0.99)
            elseif not a2 then
                v2 = v1
                v3 = math.floor(2 * v1 / 9 + 0.99)
            else
                v4 = tonumber((a2:GetAttribute("Tier"))) or 1
                v2 = math.max(v1, v4)
                v3 = math.floor((2 * v1 + 3 * v4) / 9 + 0.99)
            end
        elseif a2:GetAttribute("Weapon") then
            v4 = tonumber((a2:GetAttribute("Tier"))) or 1
            v2 = math.max(v1, v4)
            v3 = math.floor((2 * v1 + 7 * v4) / 9 + 0.99)
        elseif not a2 then
            if not a2 then
                v2 = v1
                v3 = math.floor(2 * v1 / 9 + 0.99)
            else
                v4 = tonumber((a2:GetAttribute("Tier"))) or 1
                v2 = math.max(v1, v4)
                v3 = math.floor((2 * v1 + 3 * v4) / 9 + 0.99)
            end
        elseif a3 then
            v4 = tonumber((a2:GetAttribute("Tier"))) or 1
            v5 = tonumber((a3:GetAttribute("Tier"))) or v4
            v2 = math.max(v1, v4, v5)
            v3 = math.floor((2 * v1 + 3 * v4 + 4 * v5) / 9 + 0.99)
        elseif not a2 then
            v2 = v1
            v3 = math.floor(2 * v1 / 9 + 0.99)
        else
            v4 = tonumber((a2:GetAttribute("Tier"))) or 1
            v2 = math.max(v1, v4)
            v3 = math.floor((2 * v1 + 3 * v4) / 9 + 0.99)
        end

        return (math.max(v2 - 1, v3))
    end

    return v1
end

local u45 = nil

function u15.crewCount(...) -- Line: 265; upvalues: u45 (ref), ReplicatedStorage (val)
    if not u45 then
        local success, err = pcall(require, (ReplicatedStorage:WaitForChild("crewtbl", 10)))
        u45 = success and not (type(err) ~= "table") and err or {}
    end

    local v1 = 0
    local v2 = {}

    for i, v in ipairs({...}) do
        if v and not v2[v] then
            v2[v] = true

            for i2, i3 in ipairs(v:GetDescendants()) do
                if table.find(u45, i3.Name) then
                    v1 = v1 + 1
                end
            end
        end
    end

    return v1
end

function u15.slotInfo(a1) -- Line: 285; upvalues: u15 (val)
    local v1, v2
    local v3 = u15.slotData(a1)

    if type(v3) ~= "table" then
        return nil
    end

    local v4 = u15.storageModel("Hulls", v3.hullstr)
    local v5 = not (if not v4 then
        false
    else
        if v4:GetAttribute("heli") then true else not not v4:GetAttribute("plane"))
        and u15.storageModel("Turrets", v3.turretstr)
        or nil
    local v6 = not v1 and u15.storageModel("Guns", v3.gunstr) or nil

    local function v7(a1, a2) -- Line: 294
        if a1 and a1:GetAttribute("DisplayName") then
            return (tostring((a1:GetAttribute("DisplayName"))))
        end

        return a2
    end

    local v8 = v4 and v4:GetAttribute("TD") == true
    local v9 = {data = v3}
    local hullstr = v3.hullstr
    v9.hull = if not v4 or not v4:GetAttribute("DisplayName") then
        hullstr
    else
        tostring((v4:GetAttribute("DisplayName")))

    if v1 or v8 or v3.turretstr == "No turret" then
        v2 = nil
    else
        local turretstr = v3.turretstr
        v2 = (if not v5 or not v5:GetAttribute("DisplayName") then
            turretstr
        else
            tostring((v5:GetAttribute("DisplayName"))))
            or nil
    end

    v9.turret = v2

    if v1 or v3.gunstr == "No gun" then
        v2 = nil
    else
        local gunstr = v3.gunstr
        v2 = (if not v6 or not v6:GetAttribute("DisplayName") then
            gunstr
        else
            tostring((v6:GetAttribute("DisplayName"))))
            or nil
    end

    v9.gun = v2
    v9.tier = u15.computeTier(v4, v5, v6)
    v9.crew = v4 and u15.crewCount(v4, v5) or nil
    v9.air = v1
    v9.models = {hull = v4, turret = v5, gun = v6}
    v9.ammo = tonumber(v3.ammocount)
    v9.camo = v3.camo
    v9.colour = v3.colour

    return v9
end

function u15.canSwitch() -- Line: 316
    if _G.canswitchslots
        and not _G.GARAGE_TUTORIAL_ACTIVE
        and workspace:GetAttribute("canswitchvehicles") then
        return true
    end

    return false
end

local function garageCamera(a1) -- Line: 320; upvalues: ReplicatedStorage (val)
    local v1, v2

    if a1 ~= "5" then
        local SpawnNode = workspace:FindFirstChild("SpawnNode")

        if not SpawnNode then
            return
        end

        local Position_2 = (SpawnNode.CFrame * CFrame.Angles(0.2617993877991494, -2.6179938779914944, 0) * CFrame.new(0, 0, 40)).Position
        v1, v2 = CFrame.new(Position_2, SpawnNode.Position):ToOrientation()
        shared.xPos = Position_2.X
        shared.yPos = Position_2.Y - 1
        shared.zPos = Position_2.Z
        shared.xAngle = math.deg(v2)
        shared.yAngle = math.deg(v1)

        return
    end

    local success, err = pcall(function() -- Line: 322; upvalues: ReplicatedStorage (upval)
        return (ReplicatedStorage:WaitForChild("getsupportvehicletype")):InvokeServer(2)
    end)

    if success and err then
        local Position = (err.CFrame * CFrame.Angles(0.2617993877991494, -2.6179938779914944, 0) * CFrame.new(0, 0, 40)).Position
        v1, v2 = CFrame.new(Position, err.Position):ToOrientation()
        shared.xPos = Position.X
        shared.yPos = Position.Y - 1
        shared.zPos = Position.Z
        shared.xAngle = math.deg(v2)
        shared.yAngle = math.deg(v1)
    end
end

u15.garageCamera = garageCamera

function u15.selectSlot(a1) -- Line: 351; upvalues: u15 (val), garageCamera (val)
    local v1 = tostring(a1)

    if shared.selectedslot and shared.previousslot then
        if shared.selectedslot.Value == v1 or not u15.canSwitch() then
            return false
        end

        _G.canswitchslots = false
        task.delay(
            2,
            function() -- Line: 363
                _G.canswitchslots = true
            end
        )

        shared.previousslot.Value = shared.selectedslot.Value
        shared.selectedslot.Value = v1

        if v1 == "5" or shared.previousslot.Value == "5" then
            task.spawn(garageCamera, v1)
        end

        return true
    end

    return false
end

function u15.selectPage(a1) -- Line: 374; upvalues: ReplicatedStorage (val), u15 (val), u25 (val)
    local v1 = tostring(a1)

    if _G.canswitchslots and not _G.GARAGE_TUTORIAL_ACTIVE then
        pcall(function() -- Line: 379
            workspace.VehiclesSim:ClearAllChildren()

            for i, v in ipairs(workspace.VehiclesGarage:GetChildren()) do
                if v:HasTag("fake") then
                    v:Destroy()
                end
            end

            _G.pensim = false

            if _G.clearpensim then
                _G.clearpensim()
            end
        end)

        _G.canswitchslots = false
        _G.changedletter = true

        task.delay(
            2,
            function() -- Line: 393
                _G.changedletter = false
                _G.canswitchslots = true
            end
        )

        workspace.VehiclesGarage.ChildAdded:Once(function(a1) -- Line: 397
            if _G.xrayTank then
                _G.xrayTank(false, false, a1)
            end
        end)

        ReplicatedStorage.SlotAlphabet:FireServer((string.byte(v1)) - 64)
        task.wait()
        ReplicatedStorage.ChooseSlot:FireServer(shared.selectedslot.Value, shared.previousslot.Value, true)

        _G.selectedslot = v1
        u15.state.page = v1

        workspace:SetAttribute("flagboardshowing", false)
        u25:Fire("slots")

        return true
    end

    return false
end

function u15.setAmmo(a1) -- Line: 412; upvalues: u15 (val), ReplicatedStorage (val)
    local u10 = math.max(0, (math.floor((tonumber(a1)) or 0)))
    local v1 = u15.selectedSlot()

    ReplicatedStorage.AmmoCount:FireServer(v1, (tostring(u10)))

    pcall(function() -- Line: 416; upvalues: ReplicatedStorage (upval), u10 (ref)
        require(ReplicatedStorage.SliderModule).UpdateSlider(shared.ammocount, u10)
    end)

    local v2 = u15.slotData(v1)

    if v2 then
        v2.ammocount = u10
    end
end

function u15.closeAll(a1) -- Line: 425; upvalues: ReplicatedStorage (val), u15 (val)
    local closeall = ReplicatedStorage:FindFirstChild("closeall")

    if closeall then
        closeall:Fire(u15.owner, a1)
    end
end

function u15.blocked() -- Line: 432
    return _G.GARAGE_TUTORIAL_ACTIVE or _G.showing5 or _G.testing
end

function u15.testDrive() -- Line: 436; upvalues: ReplicatedStorage (val)
    if _G.GARAGE_TUTORIAL_ACTIVE then
        return
    end

    local testdriveb = ReplicatedStorage:FindFirstChild("testdriveb")

    if testdriveb then
        testdriveb:Fire()
    end
end

function u15.canTestDrive() -- Line: 446; upvalues: LocalPlayer (val)
    local showing = _G.showing
        or workspace.Vehicles:FindFirstChild("Chassis" .. LocalPlayer.Name)
            or _G.GARAGE_TUTORIAL_ACTIVE
                or workspace:GetAttribute("randomizing")
                    or not _G.cantest or not workspace:GetAttribute("canswitchvehicles")
    return not showing
end

function u15.setXray(a1) -- Line: 450
    local _shared = shared
    _shared.xRay = not not a1

    if _G.xrayTank then
        _G.xrayTank()
    end
end

function u15.openSettings() -- Line: 457; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    u15.closeAll()

    local testdrive = u15.gui:FindFirstChild("testdrive")
    local newsettings = testdrive and testdrive:FindFirstChild("newsettings")

    if newsettings then
        newsettings.Visible = true
    end
end

function u15.openChangelogs() -- Line: 469; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    u15.closeAll()
    task.wait()

    local changelogs = u15.gui:FindFirstChild("changelogs")

    if changelogs then
        changelogs.Enabled = true
        _G.changelogsopen = true
        local TopBar = u15.gui:FindFirstChild("TopBar")

        if TopBar then
            TopBar.Enabled = false
        end
    end
end

function u15.unreadChangelogs() -- Line: 486; upvalues: ReplicatedStorage (val)
    local success, err = pcall(require, (ReplicatedStorage:FindFirstChild("changelogs")))

    if success and type(err) == "table" and err.unread then
        local success_2, err_2 = pcall(err.unread)

        if success_2 then
            if type(err_2) == "number" then
                return err_2 > 0
            end

            if err_2 then
                return true
            end

            return false
        end
    end

    return false
end

function u15.openRewards() -- Line: 500; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    if _G.open_dq then
        _G.open_dq()
    end
end

function u15.openCodes() -- Line: 509; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    u15.closeAll()
    task.wait()

    local Garage = u15.gui:FindFirstChild("Garage")
    local Codes = Garage and Garage:FindFirstChild("Codes")

    if Codes then
        Codes.Size = UDim2.new(if _G.LAST_INPUT ~= Enum.UserInputType.Touch then 0.2 else 0.4, 0, Codes.Size.Y.Scale, Codes.Size.Y.Offset)
        Codes.Position = UDim2.new(0.5, 0, 0.5, 0)
        _G.showing3 = true
    end
end

function u15.openShop() -- Line: 524; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    local shop_new = u15.gui:FindFirstChild("shop_new")

    if shop_new then
        u15.closeAll(true)
        task.wait()

        shop_new.Enabled = true
        _G.showing1 = true
    end
end

function u15.openProfile() -- Line: 537; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    local PlayerInfo = u15.gui:FindFirstChild("PlayerInfo")
    local PlayerInfo_2 = PlayerInfo and PlayerInfo:FindFirstChild("PlayerInfo")

    if not PlayerInfo_2 then
        return
    end

    u15.closeAll()
    task.wait()

    PlayerInfo_2.Visible = true
    _G.infoopen = true
    local TopBar = u15.gui:FindFirstChild("TopBar")
    local v1 = u15.gui:FindFirstChild("Garage")

    if TopBar then
        TopBar.Enabled = false
    end

    if v1 then
        v1.Enabled = false
    end
end

function u15.openHelp() -- Line: 560; upvalues: u15 (val)
    local HelpGui = u15.gui:FindFirstChild("HelpGui")

    if HelpGui then
        u15.closeAll()
        task.wait()

        HelpGui.Enabled = true
    end
end

function u15.openTutorial() -- Line: 569; upvalues: u15 (val)
    if u15.blocked() then
        return
    end

    local Tutorial = u15.gui:FindFirstChild("Tutorial")
    local TutorialPrompt = Tutorial and Tutorial:FindFirstChild("TutorialPrompt")

    if not TutorialPrompt then
        return
    end

    u15.closeAll()

    _G.PROMPT_SHOWING = true
    local v1 = game.Lighting:FindFirstChild("TutorialPromptBlur")

    if not v1 then
        v1 = Instance.new("BlurEffect")
        v1.Name = "TutorialPromptBlur"
        v1.Parent = game.Lighting
    end

    v1.Size = 18
    TutorialPrompt.Visible = true

    if TutorialPrompt:IsA("CanvasGroup") then
        TutorialPrompt.GroupTransparency = 0
    end
end

function u15.toggleCustomise() -- Line: 593
    if not shared.toggleCustomise then
        return false
    end

    shared.toggleCustomise()

    return true
end

function u15.toggleInventory() -- Line: 601
    if not shared.toggleInventory then
        return false
    end

    shared.toggleInventory()

    return true
end

function u15.goGarage() -- Line: 609; upvalues: garageCamera (val), u15 (val)
    if not _G.GARAGE_TUTORIAL_ACTIVE and not _G.testing then
        task.spawn(garageCamera, u15.selectedSlot())

        workspace.CurrentCamera.FieldOfView = 48

        if shared.selected then
            shared.selected.Value = "Garage"
        end

        _G.lastscreen = "garage"
    end
end

function u15.music() -- Line: 621
    return shared.GarageMusic
end

function u15.legacyMusicHandler() -- Line: 625; upvalues: u15 (val)
    local Garage = u15.gui:FindFirstChild("Garage")
    local success, err = pcall(function() -- Line: 627; upvalues: Garage (val)
        return Garage.Frame.Left.Folder.Music.Visualiser.MusicHandler
    end)

    return success and err or nil
end

function u15.notify(a1, a2, a3) -- Line: 633; upvalues: ReplicatedStorage (val), u15 (val)
    pcall(function() -- Line: 634; upvalues: ReplicatedStorage (upval), u15 (upval), a1 (val), a3 (val), a2 (val)
        local Notification = require(ReplicatedStorage:WaitForChild("Notification"))
        local Notifications_2 = (u15.gui:WaitForChild("Notifications")):WaitForChild("Notifications")
        local New = Notification.New
        local v1 = {TextColor3 = a2 or Color3.fromRGB(255, 255, 255)}

        New(Notifications_2, a1, a3 ~= nil, v1, a3)
    end)
end

function u15.tagMain(a1) -- Line: 641; upvalues: CollectionService (val)
    if not CollectionService:HasTag(a1, "main_ui") then
        CollectionService:AddTag(a1, "main_ui")
    end
end

function u15.inGarageView() -- Line: 647
    local selected = shared.selected
    local v1 = true

    if selected ~= nil then
        v1 = selected.Value == "Garage"
    end

    return v1
end

return u15