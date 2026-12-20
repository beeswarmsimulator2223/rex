-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.Crew.funcs
-- Decompile time: 221.30 ms

local u0 = {}
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local CrewRole = require(script.Parent.Parent:WaitForChild("CrewRole"))

local function capReplenishLimit() -- Line: 17
    local Attribute = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")

    if Attribute == nil then
        return 3
    end

    if Attribute <= 0 then
        return (1 / 0)
    end

    return Attribute
end

local function chassisRoot(a1) -- Line: 24
    return a1.chassis and a1.chassis.PrimaryPart
end

local function onOwnedCap(a1) -- Line: 28
    local CapPoints = workspace:FindFirstChild("CapPoints")
    local chassis = a1.chassis and a1.chassis.PrimaryPart
    local player = a1.player

    if CapPoints and chassis and player and player.Team then
        local Attribute, v1
        local v2 = (player.Team.Name:gsub(" ", "")) .. "Tix"

        for i, v in ipairs(CapPoints:GetChildren()) do
            v1 = v:FindFirstChild("CapCircle")

            if v1 and v1:IsA("BasePart") then
                Attribute = v:GetAttribute(v2)

                if Attribute
                    and Attribute >= 36
                    and (chassis.Position - v1.Position).Magnitude <= v1.Size.X / 2 then
                    return true
                end
            end
        end

        return false
    end

    return false
end

local function crateOwner(a1) -- Line: 47; upvalues: Players (val)
    local creator = a1:FindFirstChild("creator")

    if creator and creator.Value then
        return creator.Value
    end

    local Vehicles = workspace:FindFirstChild("Vehicles")

    if Vehicles then
        local Attribute

        for i, v in ipairs(Vehicles:GetChildren()) do
            if a1:IsDescendantOf(v) and v.PrimaryPart then
                Attribute = v.PrimaryPart:GetAttribute("Owner")
                return Attribute and Players:FindFirstChild(Attribute) or nil
            end
        end
    end

    return nil
end

local function nearFriendlyHealCrate(a1) -- Line: 64; upvalues: CollectionService (val), crateOwner (val)
    local chassis = a1.chassis and a1.chassis.PrimaryPart
    local player = a1.player

    if chassis and player and player.Team then
        local v1, v2

        for i, v in ipairs(CollectionService:GetTagged("showaoe")) do
            if v:IsA("Model") and v.PrimaryPart and v:GetAttribute("func") == "heal" then
                v1 = v:GetAttribute("resources") or 0

                if v1 > 0 then
                    v1 = crateOwner(v)

                    if v1 and v1 ~= player and v1.Team == player.Team then
                        v2 = (v:GetAttribute("radius") or 15) * 3.57

                        if (chassis.Position - v.PrimaryPart.Position).Magnitude <= v2 then
                            return true
                        end
                    end
                end
            end
        end

        return false
    end

    return false
end

local function capReplenishesLeft(a1) -- Line: 84
    local Attribute = a1.chassis and a1.chassis:GetAttribute("CapReplenishesUsed") or 0
    local Attribute_2 = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")

    return (math.max((if Attribute_2 ~= nil then if not (Attribute_2 <= 0) then Attribute_2 else (1 / 0) else 3) - Attribute, 0))
end

local function canReplenish(a1) -- Line: 89; upvalues: onOwnedCap (val), nearFriendlyHealCrate (val)
    local v1

    if not onOwnedCap(a1) then
        v1 = nearFriendlyHealCrate(a1)
    else
        v1 = true
        local Attribute = a1.chassis and a1.chassis:GetAttribute("CapReplenishesUsed") or 0
        local Attribute_2 = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")

        if not (0
            < math.max((if Attribute_2 ~= nil then if not (Attribute_2 <= 0) then Attribute_2 else (1 / 0) else 3) - Attribute, 0)) then
            v1 = nearFriendlyHealCrate(a1)
        end
    end

    return v1
end

