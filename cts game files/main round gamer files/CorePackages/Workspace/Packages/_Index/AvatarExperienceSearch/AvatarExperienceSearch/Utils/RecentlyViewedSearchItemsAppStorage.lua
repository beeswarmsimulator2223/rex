-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.RecentlyViewedSearchItemsAppStorage
-- Decompile time: 5.97 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local AXCommon = require(Parent.AXCommon)
local Dash = require(Parent.Dash)
local mutedError = require(Parent.Loggers).mutedError
local SafeAppStorageService = AXCommon.Lib.SafeAppStorageService
local getLocalUserId = require(script.Parent.getLocalUserId)
local GetFIntAXMaxRecentlyViewedSearchItems = require(AvatarExperienceSearch.Flags.GetFIntAXMaxRecentlyViewedSearchItems)

local function getUserId() -- Line: 29; upvalues: getLocalUserId (val), Players (val)
    return getLocalUserId(Players) or "defaultUserId"
end

local function getItems()
    -- Line: 36
    -- upvalues: getLocalUserId (val), Players (val), SafeAppStorageService (val), HttpService (val), mutedError (val)
    local u3 = getLocalUserId(Players) or "defaultUserId"
    local AXMarketplaceRecentlyViewedItems = SafeAppStorageService.getItem("AXMarketplaceRecentlyViewedItems")

    if not AXMarketplaceRecentlyViewedItems or AXMarketplaceRecentlyViewedItems == "" then
        AXMarketplaceRecentlyViewedItems = "{}"
    end

    local u9 = {}
    local success, err = pcall(function()
        -- Line: 51
        -- upvalues: HttpService (upval), AXMarketplaceRecentlyViewedItems (ref), u3 (val), u9 (ref)
        local v1 = HttpService:JSONDecode(AXMarketplaceRecentlyViewedItems)

        if v1.userId == u3 then
            u9 = v1.items
        end
    end)

    if success == false then
        mutedError((("RecentlyViewedSearchItemsAppStorage getItems JSONDecode error: %*"):format(err)))
    end

    return u9
end

local function removeItem(a1, a2) -- Line: 65; upvalues: getItems (val), Dash (val); types: a1: string, a2: string
    return Dash.filter(
        getItems(),
        function(a1_2) -- Line: 67; upvalues: a1 (val), a2 (val)
            local v1 = true

            if a1_2.id == a1 then
                v1 = a1_2.itemType ~= a2
            end

            return v1
        end
    )
end

local function saveItems(a1)
    -- Line: 72
    -- upvalues: getLocalUserId (val), Players (val), HttpService (val), SafeAppStorageService (val), mutedError (val)
    -- types: a1: table
    local u4 = (getLocalUserId(Players)) or "defaultUserId"
    local success, err = pcall(function()
        -- Line: 75
        -- upvalues: HttpService (upval), u4 (val), a1 (val), SafeAppStorageService (upval)
        local v1 = HttpService:JSONEncode({userId = u4, items = a1})
        SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", v1)
        SafeAppStorageService.flush()
    end)

    if success == false then
        mutedError((("RecentlyViewedSearchItemsAppStorage saveItems JSONEncode error: %*"):format(err)))
    end
end

return {
    clearItems = function() -- Line: 91; upvalues: SafeAppStorageService (val)
        SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", "{}")
        SafeAppStorageService.flush()
    end,
    getItems = function() -- Line: 96; upvalues: getItems (val)
        return (getItems())
    end,
    removeItem = function(a1, a2)
        -- Line: 100
        -- upvalues: getItems (val), Dash (val), getLocalUserId (val), Players (val), HttpService (val)
        -- upvalues: SafeAppStorageService (val), mutedError (val)
        -- types: a1: string, a2: string
        local u9 = Dash.filter(
            getItems(),
            function(a1_2) -- Line: 67; upvalues: a1 (val), a2 (val)
                local v1 = true

                if a1_2.id == a1 then
                    v1 = a1_2.itemType ~= a2
                end

                return v1
            end
        )
        local u13 = (getLocalUserId(Players)) or "defaultUserId"
        local success, err = pcall(function()
            -- Line: 75
            -- upvalues: HttpService (upval), u13 (val), u9 (val), SafeAppStorageService (upval)
            local v1 = HttpService:JSONEncode({userId = u13, items = u9})
            SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", v1)
            SafeAppStorageService.flush()
        end)

        if success == false then
            mutedError((("RecentlyViewedSearchItemsAppStorage saveItems JSONEncode error: %*"):format(err)))
        end

        return u9
    end,
    addItem = function(a1, a2)
        -- Line: 106
        -- upvalues: getItems (val), Dash (val), GetFIntAXMaxRecentlyViewedSearchItems (val), getLocalUserId (val)
        -- upvalues: Players (val), HttpService (val), SafeAppStorageService (val), mutedError (val)
        -- types: a1: string, a2: string
        local u9 = Dash.filter(
            getItems(),
            function(a1_2) -- Line: 67; upvalues: a1 (val), a2 (val)
                local v1 = true

                if a1_2.id == a1 then
                    v1 = a1_2.itemType ~= a2
                end

                return v1
            end
        )
        table.insert(
            u9,
            1,
            {id = a1, itemType = a2}
        )

        local v1 = #u9

        if GetFIntAXMaxRecentlyViewedSearchItems() < v1 then
            table.remove(u9)
        end

        local u24 = (getLocalUserId(Players)) or "defaultUserId"
        local success, err = pcall(function()
            -- Line: 75
            -- upvalues: HttpService (upval), u24 (val), u9 (val), SafeAppStorageService (upval)
            local v1 = HttpService:JSONEncode({userId = u24, items = u9})
            SafeAppStorageService.setItem("AXMarketplaceRecentlyViewedItems", v1)
            SafeAppStorageService.flush()
        end)

        if success == false then
            mutedError((("RecentlyViewedSearchItemsAppStorage saveItems JSONEncode error: %*"):format(err)))
        end

        return u9
    end,
}