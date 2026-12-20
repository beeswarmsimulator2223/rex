-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createWornOutfitStore
-- Decompile time: 6.21 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarInventory = require(Parent.DataHydration.AvatarInventory)
local Signals = require(Parent.Signals)
local createComputed = Signals.createComputed
local createEffect = Signals.createEffect
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local Screens = require(AvatarWorkshop.Navigation.Screens)

require(AvatarWorkshop.Stores.Creators.createAvatarStateStore)
require(AvatarWorkshop.Stores.Creators.createInventoryPageStore)

local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)

return function(a1)
    -- Line: 52
    -- upvalues: getAvatarStateStore (val), getInventoryPageStore (val), InventoryPagesData (val), Screens (val)
    -- upvalues: AvatarInventory (val), createComputed (val), isWearingOutfit (val), getOutfitAvatarState (val)
    -- upvalues: getOutfitKind (val), FFlagAXAvatarWorkshopPinning (val), createEffect (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local avatarStateStore = v1.avatarStateStore

    if not avatarStateStore then
        avatarStateStore = getAvatarStateStore(false)
    end

    local avatarsPageStore = v1.avatarsPageStore

    if not avatarsPageStore then
        avatarsPageStore = getInventoryPageStore(InventoryPagesData[Screens.Inventory.Avatars])
    end

    local inventoryStore = v1.inventoryStore

    if not inventoryStore then
        inventoryStore = AvatarInventory.getAvatarInventoryStore(false)
    end

    local u31 = createComputed(function(a1)
        -- Line: 59
        -- upvalues: avatarStateStore (val), avatarsPageStore (val), inventoryStore (val), isWearingOutfit (upval)
        -- upvalues: getOutfitAvatarState (upval), getOutfitKind (upval)
        local v1
        local v2 = avatarStateStore.getAvatarState(a1)

        if v2 == nil then
            return nil
        end

        for i, j in avatarsPageStore.getEntries(a1) do
            v1 = inventoryStore.getOutfit(j.itemId).data(a1)

            if v1
                and v1.outfitDetail
                and isWearingOutfit(getOutfitAvatarState(j.itemId, v1.outfitDetail), getOutfitKind(v1.itemCategory.itemSubType, v1.outfitDetail), v2) then
                return v1
            end
        end

        return nil
    end)
    local v2 = createComputed(function(a1)
        -- Line: 83
        -- upvalues: avatarStateStore (val), avatarsPageStore (val), inventoryStore (val), isWearingOutfit (upval)
        -- upvalues: getOutfitAvatarState (upval), getOutfitKind (upval)
        local v1
        local v2 = {}
        local v3 = avatarStateStore.getAvatarState(a1)

        if v3 == nil then
            return v2
        end

        for i, j in avatarsPageStore.getEntries(a1) do
            v1 = inventoryStore.getOutfit(j.itemId).data(a1)

            if v1
                and v1.outfitDetail
                and isWearingOutfit(getOutfitAvatarState(j.itemId, v1.outfitDetail), getOutfitKind(v1.itemCategory.itemSubType, v1.outfitDetail), v3) then
                table.insert(v2, v1)
            end
        end

        return v2
    end)
    local v3 = createComputed(function(a1)
        -- Line: 109
        -- upvalues: FFlagAXAvatarWorkshopPinning (upval), avatarStateStore (val), avatarsPageStore (val)
        if not FFlagAXAvatarWorkshopPinning then
            return avatarsPageStore.getLastPageReached(a1)
        end

        if avatarStateStore.getAvatarState(a1) == nil then
            return false
        end

        return avatarsPageStore.getLastPageReached(a1) or avatarsPageStore.getHasFetchError(a1)
    end)
    local u38 = nil

    local function stopFetchingRemainingPages() -- Line: 120; upvalues: u38 (ref)
        if u38 then
            u38.isFinished = true

            if u38.dispose then
                u38.dispose()
            end

            u38 = nil
        end
    end

    return {
        getWornOutfits = v2,
        getWornOutfit = u31,
        getIsSearchComplete = v3,
        fetchRemainingPages = function()
            -- Line: 130
            -- upvalues: u38 (ref), stopFetchingRemainingPages (val), createEffect (upval), avatarStateStore (val)
            -- upvalues: u31 (val), avatarsPageStore (val)
            if u38 and not u38.isFinished then
                return stopFetchingRemainingPages
            end

            if u38 then
                u38.isFinished = true

                if u38.dispose then
                    u38.dispose()
                end

                u38 = nil
            end

            local u13 = {isFinished = false}
            u38 = u13
            u13.dispose = createEffect(function(a1)
                -- Line: 140
                -- upvalues: u13 (val), avatarStateStore (upval), u31 (upval), avatarsPageStore (upval)
                if u13.isFinished or avatarStateStore.getAvatarState(a1) == nil then
                    return
                end

                if u31(a1) == nil and not avatarsPageStore.getLastPageReached(a1) then
                    if not avatarsPageStore.getHasFetchError(a1)
                        and not avatarsPageStore.getIsFetching(a1) then
                        avatarsPageStore.fetchNextPage()
                    end

                    return
                end

                u13.isFinished = true
            end)

            return stopFetchingRemainingPages
        end,
    }
end