local function isStationary(a1) -- Line: 93
    local chassis = a1.chassis and a1.chassis.PrimaryPart
    local v1 = false

    if chassis ~= nil then
        v1 = chassis.AssemblyLinearVelocity.Magnitude < 3
    end

    return v1
end

local function roleRank(a1) -- Line: 98
    if string.find(a1, "Driver") then
        return 1
    end

    if string.find(a1, "Gunner") then
        return 2
    end

    if string.find(a1, "Loader") then
        return 3
    end

    if string.find(a1, "Commander") then
        return 4
    end

    return 5
end

local function deadCrewByImportance(a1) -- Line: 107; upvalues: roleRank (val)
    local Attribute
    local v1 = {}

    for i, v in ipairs(a1.crewAttr) do
        Attribute = v:GetAttribute("Health")

        if Attribute
            and Attribute <= 0
            and not a1.replacingInProgress[v.Name]
            and not a1.handoffPending[v.Name]
            and not a1.replenishPending[v.Name] then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 119; upvalues: roleRank (upval)
            local v1 = roleRank(a1.Name)
            local v2 = roleRank(a2.Name)

            if v1 ~= v2 then
                return v1 < v2
            end

            return a1.Name < a2.Name
        end
    )

    return v1
end

function u0.startReplenishSpinner(a1)
    -- Line: 127
    -- upvalues: onOwnedCap (val), TweenService (val), RunService (val), nearFriendlyHealCrate (val)
    -- upvalues: deadCrewByImportance (val)
    if a1.replenishing then
        return
    end

    a1.replenishing = true
    local u6, u7, u8, u9, u10, u11 = shared.makeRepairGui("rbxassetid://102207063102282")
    u6.Name = "ReplenishCrew"

    if onOwnedCap(a1) then
        local TextLabel = Instance.new("TextLabel")
        TextLabel.Name = "ReplenishesLeft"
        TextLabel.BackgroundTransparency = 1
        TextLabel.AnchorPoint = Vector2.new(0.5, 0)
        TextLabel.Position = UDim2.new(0.5, 0, 1, 0)
        TextLabel.Size = UDim2.new(1.4, 0, 0.3, 0)
        TextLabel.Font = Enum.Font.Gotham
        TextLabel.TextScaled = true
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.TextStrokeTransparency = 0.7
        local Attribute = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")
        local v1 = if Attribute ~= nil then if not (Attribute <= 0) then Attribute else (1 / 0) else 3
        local Attribute_2 = a1.chassis and a1.chassis:GetAttribute("CapReplenishesUsed") or 0
        local Attribute_3 = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")
        local v2 = math.max((if Attribute_3 ~= nil then if not (Attribute_3 <= 0) then Attribute_3 else (1 / 0) else 3) - Attribute_2, 0)

        if v1 == (1 / 0) then
            TextLabel.Text = "Replenishes left: Unlimited"
        elseif not (v2 <= 1) then
            TextLabel.Text = "Replenishes left: " .. v2 .. "/" .. v1
        else
            TextLabel.Text = "Last Replenishment!"
            TextLabel.TextColor3 = Color3.fromRGB(255, 170, 60)
        end

        TextLabel.ZIndex = 10
        TextLabel.Parent = u6
    end

    local u120 = 0
    local u121 = false

    local function fadeOut(a1_2)
        -- Line: 164
        -- upvalues: u121 (ref), a1 (val), u6 (val), TweenService (upval), u8 (val), u7 (val)
        local v1, v2

        if u121 then
            return
        end

        u121 = true
        a1.replenishing = false

        task.defer(function() -- Line: 168; upvalues: u6 (upval)
            task.wait(0.5)
            u6:Destroy()
        end)

        local v3 = a1_2 and Color3.fromRGB(155, 255, 0) or Color3.fromRGB(170, 170, 170)
        TweenService:Create(
            u6,
            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {ImageTransparency = 1}
        ):Play()

        TweenService:Create(
            u8,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {ImageColor3 = v3}
        ):Play()

        TweenService:Create(
            u7,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {ImageColor3 = v3}
        ):Play()

        for i, v in ipairs(u6:GetDescendants()) do
            if v:IsA("ImageLabel") then
                v2 = TweenService
                v1 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                v2:Create(
                    v,
                    v1,
                    {ImageTransparency = 1}
                ):Play()
            end
        end
    end

    local u141 = nil
    u141 = RunService.Heartbeat:Connect(function(a1_2)
        -- Line: 184
        -- upvalues: a1 (val), onOwnedCap (upval), nearFriendlyHealCrate (upval), u141 (ref), fadeOut (val), u120 (ref)
        -- upvalues: u9 (val), u10 (val), u11 (val), deadCrewByImportance (upval)
        if not a1.chassis:GetAttribute("Dead")
            and workspace.Vehicles:FindFirstChild(a1.chassis.Name) then
            local v1
            local v2 = a1

            if not onOwnedCap(v2) then
                v1 = nearFriendlyHealCrate(v2)
            else
                v1 = true
                local Attribute = v2.chassis and v2.chassis:GetAttribute("CapReplenishesUsed") or 0
                local Attribute_2 = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")

                if not (0
                    < math.max((if Attribute_2 ~= nil then if not (Attribute_2 <= 0) then Attribute_2 else (1 / 0) else 3) - Attribute, 0)) then
                    v1 = nearFriendlyHealCrate(v2)
                end
            end

            if v1 then
                v2 = a1
                local chassis_2 = v2.chassis and v2.chassis.PrimaryPart
                v1 = false

                if chassis_2 ~= nil then
                    v1 = chassis_2.AssemblyLinearVelocity.Magnitude < 3
                end

                if not v1 then
                    return
                end

                u120 = u120 + a1_2 * 4
                u9.Rotation = math.clamp(u120 * 6, 0, 180)
                u10.Rotation = math.clamp(u120 * 6, 180, 360)

                u11((60 - u120) / 4)

                if not (u120 >= 60) then
                    return
                end

                u141:Disconnect()

                local u111 = deadCrewByImportance(a1)[1]

                if u111 and a1._rReplenish then
                    a1.replenishPending[u111.Name] = true
                    a1._rReplenish:FireServer({u111})

                    task.spawn(function() -- Line: 216; upvalues: u111 (val), a1 (upval), fadeOut (upval)
                        local v1 = tick()

                        repeat
                            task.wait()
                        until 0 < (u111:GetAttribute("Health") or 0) or 4 < tick() - v1

                        a1.replenishPending[u111.Name] = false
                        fadeOut(0 < (u111:GetAttribute("Health") or 0))
                    end)

                    return
                end

                fadeOut(false)

                return
            end
        end

        u141:Disconnect()
        fadeOut(false)
    end)

    if shared.turretConns then
        table.insert(shared.turretConns, u141)
    end

    return u141
