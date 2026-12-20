-- Script path: game:GetService("ReplicatedStorage").summarychars.ondrab2014.Animate
-- Decompile time: 167.65 ms

local v1
local Parent = script.Parent
local Humanoid = Parent:WaitForChild("Humanoid")
local u6 = "Standing"

local function getRigScale() -- Line: 5; upvalues: Parent (val)
    return Parent:GetScale()
end

local ScaleDampeningPercent = script:FindFirstChild("ScaleDampeningPercent")
local u19 = script:GetAttribute("PerCharacterAnimationPacks") == true
local success, err = pcall(function() -- Line: 17
    return UserSettings():IsUserFeatureEnabled("UserAnimateRemoveEmoteChatHook")
end)
local u26 = ""
local u27 = false
local u28 = nil
local u29 = nil
local u30 = nil
local u31 = 1
local u32 = nil
local u33 = nil
local u34 = nil
local u35 = {}
local u36 = {}
local u37 = {
    idle = {
        {id = "http://www.roblox.com/asset/?id=507766666", weight = 1},
        {id = "http://www.roblox.com/asset/?id=507766951", weight = 1},
        {id = "http://www.roblox.com/asset/?id=507766388", weight = 9},
    },
    walk = {{id = "http://www.roblox.com/asset/?id=507777826", weight = 10}},
    run = {{id = "http://www.roblox.com/asset/?id=507767714", weight = 10}},
    swim = {{id = "http://www.roblox.com/asset/?id=507784897", weight = 10}},
    swimidle = {{id = "http://www.roblox.com/asset/?id=507785072", weight = 10}},
    jump = {{id = "http://www.roblox.com/asset/?id=507765000", weight = 10}},
    fall = {{id = "http://www.roblox.com/asset/?id=507767968", weight = 10}},
    climb = {{id = "http://www.roblox.com/asset/?id=507765644", weight = 10}},
    sit = {{id = "http://www.roblox.com/asset/?id=2506281703", weight = 10}},
    toolnone = {{id = "http://www.roblox.com/asset/?id=507768375", weight = 10}},
    toolslash = {{id = "http://www.roblox.com/asset/?id=522635514", weight = 10}},
    toollunge = {{id = "http://www.roblox.com/asset/?id=522638767", weight = 10}},
    wave = {{id = "http://www.roblox.com/asset/?id=507770239", weight = 10}},
    point = {{id = "http://www.roblox.com/asset/?id=507770453", weight = 10}},
    dance = {
        {id = "http://www.roblox.com/asset/?id=507771019", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507771955", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507772104", weight = 10},
    },
    dance2 = {
        {id = "http://www.roblox.com/asset/?id=507776043", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507776720", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507776879", weight = 10},
    },
    dance3 = {
        {id = "http://www.roblox.com/asset/?id=507777268", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507777451", weight = 10},
        {id = "http://www.roblox.com/asset/?id=507777623", weight = 10},
    },
    laugh = {{id = "http://www.roblox.com/asset/?id=507770818", weight = 10}},
    cheer = {{id = "http://www.roblox.com/asset/?id=507770677", weight = 10}},
}
local u84 = {
    wave = false,
    point = false,
    dance = true,
    dance2 = true,
    dance3 = true,
    laugh = false,
    cheer = false,
}
local u85 = nil
local u86 = nil
local u87 = nil
local u88 = nil
local u89 = nil
local success_2, err_2 = pcall(function() -- Line: 133
    return UserSettings():IsUserFeatureEnabled("UserAnimationAbilityManagerFixed")
end)
local u95 = success_2 and err_2

function resetManagerListeners() -- Line: 140; upvalues: u85 (ref), u86 (ref), u87 (ref)
    if u85 then
        u85:Disconnect()

        u85 = nil
    end

    if u86 then
        u86:Disconnect()

        u86 = nil
    end

    if u87 then
        u87:Disconnect()

        u87 = nil
    end
end

function teardownManager() -- Line: 156; upvalues: u88 (ref), u89 (ref)
    resetManagerListeners()

    u88 = nil
    u89 = nil
end

function processIfManagerBelongsToCharacter(a1)
    -- Line: 165
    -- upvalues: Parent (val), u89 (ref), u88 (ref), u85 (ref), u86 (ref), u87 (ref)
    -- types: a1: userdata
    if a1.RootPart ~= Parent.PrimaryPart then
        return false
    end

    if u89 ~= a1 then
        resetManagerListeners()

        u88 = a1.GroundSensor
        u85 = (a1:GetPropertyChangedSignal("GroundSensor")):Connect(function()
            -- Line: 170
            -- upvalues: a1 (val), u85 (upval)
            if processIfManagerBelongsToCharacter(a1) then
                u85:Disconnect()

                u85 = nil
            end
        end)
        u86 = (a1:GetPropertyChangedSignal("RootPart")):Connect(function()
            -- Line: 176
            -- upvalues: a1 (val), u86 (upval)
            if processIfManagerBelongsToCharacter(a1) then
                u86:Disconnect()

                u86 = nil
            end
        end)
        u87 = a1.AncestryChanged:Connect(function(a1, a2) -- Line: 182
            if a2 == nil then
                resetManagerListeners()
                lookForControllerManager()
            end
        end)
        u89 = a1
    end

    return true
end

function setupManager(a1)
    -- Line: 197
    -- upvalues: u89 (ref), u88 (ref), u85 (ref), u86 (ref), Parent (val), u87 (ref)
    -- types: a1: userdata
    u89 = a1
    u88 = a1.GroundSensor
    u85 = (a1:GetPropertyChangedSignal("GroundSensor")):Connect(function()
        -- Line: 201
        -- upvalues: u88 (upval), u89 (upval)
        u88 = u89.GroundSensor
    end)
    u86 = (a1:GetPropertyChangedSignal("RootPart")):Connect(function()
        -- Line: 205
        -- upvalues: a1 (val), Parent (upval)
        if a1.RootPart ~= Parent.PrimaryPart then
            teardownManager()
            lookForControllerManager()
        end
    end)
    u87 = a1.AncestryChanged:Connect(function(a1, a2) -- Line: 212
        if a2 == nil then
            teardownManager()
            lookForControllerManager()
        end
    end)
end

function lookForControllerManager() -- Line: 223; upvalues: u95 (ref), Parent (val), u88 (ref), u89 (ref)
    if not u95 then
        u88 = nil
        u89 = nil
        local ControllerManager_2 = Parent:FindFirstChildOfClass("ControllerManager")

        if ControllerManager_2 then
            processIfManagerBelongsToCharacter(ControllerManager_2)
        end

        if u89 == nil then
            local u41 = nil
            u41 = (Parent.ChildAdded:Connect(function(a1) -- Line: 260; upvalues: u41 (ref)
                if a1:IsA("ControllerManager") and processIfManagerBelongsToCharacter(a1) then
                    u41:Disconnect()

                    u41 = nil
                end
            end))
        end

        return
    end

    local ControllerManager = Parent:FindFirstChildOfClass("ControllerManager")

    if not ControllerManager then
        local u22 = nil
        u22 = (Parent.ChildAdded:Connect(function(a1) -- Line: 241; upvalues: u22 (ref)
            if a1:IsA("ControllerManager") then
                u22:Disconnect()
                lookForControllerManager()
            end
        end))

        return
    end

    if ControllerManager.RootPart == Parent.PrimaryPart then
        setupManager(ControllerManager)
        return
    end

    local u12 = nil
    u12 = ((ControllerManager:GetPropertyChangedSignal("RootPart")):Connect(function()
        -- Line: 232
        -- upvalues: ControllerManager (val), Parent (upval), u12 (ref)
        if ControllerManager.RootPart == Parent.PrimaryPart then
            u12:Disconnect()
            setupManager(ControllerManager)
        end
    end))
end

lookForControllerManager()
math.randomseed(tick())

function findExistingAnimationInSet(a1, a2) -- Line: 275
    if a1 ~= nil and a2 ~= nil then
        local count = a1.count

        for i = 1, count do
            if a1[i].anim.AnimationId == a2.AnimationId then
                return i
            end
        end

        return 0
    end

    return 0
end

function configureAnimationSet(a1, a2)
    -- Line: 289
    -- upvalues: u36 (val), u26 (ref), u84 (val), u27 (ref), u28 (ref), u33 (ref), u19 (val), u35 (val), Humanoid (val)
    -- upvalues: u31 (ref)
    local AnimationId, count_4
    local v1 = nil
    local animId = nil

    if u36[a1] ~= nil and u26 ~= "" and u84[u26] == nil and not u27 then
        if a1 == u26 then
            v1 = u28
        elseif a1 == "run" and u26 == "walk" then
            v1 = u33
        end

        if v1 ~= nil then
            local count = u36[a1].count

            for i = 1, count do
                if u36[a1][i].anim == v1 then
                    animId = u36[a1][i].animId
                    break
                end
            end
        end
    end

    if u36[a1] ~= nil then
        for k, v in pairs(u36[a1].connections) do
            v:disconnect()
        end
    end

    u36[a1] = {}
    local v2 = u36[a1]
    v2.count = 0
    v2 = u36[a1]
    v2.totalWeight = 0
    v2 = u36[a1]
    v2.connections = {}
    local u79 = true

    if u19
        or not (pcall(function() -- Line: 340; upvalues: u79 (ref)
            u79 = game:GetService("StarterPlayer").AllowCustomAnimations
        end)) then
        u79 = true
    end

    local v3 = script:FindFirstChild(a1)

    if u79 and v3 ~= nil then
        local Value, Weight, count_2, v4
        table.insert(
            u36[a1].connections,
            (v3.ChildAdded:connect(function(a1_2) -- Line: 349; upvalues: a1 (val), a2 (val)
                configureAnimationSet(a1, a2)
            end))
        )

        table.insert(
            u36[a1].connections,
            (v3.ChildRemoved:connect(function(a1_2) -- Line: 350; upvalues: a1 (val), a2 (val)
                configureAnimationSet(a1, a2)
            end))
        )

        for k2, j in pairs(v3:GetChildren()) do
            if j:IsA("Animation") then
                Value = 1
                Weight = j:FindFirstChild("Weight")

                if Weight ~= nil then
                    Value = Weight.Value
                end

                v4 = u36[a1]
                v4.count = u36[a1].count + 1
                count_2 = u36[a1].count
                v4 = u36[a1]
                v4[count_2] = {}
                u36[a1][count_2].anim = j
                v4 = u36[a1][count_2]
                v4.animId = j.AnimationId
                u36[a1][count_2].weight = Value
                v4 = u36[a1]
                v4.totalWeight = u36[a1].totalWeight + u36[a1][count_2].weight

                table.insert(
                    u36[a1].connections,
                    (j.Changed:connect(function(a1_2) -- Line: 367; upvalues: a1 (val), a2 (val)
                        configureAnimationSet(a1, a2)
                    end))
                )

                table.insert(
                    u36[a1].connections,
                    (j.ChildAdded:connect(function(a1_2) -- Line: 368; upvalues: a1 (val), a2 (val)
                        configureAnimationSet(a1, a2)
                    end))
                )

                table.insert(
                    u36[a1].connections,
                    (j.ChildRemoved:connect(function(a1_2) -- Line: 369; upvalues: a1 (val), a2 (val)
                        configureAnimationSet(a1, a2)
                    end))
                )
            end
        end
    end

    if u36[a1].count <= 0 then
        local v5

        for k3, k4 in pairs(a2) do
            v5 = u36[a1]
            v5[k3] = {}
            v5 = u36[a1][k3]
            v5.anim = Instance.new("Animation")
            u36[a1][k3].anim.Name = a1
            u36[a1][k3].anim.AnimationId = k4.id
            v5 = u36[a1][k3]
            v5.animId = k4.id
            v5 = u36[a1][k3]
            v5.weight = k4.weight
            v5 = u36[a1]
            v5.count = u36[a1].count + 1
            v5 = u36[a1]
            v5.totalWeight = u36[a1].totalWeight + k4.weight
        end
    end

    v3 = {}

    for k5, n in pairs(u36) do
        count_4 = n.count

        for m = 1, count_4 do
            AnimationId = n[m].anim.AnimationId
            v3[AnimationId] = true

            if u35[AnimationId] == nil then
                u35[AnimationId] = (Humanoid:LoadAnimation(n[m].anim))
            end
        end
    end

    for k6, i5 in pairs(u35) do
        if not v3[k6] then
            i5:Destroy()

            u35[k6] = nil
        end
    end

    if animId ~= nil then
        local v6
        local animId_2 = nil
        local v7 = false
        local count_3 = u36[a1].count

        for i6 = 1, count_3 do
            v6 = u36[a1][i6]

            if v6.anim == v1 then
                animId_2 = v6.animId
            end

            if v6.animId == animId then
                v7 = true
            end
        end

        if if animId_2 == nil then not v7 else animId_2 ~= animId then
            v7 = u31
            u28 = nil

            playAnimation(u26, 0.1, Humanoid)
            setAnimationSpeed(v7)
        end
    end
end

function scriptChildModified(a1) -- Line: 461; upvalues: u37 (val)
    local v1 = u37[a1.Name]

    if v1 ~= nil then
        configureAnimationSet(a1.Name, v1)
    end
end

script.ChildAdded:connect(scriptChildModified)
script.ChildRemoved:connect(scriptChildModified)

local Animator = if not Humanoid then nil else Humanoid:FindFirstChildOfClass("Animator")

if Animator then
    for i, v in ipairs((Animator:GetPlayingAnimationTracks())) do
        v:Stop(0)
        v:Destroy()
    end
end

for k, i2 in pairs(u37) do
    configureAnimationSet(k, i2)
end

local u168 = "None"
local u169 = 0
local u170 = 0

function stopAllAnimations()
    -- Line: 500
    -- upvalues: u26 (ref), u84 (val), u27 (ref), u28 (ref), u30 (ref), u29 (ref), u34 (ref), u32 (ref), u33 (ref)
    local v1 = u26

    if u84[v1] ~= nil and u84[v1] == false then
        v1 = "idle"
    end

    if u27 then
        v1 = "idle"
        u27 = false
    end

    u26 = ""
    u28 = nil

    if u30 ~= nil then
        u30:disconnect()
    end

    if u29 ~= nil then
        u29:Stop()
        u29:Destroy()

        u29 = nil
    end

    if u34 ~= nil then
        u34:disconnect()
    end

    if u32 ~= nil then
        u32:Stop()
        u32:Destroy()

        u32 = nil
        u33 = nil
    end

    return v1
end

local function rigAttachmentY(a1, a2) -- Line: 548
    local v1 = a1 and a1:FindFirstChild(a2)

    if v1 and v1:IsA("Attachment") then
        return v1.Position.Y
    end

    return 0
end

local function legChainBottomY(a1, a2) -- Line: 557; upvalues: Parent (val)
    local v1, v2
    local v3 = a2 .. "HipRigAttachment"
    local v4 = a2 .. "KneeRigAttachment"
    local v5 = a2 .. "AnkleRigAttachment"
    local v6 = 0
    local v7 = Parent:FindFirstChild(a2 .. "UpperLeg")

    if v7 and v7:IsA("BasePart") then
        v2 = v7 and v7:FindFirstChild(v3)
        local Y = if not v2 then 0 else if not v2:IsA("Attachment") then 0 else v2.Position.Y
        v1 = v7 and v7:FindFirstChild(v4)
        v6 = v6
            + (Y
                - (if not v1 then 0 else if not v1:IsA("Attachment") then 0 else v1.Position.Y))
    end

    v7 = Parent:FindFirstChild(a2 .. "LowerLeg")

    if v7 and v7:IsA("BasePart") then
        v2 = v7 and v7:FindFirstChild(v4)
        local Y_3 = if not v2 then 0 else if not v2:IsA("Attachment") then 0 else v2.Position.Y
        v1 = v7 and v7:FindFirstChild(v5)
        v6 = v6
            + (Y_3
                - (if not v1 then 0 else if not v1:IsA("Attachment") then 0 else v1.Position.Y))
    end

    v7 = Parent:FindFirstChild(a2 .. "Foot")

    if v7 and v7:IsA("BasePart") then
        v4 = v7 and v7:FindFirstChild(v5)
        v6 = v6
            + ((if not v4 then 0 else if not v4:IsA("Attachment") then 0 else v4.Position.Y)
                + v7.Size.Y / 2)
    end

    v7 = a1 and a1:FindFirstChild(v3)

    return (if not v7 then 0 else if not v7:IsA("Attachment") then 0 else v7.Position.Y) - v6
end

local function hasSingleCollider() -- Line: 578; upvalues: Parent (val)
    local v1
    local CollisionPart = Parent:FindFirstChild("CollisionPart")
    local Weld = CollisionPart
        and CollisionPart:IsA("BasePart") and CollisionPart:FindFirstChildOfClass("Weld")
    local v2 = Parent:FindFirstChild("HumanoidRootPart")

    if not Weld or v2 == nil then
        v1 = false
    else
        v1 = true

        if Weld.Part1 ~= v2 then
            v1 = false
        end
    end

    return v1
end

local function getAnimationHipHeight()
    -- Line: 585
    -- upvalues: Parent (val), hasSingleCollider (val), legChainBottomY (val), Humanoid (val)
    local LowerTorso = Parent:FindFirstChild("LowerTorso")

    if LowerTorso and hasSingleCollider() then
        local LeftHipRigAttachment = LowerTorso:FindFirstChild("LeftHipRigAttachment")
        local RightHipRigAttachment = LowerTorso:FindFirstChild("RightHipRigAttachment")

        if not LeftHipRigAttachment or not LeftHipRigAttachment:IsA("Attachment") then
            LeftHipRigAttachment = nil
        end

        if not RightHipRigAttachment or not RightHipRigAttachment:IsA("Attachment") then
            RightHipRigAttachment = nil
        end

        if not LeftHipRigAttachment and not RightHipRigAttachment then
            return Humanoid.HipHeight
        end

        local v1 = math.min(LeftHipRigAttachment and LeftHipRigAttachment.Position.Y or (1 / 0), RightHipRigAttachment and RightHipRigAttachment.Position.Y or (1 / 0))
        local v2 = v1 - legChainBottomY(LowerTorso, "Left")
        local v3 = v1 - legChainBottomY(LowerTorso, "Right")
        v1 = math.max(v2, v3)
        local v4 = if not ((math.abs(v2 - v3)) < v1 * 0.05) then
            v1
        else
            math.min(v2, v3)

        if v4 > 0 then
            return v4
        end
    end

    return Humanoid.HipHeight
end

function getHeightScale()
    -- Line: 609
    -- upvalues: Humanoid (val), getRigScale (val), getAnimationHipHeight (val), ScaleDampeningPercent (ref)
    if not Humanoid or not Humanoid.AutomaticScalingEnabled then
        return getRigScale()
    end

    local v1 = getAnimationHipHeight()
    local v2 = v1 / 2

    if ScaleDampeningPercent == nil then
        ScaleDampeningPercent = script:FindFirstChild("ScaleDampeningPercent")
    end

    if ScaleDampeningPercent ~= nil then
        v2 = 1 + (v1 - 2) * ScaleDampeningPercent.Value / 2
    end

    return v2
end

local function rootMotionCompensation(a1) -- Line: 630
    return a1 * 1.25 / getHeightScale()
end

local function setRunSpeed(a1) -- Line: 638; upvalues: u29 (ref), u32 (ref), u31 (ref)
    local v1 = a1 * 1.25 / getHeightScale()
    local v2 = 0.0001
    local v3 = 0.0001
    local v4 = 1

    if v1 <= 0.5 then
        v2 = 1
        v4 = v1 / 0.5
    elseif not (v1 < 1) then
        v4 = v1 / 1
        v3 = 1
    else
        local v5 = (v1 - 0.5) / 0.5
        v2 = 1 - v5
        v3 = v5
    end

    u29:AdjustWeight(v2)
    u32:AdjustWeight(v3)
    u29:AdjustSpeed(v4)
    u32:AdjustSpeed(v4)

    u31 = a1
end

function setAnimationSpeed(a1) -- Line: 670; upvalues: u26 (ref), setRunSpeed (val), u31 (ref), u29 (ref)
    if u26 == "walk" then
        setRunSpeed(a1)
        return
    end

    if a1 ~= u31 then
        u29:AdjustSpeed(a1)
    end
end

function keyFrameReachedFunc(a1)
    -- Line: 681
    -- upvalues: u26 (ref), u32 (ref), u29 (ref), u84 (val), u27 (ref), u31 (ref), Humanoid (val)
    if a1 == "End" then
        if u26 ~= "walk" then
            local v1 = u26

            if u84[v1] ~= nil and u84[v1] == false then
                v1 = "idle"
            end

            if u27 then
                if u29.Looped then
                    return
                end

                v1 = "idle"
                u27 = false
            end

            local v2 = u31
            playAnimation(v1, 0.15, Humanoid)
            setAnimationSpeed(v2)
        else
            if u32.Looped ~= true then
                u32.TimePosition = 0
            end

            if u29.Looped ~= true then
                u29.TimePosition = 0
            end
        end
    end
end

function rollAnimation(a1) -- Line: 714; upvalues: u36 (val)
    local v1 = math.random(1, u36[a1].totalWeight)
    local v2 = 1

    while u36[a1][v2].weight < v1 do
        v1 = v1 - u36[a1][v2].weight
        v2 = v2 + 1
    end

    return v2
end

local function switchToAnim(a1, a2, a3, a4)
    -- Line: 725
    -- upvalues: u28 (ref), u29 (ref), u32 (ref), u33 (ref), u31 (ref), u26 (ref), u30 (ref), u36 (val), u34 (ref)
    if a1 ~= u28 then
        if u29 ~= nil then
            u29:Stop(a3)
            u29:Destroy()
        end

        if u32 ~= nil then
            u32:Stop(a3)
            u32:Destroy()

            u32 = nil
            u33 = nil
        end

        u31 = 1
        u29 = a4:LoadAnimation(a1)
        u29.Priority = Enum.AnimationPriority.Core

        u29:Play(a3)

        u26 = a2
        u28 = a1

        if u30 ~= nil then
            u30:disconnect()
        end

        u30 = u29.KeyframeReached:connect(keyFrameReachedFunc)

        if a2 == "walk" then
            u33 = u36.run[(rollAnimation("run"))].anim
            u32 = a4:LoadAnimation(u33)
            u32.Priority = Enum.AnimationPriority.Core

            u32:Play(a3)

            if u34 ~= nil then
                u34:disconnect()
            end

            u34 = u32.KeyframeReached:connect(keyFrameReachedFunc)
        end
    end
end

function playAnimation(a1, a2, a3) -- Line: 776; upvalues: u36 (val), switchToAnim (val), u27 (ref)
    local v1 = rollAnimation(a1)
    switchToAnim(u36[a1][v1].anim, a1, a2, a3)

    u27 = false
end

function playEmote(a1, a2, a3) -- Line: 784; upvalues: switchToAnim (val), u27 (ref)
    switchToAnim(a1, a1.Name, a2, a3)

    u27 = true
end

local u200 = ""
local u201 = nil
local u202 = nil
local u203 = nil

function toolKeyFrameReachedFunc(a1) -- Line: 797; upvalues: u200 (ref), Humanoid (val)
    if a1 == "End" then
        playToolAnimation(u200, 0, Humanoid)
    end
end

function playToolAnimation(a1, a2, a3, a4)
    -- Line: 804
    -- upvalues: u36 (val), u202 (ref), u201 (ref), u200 (ref), u203 (ref)
    local v1 = rollAnimation(a1)
    local anim = u36[a1][v1].anim

    if u202 ~= anim then
        if u201 ~= nil then
            u201:Stop()
            u201:Destroy()

            a2 = 0
        end

        u201 = a3:LoadAnimation(anim)

        if a4 then
            u201.Priority = a4
        end

        u201:Play(a2)

        u200 = a1
        u202 = anim
        u203 = u201.KeyframeReached:connect(toolKeyFrameReachedFunc)
    end
end

function stopToolAnimations() -- Line: 831; upvalues: u200 (ref), u203 (ref), u202 (ref), u201 (ref)
    local v1 = u200

    if u203 ~= nil then
        u203:disconnect()
    end

    u200 = ""
    u202 = nil

    if u201 ~= nil then
        u201:Stop()
        u201:Destroy()

        u201 = nil
    end

    return v1
end

function onRunning(a1)
    -- Line: 853
    -- upvalues: u88 (ref), Humanoid (val), u89 (ref), u27 (ref), u6 (ref), u84 (val), u26 (ref)
    local v1 = getHeightScale()

    if u88 ~= nil and Humanoid.EvaluateStateMachine == false then
        local RootPart = Humanoid.RootPart
        local SensedPart = u88.SensedPart

        if SensedPart then
            local VelocityAtPosition = SensedPart:GetVelocityAtPosition(u88.HitFrame.Position)
            local AssemblyLinearVelocity = RootPart.AssemblyLinearVelocity
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X - VelocityAtPosition.X, 0, AssemblyLinearVelocity.Z - VelocityAtPosition.Z).Magnitude
            local Magnitude_2 = u89.MovingDirection.Magnitude

            if Magnitude_2 < 0.1 then
                Magnitude = 0
                Magnitude_2 = 0
            elseif Magnitude_2 > 1 then
                Magnitude_2 = 1
            end

            a1 = Magnitude * Magnitude_2
        end
    end

    if (u27 and Humanoid.MoveDirection == Vector3.new(0, 0, 0)
        and Humanoid.WalkSpeed / v1
        or 0.75)
        * v1
        < a1 then
        playAnimation("walk", 0.2, Humanoid)
        setAnimationSpeed(a1 / 16)

        u6 = "Running"

        return
    end

    if u84[u26] == nil and not u27 then
        playAnimation("idle", 0.2, Humanoid)

        u6 = "Standing"
    end
