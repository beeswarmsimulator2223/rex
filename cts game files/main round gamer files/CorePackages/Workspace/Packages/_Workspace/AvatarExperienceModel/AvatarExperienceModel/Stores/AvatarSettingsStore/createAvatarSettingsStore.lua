-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Stores.AvatarSettingsStore.createAvatarSettingsStore
-- Decompile time: 4.39 ms

local Parent = script:FindFirstAncestor("AvatarExperienceModel").Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)

local function createDefaultScalesRules() -- Line: 68
    return {
        height = {min = 0.9, max = 1.05, increment = 0.01},
        width = {min = 0.7, max = 1, increment = 0.01},
        head = {min = 0.95, max = 1, increment = 0.01},
        proportion = {min = 0, max = 1, increment = 0.01},
        bodyType = {min = 0, max = 1, increment = 0.01},
    }
end

local function createDefaultAccessoryRefinementTypes() -- Line: 98
    return {Enum.AssetType.Hat.Value, Enum.AssetType.FaceAccessory.Value}
end

local function createDefaultAdjustmentLimitRule(a1, a2, a3) -- Line: 105; types: a1: number, a2: number, a3: number
    return {
        position = {xPosition = a1, yPosition = a1, zPosition = a1},
        rotation = {xRotation = a2, yRotation = a2, zRotation = a2},
        scale = {xScale = a3, yScale = a3, zScale = a3},
    }
end

local function createDefaultAccessoryRefinementLowerBounds()
    -- Line: 129
    -- upvalues: createDefaultAdjustmentLimitRule (val)
    return {
        hat = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
        faceAccessory = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
    }
end

local function createDefaultAccessoryRefinementUpperBounds()
    -- Line: 136
    -- upvalues: createDefaultAdjustmentLimitRule (val)
    return {
        hat = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
        faceAccessory = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
    }
end

return function()
    -- Line: 143
    -- upvalues: Signals (val), createDefaultScalesRules (val), createDefaultAdjustmentLimitRule (val)
    -- upvalues: SignalsExperimental (val)
    local v1, u4 = Signals.createSignal(false)
    local v2, u9 = Signals.createSignal(0)
    local v3, u15 = Signals.createSignal((createDefaultScalesRules()))
    local v4, u24 = Signals.createSignal({Enum.AssetType.Hat.Value, Enum.AssetType.FaceAccessory.Value})
    local v5, u39 = Signals.createSignal({
        hat = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
        faceAccessory = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
    })
    local v6, u54 = Signals.createSignal({
        hat = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
        faceAccessory = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
    })

    return {
        getObtainedAvatarRules = v1,
        getMinDeltaBodyColorDifference = v2,
        getScalesRules = v3,
        getAccessoryRefinementTypes = v4,
        getAccessoryRefinementLowerBounds = v5,
        getAccessoryRefinementUpperBounds = v6,
        setAvatarSettings = function(a1, a2, a3, a4, a5)
            -- Line: 159
            -- upvalues: SignalsExperimental (upval), u4 (val), u9 (val), u15 (val), u24 (val), u39 (val), u54 (val)
            -- types: a1: number?, a2: table?, a3: table?, a4: table?, a5: table?
            SignalsExperimental.batch(function()
                -- Line: 166
                -- upvalues: u4 (upval), u9 (upval), a1 (val), u15 (upval), a2 (val), u24 (upval), a3 (val), u39 (upval)
                -- upvalues: a4 (val), u54 (upval), a5 (val)
                u4(true)
                u9(a1)
                u15(a2)
                u24(a3)
                u39(a4)
                u54(a5)
            end)
        end,
        reset = function()
            -- Line: 176
            -- upvalues: SignalsExperimental (upval), u4 (val), u9 (val), u15 (val), createDefaultScalesRules (upval)
            -- upvalues: u24 (val), u39 (val), createDefaultAdjustmentLimitRule (upval), u54 (val)
            SignalsExperimental.batch(function()
                -- Line: 177
                -- upvalues: u4 (upval), u9 (upval), u15 (upval), createDefaultScalesRules (upval), u24 (upval)
                -- upvalues: u39 (upval), createDefaultAdjustmentLimitRule (upval), u54 (upval)
                u4(false)
                u9(0)
                u15((createDefaultScalesRules()))

                u24({
                    Enum.AssetType.Hat.Value,
                    Enum.AssetType.FaceAccessory.Value,
                })

                u39({
                    hat = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
                    faceAccessory = createDefaultAdjustmentLimitRule(-0.25, -30, 0.8),
                })

                u54({
                    hat = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
                    faceAccessory = createDefaultAdjustmentLimitRule(0.25, 30, 1.2),
                })
            end)
        end,
    }
end