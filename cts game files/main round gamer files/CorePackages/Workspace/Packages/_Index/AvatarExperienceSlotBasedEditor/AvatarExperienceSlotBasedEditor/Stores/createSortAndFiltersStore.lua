-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Stores.createSortAndFiltersStore
-- Decompile time: 1.92 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local Signals = require(Parent.Signals)
local InventoryFilters = require(script.Parent.Parent.Enums.InventoryFilters)
local InventorySorts = require(script.Parent.Parent.Enums.InventorySorts)
local FFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local FFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local function getDefaultSortAndFilters()
    -- Line: 37
    -- upvalues: FFlagAXInventoryDurablesExpiredFilter (val), InventoryFilters (val), InventorySorts (val)
    if FFlagAXInventoryDurablesExpiredFilter then
        return {filter = InventoryFilters.Active, sort = InventorySorts.Newest}
    end

    return {sort = InventorySorts.Newest}
end

return function()
    -- Line: 44
    -- upvalues: Signals (val), getDefaultSortAndFilters (val), FFlagAXInventoryDurablesExpiredFilter (val)
    -- upvalues: InventorySorts (val), InventoryFilters (val), FFlagAXEnableInventorySearch (val)
    local u4, u5 = Signals.createSignal((getDefaultSortAndFilters()))
    return {
        getSortAndFilters = u4,
        getFiltersCount = Signals.createComputed(function(a1)
            -- Line: 46
            -- upvalues: FFlagAXInventoryDurablesExpiredFilter (upval), u4 (val), InventorySorts (upval)
            -- upvalues: InventoryFilters (upval)
            if not FFlagAXInventoryDurablesExpiredFilter then
                if u4(a1).sort == InventorySorts.Newest then
                    return 0
                end

                return 1
            end

            local v1 = u4(a1)
            local v2 = 0

            if v1.sort ~= InventorySorts.Newest then
                v2 = v2 + 1
            end

            if v1.filter ~= InventoryFilters.Active then
                v2 = v2 + 1
            end

            return v2
        end),
        applySortAndFilters = function(a1) -- Line: 62; upvalues: u5 (val); types: a1: table
            u5(a1)
        end,
        resetSortAndFilters = if not FFlagAXEnableInventorySearch then
            nil
        else
            function() -- Line: 66; upvalues: u5 (val), getDefaultSortAndFilters (upval)
                u5((getDefaultSortAndFilters()))
            end,
    }
end