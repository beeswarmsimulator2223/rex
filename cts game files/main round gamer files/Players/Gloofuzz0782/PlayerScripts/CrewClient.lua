-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.CrewClient
-- Decompile time: 14.70 ms

local v1
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local u228 = LocalPlayer:WaitForChild("PlayerGui")
local VehicleModuleScripts = ReplicatedStorage:WaitForChild("VehicleModuleScripts")
local CrewWelds = require(VehicleModuleScripts:WaitForChild("CrewWelds"))
local CrewRole = require(VehicleModuleScripts:WaitForChild("CrewRole"))
local CrewHullSync = require(VehicleModuleScripts:WaitForChild("CrewHullSync"))
shared.crewAllows = CrewRole.allows
local v2 = ReplicatedStorage:WaitForChild("CrewTurret", 60)
local CrewMisc = ReplicatedStorage:WaitForChild("CrewMisc", 60)
local CrewEvent = ReplicatedStorage:WaitForChild("CrewEvent", 60)
local CrewTeam = ReplicatedStorage:WaitForChild("CrewTeam", 60)
local CrewHull = ReplicatedStorage:WaitForChild("CrewHull", 60)
local SpawnClick = ReplicatedStorage:WaitForChild("SpawnClick", 60)
local u257 = 0
local u261 = nil
local u265 = {}
local u269 = {}
local u273 = 0
local u214 = {}

local function ownChassis(a1) -- Line: 31; upvalues: CrewRole (val)
    return CrewRole.inCrew() and CrewRole.chassisName() == a1.Name
end

local function ownGunnerChassis(a1) -- Line: 35; upvalues: CrewRole (val)
    return CrewRole.isGunner()
        and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name
end

local function ownDriverChassis(a1) -- Line: 39; upvalues: CrewRole (val)
    return CrewRole.isDriver()
        and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name
end

if v2 then
    v2.OnClientEvent:Connect(function(a1, a2, a3) -- Line: 44; upvalues: CrewRole (val), CrewWelds (val)
        if typeof(a1) == "Instance" and type(a2) == "number" and type(a3) == "number" then
            if a1.Parent then
                local v1 = CrewRole.isGunner()
                    and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name

                if not v1 then
                    v1 = CrewWelds.get(a1, false)

                    if v1 then
                        CrewWelds.push(v1, a2, a3)
                    end
                end
            end
        end
    end)
end

if CrewMisc then
    CrewMisc.OnClientEvent:Connect(function(a1, a2) -- Line: 59; upvalues: CrewRole (val), CrewWelds (val)
        if typeof(a1) == "Instance" and typeof(a2) == "Vector3" then
            if a1.Parent then
                local v1 = CrewRole.isDriver()
                    and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name

                if not v1 then
                    v1 = CrewWelds.get(a1, false)

                    if v1 then
                        CrewWelds.pushMisc(v1, a2)
                    end
                end
            end
        end
    end)
end

local function hullSyncOpts(a1) -- Line: 73; upvalues: CrewRole (val)
    return {
        shouldSync = function() -- Line: 75; upvalues: a1 (val), CrewRole (upval)
            local v1 = false

            if a1.Parent ~= nil then
                v1 = CrewRole.isGunner()
                    and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name
                    and not CrewRole.out()
                        and not a1:GetAttribute("Dead") and not a1:GetAttribute("TurretPopped")
            end

            return v1
        end,
        canClaim = function() -- Line: 79; upvalues: a1 (val)
            return a1:GetAttribute("CrewRig") == 2
        end,
    }
end

if CrewHull then
    CrewHull.OnClientEvent:Connect(function(a1, a2, a3, a4, a5)
        -- Line: 86
        -- upvalues: CrewRole (val), CrewHullSync (val), hullSyncOpts (val)
        if typeof(a1) == "Instance" and a1.Parent then
            local v1 = CrewRole.isGunner()
                and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name

            if v1 then
                local HullNode = a1:FindFirstChild("HullNode")

                if not HullNode then
                    return
                end

                if not CrewHullSync.isAttached(HullNode) then
                    CrewHullSync.attach(HullNode, (hullSyncOpts(a1)))
                end

                CrewHullSync.push(HullNode, a2, a3, a4, a5)
            end
        end
    end)

    ;(LocalPlayer:GetAttributeChangedSignal("CrewRole")):Connect(function() -- Line: 100; upvalues: CrewHullSync (val)
        CrewHullSync.detach()
    end)
