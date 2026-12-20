-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.CharacterModelPool
-- Decompile time: 8.70 ms

local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local u21 = CFrame.new((Vector3.new(0, 150, 0)))
local u27 = game:DefineFastInt("InspectAndBuyClusterCompositionTimeoutMs", 3000)
local u28 = {}
u28.__index = u28

local function setupCharacterModels(a1) -- Line: 25; upvalues: Players (val), RobloxReplicatedStorage (val)
    local v1 = Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R6)
    local v2 = Players:CreateHumanoidModelFromDescriptionAsync(Instance.new("HumanoidDescription"), Enum.HumanoidRigType.R15)
    v1.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v2.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v1.HumanoidRootPart.Anchored = true
    v2.HumanoidRootPart.Anchored = true
    v1.Parent = RobloxReplicatedStorage
    v2.Parent = RobloxReplicatedStorage
    v1.HumanoidRootPart.CFrame = CFrame.new(a1)

    v2:SetPrimaryPartCFrame(v1.HumanoidRootPart.CFrame)

    return v1, v2
end

function u28.new(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: u28 (val), setupCharacterModels (val), RobloxReplicatedStorage (val)
    local v1 = {}
    setmetatable(v1, u28)

    v1.mockApplyDescription = a4
    local v2, v3 = setupCharacterModels(a2)
    v1.r6 = v2
    v1.r15current = v3
    v1.r15offScreen = v3:Clone()
    v1.r15offScreen.Parent = RobloxReplicatedStorage
    v1.avatarType = a3
    v1.worldModelRef = a1
    v1.inProgressPromise = nil
    v1.waitingPromise = nil
    v1.r6Promise = nil
    v1.destroyed = false

    return v1
end

function u28.setupAnimations(a1, a2, a3) -- Line: 83
    a2.Parent = a1.r6
    a3.Parent = a1.r15current
    a3.Archivable = true
    local v1 = a3:Clone()
    v1.Parent = a1.r15offScreen
    v1.Archivable = false
    a3.Archivable = false
end

function u28:getCurrentCharacter() -- Line: 93
    if self.avatarType == Enum.HumanoidRigType.R15 then
        return self.r15current
    end

    return self.r6
end

function u28.isR15(a1) -- Line: 101
    return a1.avatarType == Enum.HumanoidRigType.R15
end

function u28.syncRotation(a1, a2, a3) -- Line: 105
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    _, _, _, v6, v7, v8, v9, v1, v2, v3, v4, v5 = a2.HumanoidRootPart.CFrame:components()
    local p = a3.HumanoidRootPart.CFrame.p
    a3.HumanoidRootPart.CFrame = CFrame.new(p.X, p.Y, p.Z, v6, v7, v8, v9, v1, v2, v3, v4, v5)
end

local function hasLayeredAccessoryUpdates(a1, a2) -- Line: 113
    local Accessories = a1:GetAccessories(false)
    local Accessories_2 = a2:GetAccessories(false)

    if #Accessories_2 == 0 then
        return false
    end

    if #Accessories ~= #Accessories_2 then
        return true
    end

    local v1 = {}

    for i, v in ipairs(Accessories) do
        v1[v.AssetId] = true
    end

    for i2, i3 in ipairs(Accessories_2) do
        if not v1[i3.AssetId] then
            return true
        end
    end

    return false
end

local function hasWrapLayer(a1) -- Line: 139
    return a1:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
end

function u28._doUpdateR6(a1, a2) -- Line: 143; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 144; upvalues: a1 (val), a2 (val)
        a1.r6.Parent = a1.worldModelRef:getValue()

        if not a1.mockApplyDescription then
            a1.r6.Humanoid:ApplyDescriptionAsync(a2)
        else
            a1.mockApplyDescription(a1.r6, a2)
        end

        a1_2(a1:getCurrentCharacter())
    end)
end

function u28._doSimpleUpdateR15(a1, a2) -- Line: 156; upvalues: Promise (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 157; upvalues: a1 (val), a2 (val)
        a1.r15current.Parent = a1.worldModelRef:getValue()

        if not a1.mockApplyDescription then
            a1.r15current.Humanoid:ApplyDescriptionAsync(a2)
        else
            a1.mockApplyDescription(a1.r15current, a2)
        end

        a1_2(a1.r15current)
    end)
end

