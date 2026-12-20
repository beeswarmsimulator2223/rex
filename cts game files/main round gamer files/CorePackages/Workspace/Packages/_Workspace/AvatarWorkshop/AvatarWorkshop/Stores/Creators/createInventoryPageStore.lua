-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createInventoryPageStore
-- Decompile time: 7.32 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local createSignal = (require(Parent.Signals)).createSignal
local AvatarInventory = require(Parent.DataHydration.AvatarInventory)
local FFlagAXAvatarWorkshopPinning = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopPinning)

require(AvatarWorkshop.Constants.InventoryPagesData)

local function getQuery(a1) -- Line: 37
    if not a1.assetTypes then
        if a1.outfitInventoryTypes then
            return {outfitInventoryTypes = table.clone(a1.outfitInventoryTypes)}
        end

        return nil
    end

    local v1 = table.create(#a1.assetTypes)

    for i, j in a1.assetTypes do
        table.insert(v1, j.Value)
    end

    return {assetTypeIds = v1}
end

return function(a1, a2)
    -- Line: 50
    -- upvalues: AvatarInventory (val), getQuery (val), createSignal (val), FFlagAXAvatarWorkshopPinning (val)
    local u6 = a2

    if not u6 then
        u6 = AvatarInventory.getAvatarInventoryStore(false)
    end

    local u10 = getQuery(a1)
    local u13, u14 = createSignal({})
    local v1, u18 = createSignal(false)
    local v2, u22 = createSignal(false)
    local u25, u26 = createSignal(false)
    local u29, u30 = createSignal(false)
    local v3, u34 = createSignal(false)
    local u35 = nil
    local u36 = 0
    local u37 = false
    local u38 = {}

    local function applyPage(a1)
        -- Line: 73
        -- upvalues: u35 (ref), u22 (val), u26 (val), u37 (ref), u38 (ref), u13 (val), u14 (val)
        local v1
        u35 = a1.nextPageToken

        u22(true)
        u26(a1.nextPageToken == nil)

        local v2 = u37
        u37 = false

        if v2 then
            u38 = {}
        end

        local v3 = if not v2 then table.clone(u13(false)) else {}

        for i, j in a1.items do
            v1 = ("%*:%*"):format(j.itemType, j.itemId)

            if not u38[v1] then
                u38[v1] = true
                table.insert(v3, j)
            end
        end

        if v2 or #a1.items > 0 then
            u14(v3)
        end
    end

    local function fetchNextPage()
        -- Line: 100
        -- upvalues: u29 (val), u25 (val), u10 (val), u30 (val), u34 (val), u36 (ref), u6 (val), u35 (ref)
        -- upvalues: applyPage (val), u18 (val)
        if not u29(false) and not u25(false) then
            if not u10 then
                warn("createInventoryPageStore: pageData must specify assetTypes or outfitInventoryTypes")
                return
            end

            u30(true)
            u34(false)

            local u16 = u36
            ;(((u6.fetchPage(u10, u35)):andThen(function(a1)
                -- Line: 116
                -- upvalues: u16 (val), u36 (upval), applyPage (upval)
                if u16 == u36 then
                    applyPage(a1)
                end
            end)):catch(function(a1) -- Line: 121; upvalues: u16 (val), u36 (upval), u34 (upval)
                if u16 ~= u36 then
                    return
                end

                local errorMessage = if typeof(a1) ~= "table" then a1 else a1.errorMessage
                warn("createInventoryPageStore: avatar-inventory fetch failed:", errorMessage)
                u34(true)
            end)):finally(function() -- Line: 130; upvalues: u16 (val), u36 (upval), u18 (upval), u30 (upval)
                if u16 ~= u36 then
                    return
                end

                u18(true)
                u30(false)
            end)
        end
    end

    return {
        getEntries = u13,
        getDidInitialFetch = v1,
        getHasLoadedPage = v2,
        getLastPageReached = u25,
        getIsFetching = u29,
        getHasFetchError = v3,
        fetchNextPage = fetchNextPage,
        refresh = function()
            -- Line: 139
            -- upvalues: u36 (ref), u35 (ref), u37 (ref), u26 (val), FFlagAXAvatarWorkshopPinning (upval), u30 (val)
            -- upvalues: u34 (val), fetchNextPage (val)
            u36 = u36 + 1
            u35 = nil
            u37 = true

            u26(false)

            if not FFlagAXAvatarWorkshopPinning then
                u34(false)
                u30(false)
            else
                u30(false)
                u34(false)
            end

            fetchNextPage()
        end,
        getItem = function(a1) -- Line: 155; upvalues: u6 (val)
            if a1.itemType == "Outfit" then
                return u6.getOutfit(a1.itemId).data(false)
            end

            return u6.getAsset(a1.itemId).data(false)
        end,
    }
end