end

function u0.startRepairSpinner(a1, a2, a3) -- Line: 232; upvalues: RunService (val), TweenService (val)
    local u6, u7, u8, u9, u10, u11 = shared.makeRepairGui(a3)
    u6.Name = a2
    local u12 = 0
    local u13 = nil
    u13 = RunService.Heartbeat:Connect(function(a1)
        -- Line: 238
        -- upvalues: u12 (ref), u9 (val), u10 (val), u11 (val), a2 (val), u13 (ref), u6 (val), TweenService (upval)
        -- upvalues: u8 (val), u7 (val)
        local v1, v2
        u12 = u12 + a1 * 6
        u9.Rotation = math.clamp(u12 * 6, 0, 180)
        u10.Rotation = math.clamp(u12 * 6, 180, 360)

        u11((60 - u12) / 6)

        if u12 >= 60 then
            u13:Disconnect()

            task.defer(function() -- Line: 246; upvalues: u6 (upval)
                task.wait(0.5)
                u6:Destroy()
            end)

            TweenService:Create(
                u6,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageTransparency = 1}
            ):Play()

            TweenService:Create(
                u8,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageColor3 = Color3.fromRGB(155, 255, 0)}
            ):Play()

            TweenService:Create(
                u7,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageColor3 = Color3.fromRGB(155, 255, 0)}
            ):Play()

            for i, v in ipairs(u6:GetDescendants()) do
                if v:IsA("ImageLabel") then
                    v1 = TweenService
                    v2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                    v1:Create(
                        v,
                        v2,
                        {ImageTransparency = 1}
                    ):Play()
                end
            end
        elseif shared["cancelRepair" .. a2] then
            u13:Disconnect()

            task.defer(function() -- Line: 246; upvalues: u6 (upval)
                task.wait(0.5)
                u6:Destroy()
            end)

            TweenService:Create(
                u6,
                TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageTransparency = 1}
            ):Play()

            TweenService:Create(
                u8,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageColor3 = Color3.fromRGB(155, 255, 0)}
            ):Play()

            TweenService:Create(
                u7,
                TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                {ImageColor3 = Color3.fromRGB(155, 255, 0)}
            ):Play()

            for i2, i3 in ipairs(u6:GetDescendants()) do
                if i3:IsA("ImageLabel") then
                    v1 = TweenService
                    v2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                    v1:Create(
                        i3,
                        v2,
                        {ImageTransparency = 1}
                    ):Play()
                end
            end
        end
    end)

    if shared.turretConns then
        table.insert(shared.turretConns, u13)
    end

    return u13