end

v2 = workspace:WaitForChild("Vehicles")
v2.ChildAdded:Connect(function(a1) -- Line: 107; upvalues: u214 (val)
    local v1 = u214
    local v2 = true

    if a1:GetAttribute("CrewRig") == nil then
        v2 = nil
    end

    v1[a1] = v2
    ;(a1:GetAttributeChangedSignal("CrewRig")):Connect(function() -- Line: 108; upvalues: u214 (upval), a1 (val)
        local v1 = u214
        local v2 = true

        if a1:GetAttribute("CrewRig") == nil then
            v2 = nil
        end

        v1[a1] = v2
    end)
end)

v2.ChildRemoved:Connect(function(a1) -- Line: 116; upvalues: u214 (val)
    u214[a1] = nil
end)

for i, v in ipairs(v2:GetChildren()) do
    v1 = true

    if v:GetAttribute("CrewRig") == nil then
        v1 = nil
    end

    u214[v] = v1
    ;(v:GetAttributeChangedSignal("CrewRig")):Connect(function() -- Line: 108; upvalues: u214 (val), v (val)
        local v1 = true

        if v:GetAttribute("CrewRig") == nil then
            v1 = nil
        end

        u214[v] = v1
    end)
end

RunService.Heartbeat:Connect(function(a1)
    -- Line: 123
    -- upvalues: u214 (val), CrewHull (val), CrewRole (val), u257 (ref), CrewWelds (val)
    local HullNode, v1, v2
    local v3 = a1

    for k in pairs(u214) do
        if k.Parent then
            if CrewHull then
                v1 = CrewRole.isDriver()
                    and CrewRole.inCrew() and CrewRole.chassisName() == k.Name

                if v1 then
                    v1 = os.clock()

                    if 0.03333333333333333 <= v1 - u257 then
                        HullNode = k:FindFirstChild("HullNode")

                        if HullNode then
                            u257 = v1
                            CrewHull:FireServer(HullNode.CFrame, HullNode:GetVelocityAtPosition(HullNode.Position), HullNode.AssemblyAngularVelocity, v1)
                        end
                    end
                end
            end

            v1 = CrewWelds.get(k, false)

            if v1 then
                v2 = CrewRole.inCrew() and CrewRole.chassisName() == k.Name

                if not v2 or not CrewRole.isGunner() then
                    CrewWelds.stepRemote(v1)
                else
                    CrewWelds.stepGhost(v1, v3)
                end

                if not v2 or not CrewRole.isDriver() then
                    CrewWelds.stepRemoteMisc(v1)
                end

                CrewWelds.stepMounts(v1, v3)
            end
        end
    end
end)

local function teardown() -- Line: 154; upvalues: CrewHullSync (val)
    CrewHullSync.detach()

    shared.crewAssist = false
    shared.crewAssisting = false

    if shared.RemoveTankFunc then
        local success, err = pcall(shared.RemoveTankFunc)

        if not success then
            warn("[CrewClient] teardown failed:", err)
        end
    end
end

local function optsContainer() -- Line: 166; upvalues: u228 (val)
    local gameplay = u228:FindFirstChild("gameplay")
    local opts = gameplay and gameplay:FindFirstChild("opts")

    return opts and opts:FindFirstChild("container")
end

local function clearOpts() -- Line: 172; upvalues: u269 (ref), u273 (ref)
    for i, v in ipairs(u269) do
        v:Destroy()
    end

    u269 = {}
    u273 = 0
end

local function addOpt(a1, a2, a3, a4) -- Line: 180; upvalues: u269 (ref)
    local template = a1:FindFirstChild("template")

    if not template then
        return nil
    end

    local v1 = template:Clone()
    v1.Name = a2
    v1.txt.Text = a2
    v1.LayoutOrder = a3
    v1.Visible = true
    v1.Parent = a1

    v1.MouseButton1Click:Connect(a4)
    table.insert(u269, v1)

    return v1
end

local function stopSpectating() -- Line: 196; upvalues: u265 (ref), u261 (ref), clearOpts (val)
    for i, v in ipairs(u265) do
        v:Disconnect()
    end

    u265 = {}

    if u261 and _G.Spectate and _G.Spectate.IsActive and _G.Spectate.IsActive() then
        _G.Spectate.Stop()
    end

    u261 = nil
    clearOpts()
end