end

function onDied() -- Line: 896; upvalues: u6 (ref)
    u6 = "Dead"
end

function onJumping() -- Line: 900; upvalues: Humanoid (val), u170 (ref), u6 (ref)
    playAnimation("jump", 0.1, Humanoid)

    u170 = 0.31
    u6 = "Jumping"
end

function onClimbing(a1) -- Line: 906; upvalues: Humanoid (val), u6 (ref)
    local v1 = a1 / getHeightScale()
    playAnimation("climb", 0.1, Humanoid)
    setAnimationSpeed(v1 / 5)

    u6 = "Climbing"
end

function onGettingUp() -- Line: 914; upvalues: u6 (ref)
    u6 = "GettingUp"
end

function onFreeFall() -- Line: 918; upvalues: u170 (ref), Humanoid (val), u6 (ref)
    if u170 <= 0 then
        playAnimation("fall", 0.2, Humanoid)
    end

    u6 = "FreeFall"
end

function onFallingDown() -- Line: 925; upvalues: u6 (ref)
    u6 = "FallingDown"
end

function onSeated() -- Line: 929; upvalues: u6 (ref)
    u6 = "Seated"
end

function onPlatformStanding() -- Line: 933; upvalues: u6 (ref)
    u6 = "PlatformStanding"
end