end

function u0.knockOut(a1) -- Line: 267
    if a1.knockedOut then
        return
    end

    a1.knockedOut = true
    local module = a1.module

    if shared.fkeyhb then
        shared.fkeyhb:Disconnect()
    end

    if shared.fkeyhb2 then
        shared.fkeyhb2:Disconnect()
    end

    if shared.jkeyhb then
        shared.jkeyhb:Disconnect()
    end

    local Sounds = (game:GetService("SoundService")):FindFirstChild("Sounds")

    if Sounds and Sounds:FindFirstChild("eqgroup") then
        Sounds.eqgroup:Destroy()
    end

    local PlayerGui = module.player:FindFirstChild("PlayerGui")
    local RepairGUIs = PlayerGui and PlayerGui:FindFirstChild("RepairGUIs")

    if RepairGUIs and RepairGUIs:FindFirstChild("Frame") then
        RepairGUIs.Frame:Destroy()
    end

    if module.notifGuiOwn then
        local RepairLabel = module.notifGuiOwn:FindFirstChild("RepairLabel")

        if RepairLabel then
            RepairLabel:Destroy()
        end

        local UnRepairLabel = module.notifGuiOwn:FindFirstChild("UnRepairLabel")

        if UnRepairLabel then
            UnRepairLabel:Destroy()
        end
    end

    if workspace:FindFirstChild("Vehicles") then
        for i, v in ipairs(workspace.Vehicles:GetChildren()) do
            if v:FindFirstChild("HullNode") and v.HullNode:FindFirstChild("TrAttach") then
                v.HullNode.TrAttach:Destroy()
            end
        end
    end

    if module.bailOut then
        module.bailOut()
    end
end