local function showOpts()
    -- Line: 208
    -- upvalues: clearOpts (val), u228 (val), u273 (ref), CrewTeam (val), u269 (ref), stopSpectating (val)
    -- upvalues: CrewEvent (val)
    local v1
    clearOpts()

    local gameplay = u228:FindFirstChild("gameplay")
    local opts = gameplay and gameplay:FindFirstChild("opts")
    local v2 = opts and opts:FindFirstChild("container")

    if not v2 then
        return
    end

    local u20 = nil
    local template = v2:FindFirstChild("template")

    if template then
        local v3 = template:Clone()
        v3.Name = "LEAVE TEAM"
        v3.txt.Text = "LEAVE TEAM"
        v3.LayoutOrder = 1
        v3.Visible = true
        v3.Parent = v2

        v3.MouseButton1Click:Connect(function()
            -- Line: 215
            -- upvalues: u273 (upval), clearOpts (upval), CrewTeam (upval), u20 (ref)
            if os.clock() < u273 then
                clearOpts()
                CrewTeam:FireServer("leave")

                return
            end

            u273 = os.clock() + 4
            u20.txt.Text = "CONFIRM LEAVE?"

            task.delay(
                4,
                function() -- Line: 223; upvalues: u20 (upval), u273 (upval)
                    if u20.Parent then
                        local v1 = os.clock()

                        if u273 <= v1 then
                            u20.txt.Text = "LEAVE TEAM"
                        end
                    end
                end
            )
        end)

        table.insert(u269, v3)

        v1 = v3
    else
        v1 = nil
    end

    u20 = v1
    local template_2 = v2:FindFirstChild("template")

    if template_2 then
        local v4 = template_2:Clone()
        v4.Name = "WAIT IN LOBBY"
        v4.txt.Text = "WAIT IN LOBBY"
        v4.LayoutOrder = 2
        v4.Visible = true
        v4.Parent = v2

        v4.MouseButton1Click:Connect(function() -- Line: 229; upvalues: stopSpectating (upval), CrewEvent (upval)
            stopSpectating()
            CrewEvent:FireServer("lobby")
        end)

        table.insert(u269, v4)
    end
end

local function startSpectating(a1)
    -- Line: 235
    -- upvalues: stopSpectating (val), u261 (ref), showOpts (val), u265 (ref), clearOpts (val)
    stopSpectating()

    u261 = a1

    if _G.Spectate and _G.Spectate.Start then
        _G.Spectate.Start(a1)
    end

    showOpts()

    table.insert(
        u265,
        ((a1:GetAttributeChangedSignal("Dead")):Connect(function() -- Line: 242; upvalues: a1 (val), clearOpts (upval)
            if a1:GetAttribute("Dead") then
                clearOpts()
            end
        end))
    )

    table.insert(
        u265,
        (a1.AncestryChanged:Connect(function() -- Line: 247; upvalues: a1 (val), stopSpectating (upval)
            if not a1:IsDescendantOf(workspace) then
                stopSpectating()
            end
        end))
    )
end

local function knockout(a1) -- Line: 254; upvalues: CrewHullSync (val), u228 (val), startSpectating (val)
    if a1 and a1.Parent then
        CrewHullSync.detach()

        shared.crewAssist = false
        shared.crewAssisting = false

        if shared.RemoveTankFunc then
            local success, err = pcall(shared.RemoveTankFunc)

            if not success then
                warn("[CrewClient] teardown failed:", err)
            end
        end

        local GameGui = u228:FindFirstChild("GameGui")

        if GameGui then
            GameGui.Enabled = true
        end

        startSpectating(a1)
    end
end

local function rejoin(a1)
    -- Line: 266
    -- upvalues: stopSpectating (val), u228 (val), CrewHullSync (val), CrewEvent (val)
    if a1 and a1.Parent and not a1:GetAttribute("Dead") then
        stopSpectating()

        if _G.spectating and _G.togglespectate then
            _G.togglespectate()
        end

        local SpawnGui = u228:FindFirstChild("SpawnGui")
        local spawn = u228:FindFirstChild("spawn")

        if not SpawnGui then
            if spawn and spawn.Enabled then
                if shared.closetransition then
                    pcall(shared.closetransition)
                end

                if SpawnGui then
                    SpawnGui.Enabled = false
                end

                if spawn then
                    spawn.Enabled = false
                end
            end
        elseif SpawnGui.Enabled or spawn and spawn.Enabled then
            if shared.closetransition then
                pcall(shared.closetransition)
            end

            if SpawnGui then
                SpawnGui.Enabled = false
            end

            if spawn then
                spawn.Enabled = false
            end
        end

        CrewHullSync.detach()

        shared.crewAssist = false
        shared.crewAssisting = false

        if shared.RemoveTankFunc then
            local success_2, err = pcall(shared.RemoveTankFunc)

            if not success_2 then
                warn("[CrewClient] teardown failed:", err)
            end
        end

        CrewEvent:FireServer("rejoinready")
    end
