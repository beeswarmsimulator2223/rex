-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Group.createGroupInfoStore
-- Decompile time: 1.93 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local FFlagEnableGroupSidebarSdui = require(Parent.SharedFlags).FFlagEnableGroupSidebarSdui
local createDataCache = require(DataHydration.createDataCache)

require(DataHydration.DataHydrationTypes)
require(script.Parent.GroupInfoStoreTypes)

local createDataResolver = require(DataHydration.createDataResolver)

return function()
    -- Line: 12
    -- upvalues: createDataCache (val), createDataResolver (val), Promise (val), FFlagEnableGroupSidebarSdui (val)
    -- upvalues: Signals (val)
    local v1 = createDataCache()
    local v2 = createDataResolver({
        cache = v1,
        fetchFn = function(a1) -- Line: 16; upvalues: Promise (upval); types: a1: table
            return Promise.resolve({})
        end,
    })
    local u14 = nil
    local u15 = nil

    if FFlagEnableGroupSidebarSdui then
        local v3, v4 = Signals.createSignal(0)
        u14 = v3
        u15 = v4
    end

    return {
        getGroupInfo = v2.getCachedItem,
        getGroupInfos = v2.getCachedItems,
        updateGroupInfo = v1.updateItem,
        updateGroupInfos = v1.updateItems,
        membershipChangeCount = if not FFlagEnableGroupSidebarSdui then nil else u14,
        notifyMembershipChanged = if not FFlagEnableGroupSidebarSdui then
            nil
        else
            function() -- Line: 29; upvalues: u15 (ref), u14 (ref)
                u15(u14(false) + 1)
            end,
        clear = v2.clear,
        dispose = v2.dispose,
    }
end