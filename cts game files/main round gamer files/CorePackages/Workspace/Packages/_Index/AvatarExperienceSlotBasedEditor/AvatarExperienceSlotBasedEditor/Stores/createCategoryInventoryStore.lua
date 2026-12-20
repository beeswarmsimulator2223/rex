-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createCategoryInventoryStore
-- Decompile time: 3.88 ms

local HttpService = game:GetService("HttpService")
local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local Signals = require(Parent.Signals)
local mutedError = require(Parent.Loggers).mutedError
local InventoryItemType = require(AvatarExperienceSlotBasedEditor.Enums.InventoryItemType)

require(AvatarExperienceSlotBasedEditor.Enums.InventoryItemAvailability)
require(script.Parent.Parent.Types)

local FFlagAXInventoryDurablesSupport = require(Parent.AvatarExperienceFlags).FFlagAXInventoryDurablesSupport
local FFlagAXBackgroundGeneration = require(Parent.AvatarExperienceFlags).FFlagAXBackgroundGeneration
local FFlagAXRefetchInventoryOnUpdate = require(Parent.AvatarExperienceFlags).FFlagAXRefetchInventoryOnUpdate
local FFlagAXEnableInventorySearch = (require(Parent.AvatarExperienceFlags)).FFlagAXEnableInventorySearch

return function()
    -- Line: 46
    -- upvalues: Signals (val), HttpService (val), FFlagAXRefetchInventoryOnUpdate (val)
    -- upvalues: FFlagAXEnableInventorySearch (val), InventoryItemType (val), mutedError (val)
    -- upvalues: FFlagAXInventoryDurablesSupport (val), FFlagAXBackgroundGeneration (val)
    local u0 = nil
    local u4, u5 = Signals.createSignal(nil)
    local v1, u10 = Signals.createSignal(false)
    local u18, u19 = Signals.createSignal(HttpService:GenerateGUID(true))
    local u22 = if not FFlagAXRefetchInventoryOnUpdate then nil else false
    u0 = {
        getItems = u4,
        getHasReachedLastPage = v1,
        getSearchUuid = u18,
        isRefreshPending = function() -- Line: 109; upvalues: u22 (ref)
            return u22 == true
        end,
        startNewSearch = function()
            -- Line: 58
            -- upvalues: u0 (ref), FFlagAXRefetchInventoryOnUpdate (upval), u22 (ref), u5 (val), u10 (val), u19 (val)
            -- upvalues: HttpService (upval)
            u0.nextPageCursor = nil

            if FFlagAXRefetchInventoryOnUpdate then
                u22 = false
            end

            u5(nil)
            u10(false)
            u19(HttpService:GenerateGUID(true))
        end,
        startRefresh = function() -- Line: 72; upvalues: u0 (ref), u22 (ref), u10 (val), u19 (val), HttpService (upval)
            u0.nextPageCursor = nil
            u22 = true

            u10(false)
            u19(HttpService:GenerateGUID(true))
        end,
        removeItems = function(a1) -- Line: 81; upvalues: u4 (val), u5 (val); types: a1: table
            local v1 = u4(false)

            if not v1 then
                return
            end

            local v2 = {}

            for i, j in a1 do
                v2[j] = true
            end

            local v3 = {}

            for k, n in v1 do
                if not v2[n.itemId] then
                    v3[#v3 + 1] = n
                end
            end

            if #v3 == #v1 then
                return
            end

            u5(if not (#v3 > 0) then nil else v3)
        end,
        addResultsPage = function(a1, a2)
            -- Line: 116
            -- upvalues: FFlagAXRefetchInventoryOnUpdate (upval), u18 (val), FFlagAXEnableInventorySearch (upval)
            -- upvalues: u22 (ref), u4 (val), InventoryItemType (upval), mutedError (upval)
            -- upvalues: FFlagAXInventoryDurablesSupport (upval), FFlagAXBackgroundGeneration (upval), u5 (val)
            -- upvalues: u0 (ref), u10 (val)
            -- types: a2: string?
            local Asset

            if FFlagAXRefetchInventoryOnUpdate and a2 ~= nil and a2 ~= u18(false) then
                return
            end

            if FFlagAXEnableInventorySearch and a2 ~= nil and a2 ~= u18(false) then
                return
            end

            local v1 = FFlagAXRefetchInventoryOnUpdate and u22 == true

            if FFlagAXRefetchInventoryOnUpdate then
                u22 = false
            end

            local v2 = if not v1 then u4(false) else nil
            local v3 = if not v2 then {} else table.clone(v2)
            local v4 = nil
            local v5 = nil

            for i, j in a1.avatarInventoryItems, v4, v5 do
                Asset = if j.itemCategory.itemType
                    ~= Enum.AvatarItemType.Asset.Value then
                    if j.itemCategory.itemType ~= Enum.AvatarItemType.Bundle.Value then
                        InventoryItemType.Unknown
                    else
                        InventoryItemType.Outfit
                else
                    InventoryItemType.Asset

                if Asset ~= InventoryItemType.Unknown then
                    table.insert(
                        v3,
                        {
                            itemId = tostring(j.itemId),
                            inventoryItemType = Asset,
                            availabilityStatus = j.availabilityStatus,
                            expirationTime = if not FFlagAXInventoryDurablesSupport then nil else j.expirationTime,
                            isPlusExclusive = if not FFlagAXBackgroundGeneration then nil else j.isPlusExclusive,
                        }
                    )
                else
                    mutedError((("Unknown item type received from user inventory endpoint: %*"):format(j.itemCategory.itemType)))
                end
            end

            u5(v3)

            local nextPageToken = a1.nextPageToken
            u0.nextPageCursor = nextPageToken

            if nextPageToken == nil or nextPageToken == "" then
                u10(true)
            end
        end,
    }

    return u0
end