local function recomputeMults(a1, a2) -- Line: 308
    local Name, _shared_4, _shared_5
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = 0
    shared.counterCrew = 0
    local v5 = a2

    for i, v in ipairs(a1.crewAttr) do
        if 0 < (v:GetAttribute("Health")) then
            _shared_4 = shared
            _shared_4.counterCrew = _shared_4.counterCrew + 1
            Name = v.Name

            if string.find(Name, "Driver") then
                table.insert(v2, v)
            elseif string.find(Name, "Commander") then
                _shared_5 = shared
                _shared_5.commanderMult = math.clamp(((math.clamp(v:GetAttribute("Health"), 0, (1 / 0))) / v:GetAttribute("TotalHealth")) ^ 0.7, 0, 1)
            elseif string.find(Name, "Loader") then
                table.insert(v1, v)
            elseif string.find(Name, "Gunner") then
                table.insert(v3, v)
            end
        end

        if string.find(v.Name, "Loader") then
            v4 = v4 + 1
        end
    end

    if v4 >= 1 then
        local v6 = 0

        for i2, i3 in ipairs(v1) do
            v6 = v6
                + 1 / #v1
                    * ((math.clamp(i3:GetAttribute("Health"), 0, (1 / 0))) / i3:GetAttribute("TotalHealth"))
                        ^ 0.7
        end

        local _shared = shared
        _shared.loaderMult = math.clamp(v6 / 2 + 0.5, 0, 1)
    end

    v4 = 0

    for i4, j in ipairs(v2) do
        v4 = v4
            + 1 / #v2
                * ((math.clamp(j:GetAttribute("Health"), 0, (1 / 0))) / j:GetAttribute("TotalHealth"))
                    ^ 0.7
    end

    shared.driverMult = math.clamp(v4, 0, 1)
    v4 = 0

    for i5, k in ipairs(v3) do
        v4 = v4
            + 1 / #v3
                * ((math.clamp(k:GetAttribute("Health"), 0, (1 / 0))) / k:GetAttribute("TotalHealth"))
                    ^ 0.7
    end

    shared.gunnerMult = math.clamp(v4, 0, 1)

    if v5 then
        v5.Text = "Crew: "
            .. (tostring(shared.counterCrew)) .. "/" .. tostring(shared.totalCrew)
    end
end