function onSwimming(a1) -- Line: 940; upvalues: Humanoid (val), u6 (ref)
    local v1 = a1 / getHeightScale()

    if not (v1 > 1) then
        playAnimation("swimidle", 0.4, Humanoid)

        u6 = "Standing"

        return
    end

    playAnimation("swim", 0.4, Humanoid)
    setAnimationSpeed(v1 / 10)

    u6 = "Swimming"
end

function animateTool() -- Line: 953; upvalues: u168 (ref), Humanoid (val)
    if u168 == "None" then
        playToolAnimation("toolnone", 0.1, Humanoid, Enum.AnimationPriority.Idle)
        return
    end

    if u168 == "Slash" then
        playToolAnimation("toolslash", 0, Humanoid, Enum.AnimationPriority.Action)
        return
    end

    if u168 ~= "Lunge" then
        return
    end

    playToolAnimation("toollunge", 0, Humanoid, Enum.AnimationPriority.Action)
end

function getToolAnim(a1) -- Line: 970
    for i, v in ipairs(a1:GetChildren()) do
        if v.Name == "toolanim" and v.className == "StringValue" then
            return v
        end
    end

    return nil
end

local u222 = 0

function stepAnimate(a1)
    -- Line: 981
    -- upvalues: u222 (ref), u170 (ref), u6 (ref), Humanoid (val), Parent (val), u168 (ref), u169 (ref), u202 (ref)
    local Tool
    local v1 = a1 - u222
    u222 = a1

    if u170 > 0 then
        u170 = u170 - v1
    end

    if u6 == "FreeFall" and u170 <= 0 then
        playAnimation("fall", 0.2, Humanoid)

        Tool = Parent:FindFirstChildOfClass("Tool")

        if Tool and Tool:FindFirstChild("Handle") then
            v1 = getToolAnim(Tool)

            if v1 then
                u168 = v1.Value
                v1.Parent = nil
                u169 = a1 + 0.3
            end

            if u169 < a1 then
                u169 = 0
                u168 = "None"
            end

            animateTool()

            return
        end

        stopToolAnimations()

        u168 = "None"
        u202 = nil
        u169 = 0

        return
    end

    if u6 == "Seated" then
        playAnimation("sit", 0.5, Humanoid)
        return
    end

    if u6 == "Running" then
        playAnimation("walk", 0.2, Humanoid)
    elseif u6 == "Dead"
        or u6 == "GettingUp"
        or u6 == "FallingDown"
        or u6 == "Seated"
        or u6 == "PlatformStanding" then
        stopAllAnimations()
    end

    Tool = Parent:FindFirstChildOfClass("Tool")

    if Tool and Tool:FindFirstChild("Handle") then
        v1 = getToolAnim(Tool)

        if v1 then
            u168 = v1.Value
            v1.Parent = nil
            u169 = a1 + 0.3
        end

        if u169 < a1 then
            u169 = 0
            u168 = "None"
        end

        animateTool()

        return
    end

    stopToolAnimations()

    u168 = "None"
    u202 = nil
    u169 = 0