end

local function relaunch(a1) -- Line: 291; upvalues: CrewHullSync (val), CrewEvent (val)
    CrewHullSync.detach()

    shared.crewAssist = false
    shared.crewAssisting = false

    if shared.RemoveTankFunc then
        local success, err = pcall(shared.RemoveTankFunc)

        if not success then
            warn("[CrewClient] teardown failed:", err)
        end
    end

    if a1 and a1.Parent and not a1:GetAttribute("Dead") then
        CrewEvent:FireServer("swapready")
    end
end

local function assist(a1) -- Line: 299
    local _shared = shared
    _shared.crewAssist = a1 == true
    local crewHud = shared.crewHud

    if crewHud and crewHud.flash and crewHud:alive() then
        crewHud:flash(if not a1 then "Driver stopped assisting repairs" else "Driver is assisting repairs")
    end
end

local function recoil(a1, a2, a3) -- Line: 307; upvalues: CrewRole (val)
    if typeof(a1) == "Instance" and typeof(a2) == "Vector3" and typeof(a3) == "Vector3" then
        if a1.Parent then
            local v1 = CrewRole.isDriver()
                and CrewRole.inCrew() and CrewRole.chassisName() == a1.Name

            if v1 then
                local HullNode = a1:FindFirstChild("HullNode")

                if HullNode then
                    HullNode:ApplyImpulseAtPosition(a2, a3)
                end
            end
        end
    end
end

if CrewEvent then
    CrewEvent.OnClientEvent:Connect(function(a1, a2, a3, a4)
        -- Line: 321
        -- upvalues: CrewHullSync (val), CrewEvent (val), u228 (val), startSpectating (val), rejoin (val), recoil (val)
        if a1 == "relaunch" then
            CrewHullSync.detach()

            shared.crewAssist = false
            shared.crewAssisting = false

            if shared.RemoveTankFunc then
                local success, err = pcall(shared.RemoveTankFunc)

                if not success then
                    warn("[CrewClient] teardown failed:", err)
                end
            end

            if a2 and a2.Parent then
                if a2:GetAttribute("Dead") then
                    return
                end

                CrewEvent:FireServer("swapready")
            end

            return
        end

        if a1 == "knockout" then
            if a2 then
                if not a2.Parent then
                    return
                end

                CrewHullSync.detach()

                shared.crewAssist = false
                shared.crewAssisting = false

                if shared.RemoveTankFunc then
                    local success_2, err_2 = pcall(shared.RemoveTankFunc)

                    if not success_2 then
                        warn("[CrewClient] teardown failed:", err_2)
                    end
                end

                local GameGui = u228:FindFirstChild("GameGui")

                if GameGui then
                    GameGui.Enabled = true
                end

                startSpectating(a2)
            end

            return
        end

        if a1 == "rejoin" then
            rejoin(a2)
            return
        end

        if a1 == "recoil" then
            recoil(a2, a3, a4)
            return
        end

        if a1 ~= "assist" then
            local crewHud_2 = shared.crewHud

            if crewHud_2 and crewHud_2.onEvent and crewHud_2:alive() then
                crewHud_2:onEvent(a1, a2, a3)
            end

            return
        end

        local _shared_3 = shared
        _shared_3.crewAssist = a2 == true
        local crewHud = shared.crewHud

        if crewHud and crewHud.flash and crewHud:alive() then
            crewHud:flash(if not a2 then "Driver stopped assisting repairs" else "Driver is assisting repairs")
        end
    end)
end

if SpawnClick then
    SpawnClick.OnClientEvent:Connect(function(a1) -- Line: 346; upvalues: stopSpectating (val)
        if a1 == "disable" or a1 == "enable" then
            stopSpectating()
        end
    end)
end

if CrewTeam then
    CrewTeam.OnClientEvent:Connect(function(a1) -- Line: 354; upvalues: clearOpts (val)
        if a1 == "dissolved" then
            clearOpts()
        end
    end)
end