function u28._updateOffscreenR15(a1, a2) -- Line: 169; upvalues: Promise (val), u21 (val)
    return Promise.new(function(a1_2, a2_2) -- Line: 170; upvalues: a1 (val), u21 (upval), a2 (val)
        a1.r15offScreen.HumanoidRootPart.CFrame = u21
        a1.r15offScreen.Parent = a1.worldModelRef:getValue()

        if not a1.mockApplyDescription then
            a1.r15offScreen.Humanoid:ApplyDescriptionAsync(a2)
        else
            a1.mockApplyDescription(a1.r15offScreen, a2)
        end

        a1_2(a1.r15offScreen)
    end)
end

local function waitForClusterCompositionFinished(a1) -- Line: 186; upvalues: Promise (val), u27 (val)
    if a1:FindFirstChildWhichIsA("WrapLayer", true) ~= nil then
        return Promise.race({
            Promise.fromEvent(a1.Humanoid.ClusterCompositionFinished),
            (Promise.delay(u27 * 0.001)),
        }):andThen(function() -- Line: 193
            return true
        end)
    end

    return Promise.resolve(false)
end

function u28:_completeUpdate() -- Line: 201; upvalues: u21 (val), RobloxReplicatedStorage (val)
    local CFrame_2 = self.r15current.HumanoidRootPart.CFrame
    self.r15offScreen.HumanoidRootPart.CFrame = CFrame_2
    self.r15current.HumanoidRootPart.CFrame = u21
    self.r15current.Parent = RobloxReplicatedStorage
    local r15current_2 = self.r15current
    local r15offScreen = self.r15offScreen
    self.r15offScreen = r15current_2
    self.r15current = r15offScreen

    return self.r15current
end

function u28:_doUpdateR15(a2)
    -- Line: 213
    -- upvalues: hasLayeredAccessoryUpdates (val), waitForClusterCompositionFinished (val)
    if not hasLayeredAccessoryUpdates(self.r15current.Humanoid:GetAppliedDescription(), a2) then
        return self:_doSimpleUpdateR15(a2)
    end

    self.inProgressPromise = ((self:_updateOffscreenR15(a2)):andThen(waitForClusterCompositionFinished)):andThen(function()
        -- Line: 221
        -- upvalues: self (val)
        return self:_completeUpdate()
    end)

    return self.inProgressPromise
end

function u28.maybeUpdateCharacter(a1, a2) -- Line: 234; upvalues: Promise (val)
    if a1.avatarType == Enum.HumanoidRigType.R6 then
        a1.r6Promise = a1:_doUpdateR6(a2)
        return a1.r6Promise
    end

    if a1.inProgressPromise and (a1.inProgressPromise:getStatus()) == Promise.Status.Started then
        local waitingPromise = a1.waitingPromise
        a1.waitingPromise = a1.inProgressPromise:andThen(function() -- Line: 245; upvalues: a1 (val), a2 (val)
            return a1:_doUpdateR15(a2)
        end)

        if waitingPromise then
            waitingPromise:cancel()
        end

        return a1.waitingPromise
    end

    return a1:_doUpdateR15(a2)
end

function u28.switchAvatarType(a1, a2) -- Line: 260; upvalues: RobloxReplicatedStorage (val)
    local r15current, r6

    if a2 == a1.avatarType then
        return a1:getCurrentCharacter()
    end

    a1:_cancelPromises()

    a1.avatarType = a2

    if a2 ~= Enum.HumanoidRigType.R6 then
        r6 = a1.r15current
        r15current = a1.r6
    else
        r6 = a1.r6
        r15current = a1.r15current
    end

    r15current.Parent = RobloxReplicatedStorage
    r15current.Humanoid:UnequipTools()
    a1:syncRotation(r15current, r6)

    return r6
end

function u28.start(a1) -- Line: 286
end

local function cancelPromise(a1) -- Line: 288
    if a1 then
        a1:cancel()
    end
end

function u28:_cancelPromises() -- Line: 294
    local inProgressPromise = self.inProgressPromise

    if inProgressPromise then
        inProgressPromise:cancel()
    end

    local waitingPromise = self.waitingPromise

    if waitingPromise then
        waitingPromise:cancel()
    end

    local r6Promise = self.r6Promise

    if r6Promise then
        r6Promise:cancel()
    end

    self.inProgressPromise = nil
    self.waitingPromise = nil
    self.r6Promise = nil
end

function u28.stop(a1) -- Line: 303; upvalues: RobloxReplicatedStorage (val)
    a1.r6.Parent = RobloxReplicatedStorage
    a1.r15current.Parent = RobloxReplicatedStorage
    a1.r15offScreen.Parent = RobloxReplicatedStorage

    a1:_cancelPromises()
end

function u28.onDestroy(a1) -- Line: 311
    a1:_cancelPromises()
    a1.r6:Destroy()
    a1.r15current:Destroy()
    a1.r15offScreen:Destroy()
end

return u28