end

Humanoid.Died:connect(onDied)
Humanoid.Running:connect(onRunning)
Humanoid.Jumping:connect(onJumping)
Humanoid.Climbing:connect(onClimbing)
Humanoid.GettingUp:connect(onGettingUp)
Humanoid.FreeFalling:connect(onFreeFall)
Humanoid.FallingDown:connect(onFallingDown)
Humanoid.Seated:connect(onSeated)
Humanoid.PlatformStanding:connect(onPlatformStanding)
Humanoid.Swimming:connect(onSwimming)

if not success or not err then
    (game:GetService("Players")).LocalPlayer.Chatted:connect(function(a1)
        -- Line: 1048
        -- upvalues: u6 (ref), u84 (val), Humanoid (val)
        local v1 = ""

        if string.sub(a1, 1, 3) == "/e " then
            v1 = string.sub(a1, 4)
        elseif string.sub(a1, 1, 7) == "/emote " then
            v1 = string.sub(a1, 8)
        end

        if u6 == "Standing" and u84[v1] ~= nil then
            playAnimation(v1, 0.1, Humanoid)
        end
    end)
end

local PlayEmote = script:WaitForChild("PlayEmote")

function PlayEmote.OnInvoke(a1) -- Line: 1063; upvalues: u6 (ref), u84 (val), Humanoid (val), u29 (ref)
    if u6 ~= "Standing" then
        return
    end

    if u84[a1] ~= nil then
        playAnimation(a1, 0.1, Humanoid)
        return true, u29
    end

    if typeof(a1) == "Instance" and a1:IsA("Animation") then
        playEmote(a1, 0.1, Humanoid)
        return true, u29
    end

    return false
end

if Parent.Parent ~= nil then
    playAnimation("idle", 0.1, Humanoid)

    u6 = "Standing"
end

while Parent.Parent ~= nil do
    _, v1 = wait(0.1)
    stepAnimate(v1)
end