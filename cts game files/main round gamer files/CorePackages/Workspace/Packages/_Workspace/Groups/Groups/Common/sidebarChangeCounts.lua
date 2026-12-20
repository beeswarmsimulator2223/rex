-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.sidebarChangeCounts
-- Decompile time: 9.81 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local DataHydration = require(Parent.DataHydration)
local Promise = require(Parent.Promise)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local Signals = require(Parent.Signals)
local fetchGroupSduiPage = require(script.Parent.fetchGroupSduiPage)

require(script.Parent.getGroupSduiPageConfig)
require(script.Parent.Types)

local u33 = {}
local u34 = {}
local u37, u38 = Signals.createSignal(0)
local u39 = {}
local u42 = Signals.createComputed(function(a1) -- Line: 51; upvalues: DataHydration (val)
    return DataHydration.Group.getGroupInfoStore(a1).membershipChangeCount(a1)
end)
local u43 = {}

local function readCount() -- Line: 56; upvalues: DataHydration (val)
    return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local function fetchCounted(a1, a2, a3, a4, a5)
    -- Line: 64
    -- upvalues: SduiSharedUtilities (val), DataHydration (val), fetchGroupSduiPage (val), u33 (val), u34 (val)
    -- types: a3: boolean?, a4: number?
    local configKey = a1.configKey
    local u20 = if not SduiSharedUtilities.getSduiApiStore().isInFlight(configKey) then
        DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
    else
        nil
    local u26 = if u20 == nil then nil else if not a5 then nil else a5(false)

    return ((fetchGroupSduiPage(a1, a2, a3, a4)):andThen(
        function() -- Line: 74; upvalues: u20 (val), u33 (upval), configKey (val), u26 (val), u34 (upval)
            if u20 ~= nil then
                u33[configKey] = u20
            end

            if u26 ~= nil then
                u34[configKey] = u26
            end
        end,
        function() -- Line: 81
        end
    )), u20 == nil
end

local function settleWaiters(a1, a2) -- Line: 85; types: a1: table
    local waiters = a1.waiters
    a1.waiters = {}

    for i, j in waiters do
        a2:finally(j)
    end
end

return {
    isOutdated = function(a1) -- Line: 95; upvalues: u33 (val), DataHydration (val); types: a1: string
        local v1 = u33[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1
                ~= DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
        end

        return v2
    end,
    readMembershipChangeCount = u42,
    fetchCounted = fetchCounted,
    fetchRefresh = function(a1, a2) -- Line: 104; upvalues: SduiSharedUtilities (val), fetchCounted (val)
        local v1 = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(a1.surfaceKey)
        v1.start("refresh")

        local v2, v3 = fetchCounted(a1, v1, true, nil, a2)

        return (v2:finally(v1.logRefreshComplete)), v3
    end,
    missedWebViewReturn = function(a1, a2) -- Line: 114; upvalues: u34 (val); types: a1: string, a2: number
        local v1 = u34[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1 ~= a2
        end

        return v2
    end,
    answerMembershipChanges = function(a1, a2)
        -- Line: 121
        -- upvalues: u43 (val), DataHydration (val), Promise (val), Signals (val), u42 (val), settleWaiters (val)
        -- types: a1: string, a2: function
        local v1 = u43[a1]

        if not v1 then
            local u4 = {}
            u4.changeCount = DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
            u4.promise = Promise.resolve()
            u4.refreshes = {}
            u4.waiters = {}

            function u4.dispose() -- Line: 129
            end

            u4.dispose = Signals.createEffect(function(a1)
                -- Line: 131
                -- upvalues: u42 (upval), u4 (val), settleWaiters (upval)
                local v1 = u42(a1)

                if v1 == u4.changeCount then
                    return
                end

                u4.changeCount = v1
                u4.promise = u4.refreshes[#u4.refreshes]()

                settleWaiters(u4, u4.promise)
            end)
            u43[a1] = u4
            v1 = u4
        end

        local u26 = v1
        table.insert(u26.refreshes, a2)

        return function() -- Line: 145; upvalues: u26 (val), a2 (val), u43 (upval), a1 (val), settleWaiters (upval)
            local v1 = table.find(u26.refreshes, a2)

            if v1 then
                table.remove(u26.refreshes, v1)
            end

            if #u26.refreshes > 0 then
                return
            end

            u26.dispose()

            if u43[a1] == u26 then
                u43[a1] = nil
            end

            if #u26.waiters > 0 then
                settleWaiters(u26, a2())
            end
        end
    end,
    waitForMembershipRefresh = function(a1, a2, a3)
        -- Line: 164
        -- upvalues: u43 (val), Promise (val)
        -- types: a1: string, a2: number, a3: function
        local u4 = u43[a1]

        if not u4 then
            return a3()
        end

        if a2 < u4.changeCount then
            return u4.promise
        end

        return Promise.new(function(a1) -- Line: 176; upvalues: u4 (val)
            table.insert(u4.waiters, a1)
        end)
    end,
    getRefreshCount = u37,
    markRefreshed = function() -- Line: 183; upvalues: u38 (val), u37 (val)
        u38(u37(false) + 1)
    end,
    missedRefresh = function(a1) -- Line: 189; upvalues: u39 (val), u37 (val); types: a1: string
        local v1 = u39[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1 ~= u37(false)
        end

        return v2
    end,
    countForLoad = function(a1) -- Line: 196; upvalues: u39 (val), SduiSharedUtilities (val), u37 (val); types: a1: string
        if u39[a1] == nil then
            u39[a1] = -1
        end

        if SduiSharedUtilities.getSduiApiStore().isInFlight(a1) then
            return nil
        end

        return (u37(false))
    end,
    markLoaded = function(a1, a2) -- Line: 204; upvalues: u39 (val); types: a1: string, a2: number?
        if a2 ~= nil then
            u39[a1] = a2
        end
    end,
    resetForTests = function() -- Line: 209; upvalues: u43 (val), u33 (val), u34 (val), u39 (val), u38 (val)
        for i, j in u43 do
            j.dispose()
        end

        table.clear(u43)
        table.clear(u33)
        table.clear(u34)
        table.clear(u39)
        u38(0)
    end,
}