function u0.bindEvents(a1)
    -- Line: 357
    -- upvalues: recomputeMults (val), CrewRole (val), roleRank (val), onOwnedCap (val), nearFriendlyHealCrate (val)
    -- upvalues: deadCrewByImportance (val), u0 (val)
    local v1
    local module = a1.module
    local TextLabel = Instance.new("TextLabel")
    TextLabel.AnchorPoint = Vector2.new(0, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    TextLabel.Text = "Crew: "
        .. (tostring(module.currentCrew)) .. "/" .. tostring(shared.totalCrew)
    TextLabel.Position = UDim2.new(0, 10, 0.646, 0)
    TextLabel.Size = UDim2.new(0.25, 0, 0.02, 0)
    TextLabel.AutomaticSize = Enum.AutomaticSize.X
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextStrokeTransparency = 0.8
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.Visible = false
    TextLabel.Parent = module.player.PlayerGui.ScreenGui

    for i, v in ipairs(a1.crewAttr) do
        local Name = v.Name
        v1 = a1.sharedKeyMap[Name]
        v1 = a1.iconMap[Name]
        v1 = (v:GetAttributeChangedSignal("Health")):Connect(function()
            -- Line: 381
            -- upvalues: v (val), a1 (val), Name (val), recomputeMults (upval), TextLabel (val), CrewRole (upval)
            -- upvalues: roleRank (upval)
            local Attribute = v:GetAttribute("Health")

            if Attribute > 0 then
                a1.replacingInProgress[Name] = false
                a1.replacedState[Name] = false
                a1.handoffPending[Name] = false
                a1.replenishPending[Name] = false
                a1.wasReplaced[Name] = false
                a1.reservedAsReplacer[Name] = nil
            end

            recomputeMults(a1, TextLabel)

            if Attribute <= 0 and not a1.wasReplaced[Name] and CrewRole.replacer() then
                local v1 = a1
                local _pendingDead = a1._pendingDead or {}
                v1._pendingDead = _pendingDead
                a1._pendingDead[Name] = true

                if not a1._resolveQueued then
                    a1._resolveQueued = true
                    task.defer(function() -- Line: 403; upvalues: a1 (upval), roleRank (upval)
                        local v1, v2, v3
                        a1._resolveQueued = false
                        local v4 = {}

                        for k in pairs(a1._pendingDead) do
                            table.insert(v4, k)
                        end

                        a1._pendingDead = {}
                        table.sort(
                            v4,
                            function(a1, a2) -- Line: 408; upvalues: roleRank (upval)
                                local v1 = roleRank(a1)
                                local v2 = roleRank(a2)

                                if v1 ~= v2 then
                                    return v1 < v2
                                end

                                return (a1:lower()) < a2:lower()
                            end
                        )

                        for i, v in ipairs(v4) do
                            v2 = a1
                            v3 = a1.sharedKeyMap[v]
                            v1 = a1.iconMap[v]

                            v2:tryReplace(v, v3, v1)
                        end
                    end)
                end
            end

            if CrewRole.replacer() then
                a1:checkViable()
            end
        end)

        if shared.turretConns then
            table.insert(shared.turretConns, v1)
        end
    end

    if a1._rRepCrew then
        local v2 = a1._rRepCrew.OnClientEvent:Connect(function(a1_2, a2, a3) -- Line: 431; upvalues: a1 (val)
            if a3 ~= false then
                return
            end

            if a1_2 and a2 then
                local Name = a1_2.Name
                local Name_2 = a2.Name
                a1.wasReplaced[Name_2] = false
                a1.reservedAsReplacer[Name_2] = nil
                a1.filledBy[Name] = nil
                a1.handoffPending[Name] = false
                a1.replacedState[Name] = false

                if not a1.chassis:GetAttribute("Dead")
                    and not a1:isAlive(a1.byName[Name])
                    and 2 <= (a1:aliveCount()) then
                    a1:tryReplace(Name, a1.sharedKeyMap[Name], a1.iconMap[Name])
                end
            end
        end)

        if shared.turretConns then
            table.insert(shared.turretConns, v2)
        end
    end

    task.defer(function()
        -- Line: 451
        -- upvalues: a1 (val), CrewRole (upval), module (val), onOwnedCap (upval), nearFriendlyHealCrate (upval)
        -- upvalues: deadCrewByImportance (upval), u0 (upval)
        local Attribute, Attribute_2, Name, PlayerGui, RepairGUIs, chassis, v1, v2, v3
        task.wait(2)

        repeat
            if not a1.chassis:GetAttribute("Dead") and CrewRole.replacer() then
                PlayerGui = module.player:FindFirstChild("PlayerGui")
                RepairGUIs = PlayerGui and PlayerGui:FindFirstChild("RepairGUIs")
                v1 = RepairGUIs and RepairGUIs:FindFirstChild("Frame")

                for i, v in ipairs(a1.crewAttr) do
                    Name = v.Name

                    if (v:GetAttribute("Health")) <= 0
                        and not a1.wasReplaced[Name]
                        and not a1.replacingInProgress[Name] then
                        if not v1 or not v1:FindFirstChild(Name) then
                            a1:tryReplace(Name, a1.sharedKeyMap[Name], a1.iconMap[Name])
                        end
                    end
                end

                if not a1.replenishing then
                    chassis = a1.chassis and a1.chassis.PrimaryPart
                    v2 = false

                    if chassis ~= nil then
                        v2 = chassis.AssemblyLinearVelocity.Magnitude < 3
                    end

                    if v2 then
                        v3 = a1

                        if not onOwnedCap(v3) then
                            v2 = nearFriendlyHealCrate(v3)
                        else
                            v2 = true
                            Attribute = v3.chassis and v3.chassis:GetAttribute("CapReplenishesUsed")
                                or 0
                            Attribute_2 = (game:GetService("ReplicatedStorage")):GetAttribute("CapReplenishLimit")

                            if not (0
                                < math.max((if Attribute_2 ~= nil then if not (Attribute_2 <= 0) then Attribute_2 else (1 / 0) else 3) - Attribute, 0)) then
                                v2 = nearFriendlyHealCrate(v3)
                            end
                        end

                        if v2 and #deadCrewByImportance(a1) > 0 then
                            u0.startReplenishSpinner(a1)
                        end
                    end
                end

                a1:checkViable()
            end

            task.wait(0.4)
        until not a1.chassis
            or a1.chassis:GetAttribute("Dead")
            or not workspace.Vehicles:FindFirstChild(a1.chassis.Name)
    end)
end

return u0