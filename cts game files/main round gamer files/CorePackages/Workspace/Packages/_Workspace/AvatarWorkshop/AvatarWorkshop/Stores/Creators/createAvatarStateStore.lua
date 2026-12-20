-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createAvatarStateStore
-- Decompile time: 25.00 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Players = game:GetService("Players")
local AvatarInventory = require(Parent.DataHydration.AvatarInventory)
local Signals = require(Parent.Signals)
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local BodyPartColors = require(AvatarWorkshop.Utils.BodyPartColors)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local equipOutfit = require(AvatarWorkshop.Utils.equipOutfit)

require(AvatarWorkshop.Utils.getOutfitKind)

local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
local saveAvatar = require(AvatarWorkshop.Utils.saveAvatar)
local FFlagAvatarWorkshopTelemetry = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopTelemetry)
local Telemetry = require(AvatarWorkshop.Constants.Telemetry)
local sendCounter = if not FFlagAvatarWorkshopTelemetry then
    nil
else
    require(AvatarWorkshop.Telemetry.sendCounter)
local sendStat = if not FFlagAvatarWorkshopTelemetry then
    nil
else
    require(AvatarWorkshop.Telemetry.sendStat)
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

return function()
    -- Line: 79
    -- upvalues: createSignal (val), createComputed (val), AvatarInventory (val)
    -- upvalues: createAvatarStateFromOutfitDetail (val), HumanoidDescriptionAssets (val), BodyPartColors (val)
    -- upvalues: assetTypeFromId (val), isWearingOutfit (val), equipOutfit (val), Players (val)
    -- upvalues: FFlagAvatarWorkshopTelemetry (val), sendCounter (val), Telemetry (val), saveAvatar (val)
    -- upvalues: sendStat (val)
    local u2, u3 = createSignal(nil)
    local v1 = createComputed(function(a1) -- Line: 85; upvalues: u2 (val)
        local v1 = u2(a1)

        if v1 then
            return v1.humanoidDescription
        end

        return nil
    end)

    local function editDescription(a1) -- Line: 92; upvalues: u2 (val), u3 (val); types: a1: function
        local v1 = u2(false)

        if v1 == nil then
            return
        end

        local v2 = v1.humanoidDescription:Clone()

        if not a1(v2) then
            return
        end

        u3(
            table.freeze({humanoidDescription = v2, rigType = v1.rigType, gearId = v1.gearId})
        )
    end

    local u10, u11 = createSignal(nil)

    local function load(a1) -- Line: 112; upvalues: u3 (val)
        u3(
            table.freeze({
                humanoidDescription = a1.humanoidDescription:Clone(),
                rigType = a1.rigType,
                gearId = a1.gearId,
            })
        )
    end

    local u13 = false
    local v2, u17 = createSignal(false)

    local function loadCurrentAvatar()
        -- Line: 125
        -- upvalues: u13 (ref), u2 (val), u17 (val), AvatarInventory (upval), createAvatarStateFromOutfitDetail (upval)
        -- upvalues: HumanoidDescriptionAssets (upval), load (val), u11 (val)
        if not u13 and u2(false) == nil then
            u13 = true
            u17(false)

            ;(AvatarInventory.fetchCurrentAvatar()):andThen(
                function(a1)
                    -- Line: 131
                    -- upvalues: u13 (upval), u2 (upval), createAvatarStateFromOutfitDetail (upval)
                    -- upvalues: HumanoidDescriptionAssets (upval), load (upval), u11 (upval)
                    u13 = false

                    if u2(false) ~= nil then
                        return
                    end

                    local v1 = createAvatarStateFromOutfitDetail(a1)
                    HumanoidDescriptionAssets.setEquippedEmotes(v1.humanoidDescription, a1.emotes)
                    load(v1)
                    u11(u2(false))
                end,
                function(a1) -- Line: 142; upvalues: u13 (upval), u17 (upval)
                    u13 = false
                    u17(true)

                    if typeof(a1) == "table" then
                        warn("AvatarWorkshop: couldn't load the current avatar:", a1.responseCode, a1.errorMessage)
                        return
                    end

                    warn("AvatarWorkshop: couldn't load the current avatar:", a1)
                end
            )
        end
    end

    local v3 = createComputed(function(a1) -- Line: 157; upvalues: u2 (val)
        local v1 = u2(a1)

        if v1 then
            return v1.rigType
        end

        return nil
    end)
    local u25 = createComputed(function(a1) -- Line: 176; upvalues: u2 (val)
        local v1 = u2(a1)

        if v1 then
            return v1.gearId
        end

        return nil
    end)

    local function setGearId(a1) -- Line: 181; upvalues: u2 (val), u3 (val); types: a1: number?
        local v1 = u2(false)

        if v1 ~= nil and v1.gearId ~= a1 then
            u3(
                table.freeze({
                    humanoidDescription = v1.humanoidDescription,
                    rigType = v1.rigType,
                    gearId = a1,
                })
            )
        end
    end

    local u30 = createComputed(function(a1) -- Line: 207; upvalues: u2 (val), HumanoidDescriptionAssets (upval)
        local v1 = {}
        local v2 = u2(a1)

        if v2 then
            for i, j in HumanoidDescriptionAssets.getEquippedAssetIds(v2.humanoidDescription) do
                v1[j] = true
            end

            if v2.gearId then
                v1[v2.gearId] = true
            end

            for k, n in HumanoidDescriptionAssets.getEquippedEmotes(v2.humanoidDescription) do
                v1[n] = true
            end
        end

        return v1
    end)
    local v4 = createComputed(function(a1) -- Line: 257; upvalues: u2 (val), HumanoidDescriptionAssets (upval)
        local v1 = u2(a1)

        if v1 then
            return (HumanoidDescriptionAssets.getEquippedEmotes(v1.humanoidDescription))
        end

        return {}
    end)

    local function takeOffOutfit(a1)
        -- Line: 276
        -- upvalues: editDescription (val), assetTypeFromId (upval), HumanoidDescriptionAssets (upval), u25 (val)
        -- upvalues: setGearId (val)
        editDescription(function(a1_2)
            -- Line: 277
            -- upvalues: a1 (val), assetTypeFromId (upval), HumanoidDescriptionAssets (upval)
            local v1
            local v2 = false

            for i, j in a1.assets do
                v1 = assetTypeFromId[j.assetType.id]

                if v1 and HumanoidDescriptionAssets.unequipAsset(a1_2, j.id, v1) then
                    v2 = true
                end
            end

            return v2
        end)

        for i, j in a1.assets do
            if j.assetType.id == Enum.AvatarAssetType.Gear.Value
                and (u25(false)) == j.id then
                setGearId(nil)
            end
        end
    end

    local v5 = createComputed(function(a1) -- Line: 313; upvalues: u2 (val), u10 (val)
        return (u2(a1)) ~= u10(a1)
    end)
    local v6, u45 = createSignal(false)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        LocalPlayer.CharacterAdded:Connect(function() -- Line: 323; upvalues: u45 (val)
            u45(false)
        end)
    end

    local function getDroppedAssetIds(a1, a2)
        -- Line: 330
        -- upvalues: HumanoidDescriptionAssets (upval)
        -- types: a1: userdata, a2: userdata
        local v1 = {}

        for i, j in HumanoidDescriptionAssets.getEquippedAssetIds(a2) do
            v1[j] = true
        end

        local v2 = {}
        local v3 = false

        for k, n in HumanoidDescriptionAssets.getEquippedAssetIds(a1) do
            if not v1[n] then
                v2[n] = true
                v3 = true
            end
        end

        if v3 then
            return v2
        end

        return nil
    end

    return {
        getAvatarState = u2,
        getHumanoidDescription = v1,
        getRigType = v3,
        getGearId = u25,
        getLoadCurrentAvatarFailed = v2,
        getEquippedAssetIds = u30,
        getEquippedEmotes = v4,
        getHasChanges = v5,
        getHasPendingAvatar = v6,
        load = load,
        toggleOutfit = function(a1, a2)
            -- Line: 294
            -- upvalues: u2 (val), loadCurrentAvatar (val), isWearingOutfit (upval)
            -- upvalues: createAvatarStateFromOutfitDetail (upval), takeOffOutfit (val), u3 (val), equipOutfit (upval)
            local v1 = u2(false)

            if v1 == nil then
                loadCurrentAvatar()
                return
            end

            local v2 = true

            if a2 ~= "DynamicHead" then
                v2 = true

                if a2 ~= "Shoes" then
                    v2 = a2 == "Animations"
                end
            end

            if v2 and isWearingOutfit(createAvatarStateFromOutfitDetail(a1), a2, v1) then
                takeOffOutfit(a1)
                return
            end

            u3(table.freeze(equipOutfit(v1, a1, a2)))
        end,
        loadCurrentAvatar = loadCurrentAvatar,
        setRigType = function(a1) -- Line: 162; upvalues: u2 (val), u3 (val)
            local v1 = u2(false)

            if v1 ~= nil and v1.rigType ~= a1 then
                u3(
                    table.freeze({
                        humanoidDescription = v1.humanoidDescription,
                        rigType = a1,
                        gearId = v1.gearId,
                    })
                )
            end
        end,
        setGearId = setGearId,
        setBodyPartColors = function(a1, a2)
            -- Line: 195
            -- upvalues: editDescription (val), BodyPartColors (upval)
            -- types: a1: table, a2: userdata
            editDescription(function(a1_2) -- Line: 196; upvalues: a1 (val), BodyPartColors (upval), a2 (val)
                local v1 = false

                for i, j in a1 do
                    v1 = BodyPartColors.setColor(a1_2, j, a2) or v1
                end

                return v1
            end)
        end,
        toggleAsset = function(a1, a2, a3)
            -- Line: 224
            -- upvalues: u30 (val), setGearId (val), editDescription (val), HumanoidDescriptionAssets (upval)
            -- types: a1: number, a3: table?
            local v1 = u30(false)[a1] == true

            if a2 == Enum.AvatarAssetType.Gear then
                setGearId(if not v1 then a1 else nil)
                return
            end

            if v1 then
                editDescription(function(a1_2)
                    -- Line: 233
                    -- upvalues: HumanoidDescriptionAssets (upval), a1 (val), a2 (val)
                    return HumanoidDescriptionAssets.unequipAsset(a1_2, a1, a2)
                end)
                return
            end

            editDescription(function(a1_2)
                -- Line: 237
                -- upvalues: a3 (val), a2 (val), HumanoidDescriptionAssets (upval), a1 (val)
                if a3 and table.find(a3, a2) then
                    local v1 = {}

                    for i, j in a3 do
                        if j ~= a2 then
                            table.insert(v1, j)
                        end
                    end

                    if #v1 > 0 then
                        HumanoidDescriptionAssets.clearAssetTypes(a1_2, v1)
                    end
                end

                return HumanoidDescriptionAssets.equipAsset(a1_2, a1, a2)
            end)
        end,
        equipEmote = function(a1, a2)
            -- Line: 262
            -- upvalues: editDescription (val), HumanoidDescriptionAssets (upval)
            -- types: a1: number, a2: number
            editDescription(function(a1_2)
                -- Line: 263
                -- upvalues: HumanoidDescriptionAssets (upval), a2 (val), a1 (val)
                return HumanoidDescriptionAssets.setEmoteSlot(a1_2, a2, a1)
            end)
        end,
        unequipEmote = function(a1)
            -- Line: 268
            -- upvalues: editDescription (val), HumanoidDescriptionAssets (upval)
            -- types: a1: number
            editDescription(function(a1_2) -- Line: 269; upvalues: HumanoidDescriptionAssets (upval), a1 (val)
                return HumanoidDescriptionAssets.clearEmoteSlot(a1_2, a1)
            end)
        end,
        save = function()
            -- Line: 347
            -- upvalues: u2 (val), u10 (val), FFlagAvatarWorkshopTelemetry (upval), sendCounter (upval)
            -- upvalues: Telemetry (upval), saveAvatar (upval), sendStat (upval), getDroppedAssetIds (val)
            -- upvalues: HumanoidDescriptionAssets (upval), u3 (val), editDescription (val), u11 (val), u45 (val)
            local v1 = u2(false)

            if v1 == nil then
                return false
            end

            if v1 == u10(false) then
                if FFlagAvatarWorkshopTelemetry then
                    sendCounter(
                        Telemetry.Counters.SaveAvatar,
                        {status = Telemetry.Status.Unchanged}
                    )
                end

                return true
            end

            if FFlagAvatarWorkshopTelemetry then
                sendCounter(
                    Telemetry.Counters.SaveAvatar,
                    {status = Telemetry.Status.Request}
                )
            end

            local v2 = if not FFlagAvatarWorkshopTelemetry then nil else os.clock()
            local v3, v4, v5 = saveAvatar(v1)

            if FFlagAvatarWorkshopTelemetry and v2 then
                sendStat(Telemetry.Stats.SaveAvatarLatency, (os.clock() - v2) * 1000)
            end

            if not v3 then
                if FFlagAvatarWorkshopTelemetry then
                    sendCounter(
                        Telemetry.Counters.SaveAvatar,
                        {status = Telemetry.Status.Error, message = v5 or "Error"}
                    )
                end

                return false
            end

            local v6 = v1
            local u71 = if not v4 then nil else getDroppedAssetIds(v1.humanoidDescription, v4)

            if u71 then
                local v7 = v1.humanoidDescription:Clone()

                if HumanoidDescriptionAssets.unequipAssetIds(v7, u71) then
                    v6 = table.freeze({humanoidDescription = v7, rigType = v1.rigType, gearId = v1.gearId})
                end

                if u2(false) ~= v1 then
                    editDescription(function(a1) -- Line: 395; upvalues: HumanoidDescriptionAssets (upval), u71 (val)
                        return HumanoidDescriptionAssets.unequipAssetIds(a1, u71)
                    end)
                else
                    u3(v6)
                end
            end

            if FFlagAvatarWorkshopTelemetry then
                sendCounter(
                    Telemetry.Counters.SaveAvatar,
                    {
                        status = Telemetry.Status.Success,
                        droppedAssets = if not u71 then "false" else "true",
                    }
                )
            end

            u11(v6)
            u45(true)

            return true
        end,
    }
end