-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createOutfitSaverStore
-- Decompile time: 10.74 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.HttpClient)

local Promise = require(Parent.Promise)
local createSignal = (require(Parent.Signals)).createSignal
local SaveOutfitFailureEnum = require(AvatarWorkshop.Enums.SaveOutfitFailureEnum)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local createOutfitRequestFromAvatarState = require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)
local postCreateOutfit = require(AvatarWorkshop.WebApi.postCreateOutfit)

local function failed(a1) -- Line: 59
    return table.freeze({success = false, failure = a1})
end

local function toFailure(a1) -- Line: 63; upvalues: SaveOutfitFailureEnum (val); types: a1: table
    local statusCode

    if (if not a1.response then nil else a1.response.statusCode) == 403
        and a1.responseCode == 1 then
        return SaveOutfitFailureEnum.OutfitLimitReached
    end

    if statusCode == 400 and a1.responseCode == 4 then
        return SaveOutfitFailureEnum.InvalidName
    end

    if statusCode == 401 then
        return SaveOutfitFailureEnum.PermissionDenied
    end

    return SaveOutfitFailureEnum.Other
end

return function(a1)
    -- Line: 75
    -- upvalues: createSignal (val), Promise (val), createOutfitRequestFromAvatarState (val), postCreateOutfit (val)
    -- upvalues: failed (val), SaveOutfitFailureEnum (val)
    -- types: a1: table?
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local v1, u6 = createSignal(false)
    local u7 = nil
    local u8 = nil
    local u9 = nil

    local function isInFlightRequest(a1, a2) -- Line: 83; upvalues: u8 (ref), u9 (ref); types: a2: string
        local v1 = u8
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if a2 == u9 then
                v2 = false

                if a1.humanoidDescription == v1.humanoidDescription then
                    v2 = false

                    if a1.rigType == v1.rigType then
                        v2 = a1.gearId == v1.gearId
                    end
                end
            end
        end

        return v2
    end

    local function createOutfit(a1, a2)
        -- Line: 92
        -- upvalues: Promise (upval), createOutfitRequestFromAvatarState (upval), postCreateOutfit (upval), u2 (val)
        -- upvalues: failed (upval), SaveOutfitFailureEnum (upval)
        -- types: a2: string
        local u2_2 = nil
        return ((Promise.try(function()
            -- Line: 95
            -- upvalues: createOutfitRequestFromAvatarState (upval), a1 (val), a2 (val), u2_2 (ref)
            -- upvalues: postCreateOutfit (upval), u2 (upval)
            local v1 = createOutfitRequestFromAvatarState(a1, a2)
            u2_2 = v1.outfitDefinition.updateOutfitModel.scale

            return postCreateOutfit(v1, u2.network)
        end):andThen(function(a1) -- Line: 100; types: a1: number?
            return table.freeze({success = true, outfitId = a1})
        end)):catch(function(a1) -- Line: 103; upvalues: failed (upval), SaveOutfitFailureEnum (upval), u2_2 (ref)
            if typeof(a1) ~= "table" then
                warn("AvatarWorkshop: couldn't save the avatar as an outfit:", a1)
                return failed(SaveOutfitFailureEnum.Other)
            end

            local statusCode = if not a1.response then nil else a1.response.statusCode
            local OutfitLimitReached = if statusCode ~= 403 then
                if statusCode ~= 400 then
                    if statusCode ~= 401 then
                        SaveOutfitFailureEnum.Other
                    else
                        SaveOutfitFailureEnum.PermissionDenied
                else
                    if a1.responseCode ~= 4 then
                        if statusCode ~= 401 then
                            SaveOutfitFailureEnum.Other
                        else
                            SaveOutfitFailureEnum.PermissionDenied
                    else
                        SaveOutfitFailureEnum.InvalidName
            else
                if a1.responseCode ~= 1 then
                    if statusCode ~= 400 then
                        if statusCode ~= 401 then
                            SaveOutfitFailureEnum.Other
                        else
                            SaveOutfitFailureEnum.PermissionDenied
                    else
                        if a1.responseCode ~= 4 then
                            if statusCode ~= 401 then
                                SaveOutfitFailureEnum.Other
                            else
                                SaveOutfitFailureEnum.PermissionDenied
                        else
                            SaveOutfitFailureEnum.InvalidName
                else
                    SaveOutfitFailureEnum.OutfitLimitReached

            if OutfitLimitReached == SaveOutfitFailureEnum.Other then
                if (if not a1.response then nil else a1.response.statusCode) ~= 400
                    or a1.responseCode ~= 13
                    or not u2_2 then
                    warn("AvatarWorkshop: couldn't save the avatar as an outfit:", a1.errorMessage or tostring(a1))
                else
                    warn("AvatarWorkshop: couldn't save the avatar as an outfit:", a1.errorMessage or tostring(a1), "scale sent:", (game:GetService("HttpService")):JSONEncode(u2_2))
                end
            end

            return failed(OutfitLimitReached)
        end))
    end

    local function handleFor(a1) -- Line: 132
        return a1:andThen(function(a1) -- Line: 133; types: a1: table
            return a1
        end)
    end

    return {
        getIsSaving = v1,
        saveAvatarAsOutfit = function(a1, a2)
            -- Line: 138
            -- upvalues: u7 (ref), u8 (ref), u9 (ref), handleFor (val), Promise (upval), failed (upval)
            -- upvalues: SaveOutfitFailureEnum (upval), u6 (val), createOutfit (val), u2 (val)
            -- types: a2: string
            if not u7 then
                u6(true)

                local u31 = false
                local v1 = (createOutfit(a1, a2)):andThen(function(a1)
                    -- Line: 160
                    -- upvalues: u31 (ref), u7 (upval), u8 (upval), u9 (upval), u6 (upval), u2 (upval)
                    -- types: a1: table
                    if not u31 then
                        u31 = true
                        u7 = nil
                        u8 = nil
                        u9 = nil

                        u6(false)
                    end

                    if a1.success and u2.onOutfitCreated then
                        local onOutfitCreated = u2.onOutfitCreated
                        local outfitId = a1.outfitId

                        xpcall(
                            onOutfitCreated,
                            function(a1) -- Line: 164
                                warn("AvatarWorkshop: saved the avatar as an outfit, but onOutfitCreated failed:", a1)
                            end,
                            outfitId
                        )
                    end

                    return a1
                end)

                if not u31 then
                    u7 = v1
                    u8 = {
                        humanoidDescription = a1.humanoidDescription,
                        rigType = a1.rigType,
                        gearId = a1.gearId,
                    }
                    u9 = a2
                end

                v1:finally(function()
                    -- Line: 149
                    -- upvalues: u31 (ref), u7 (upval), u8 (upval), u9 (upval), u6 (upval)
                    if u31 then
                        return
                    end

                    u31 = true
                    u7 = nil
                    u8 = nil
                    u9 = nil

                    u6(false)
                end)

                return (handleFor(v1))
            end

            local v2 = u8
            local v3 = false

            if v2 ~= nil then
                v3 = false

                if a2 == u9 then
                    v3 = false

                    if a1.humanoidDescription == v2.humanoidDescription then
                        v3 = false

                        if a1.rigType == v2.rigType then
                            v3 = a1.gearId == v2.gearId
                        end
                    end
                end
            end

            if v3 then
                return handleFor(u7)
            end

            return Promise.resolve(failed(SaveOutfitFailureEnum.SaveInProgress))
        end,
    }
end