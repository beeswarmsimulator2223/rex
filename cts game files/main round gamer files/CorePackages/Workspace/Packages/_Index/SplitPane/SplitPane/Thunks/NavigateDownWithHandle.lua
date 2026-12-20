-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Thunks.NavigateDownWithHandle
-- Decompile time: 2.53 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local FFlagSignalsNavP3Dispatch = (require(Parent.SharedFlags)).FFlagSignalsNavP3Dispatch
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local NavigationCommands = RobloxAppNavigation.NavigationCommands
local AppNavigationRegistry = RobloxAppNavigation.AppNavigationRegistry
local createNavigationHandle = require(script.Parent.Parent.Utils.createNavigationHandle)
local routeIdentity = require(script.Parent.Parent.Utils.routeIdentity)

return function(a1, a2)
    -- Line: 27
    -- upvalues: routeIdentity (val), FFlagSignalsNavP3Dispatch (val), createNavigationHandle (val)
    -- upvalues: AppNavigationRegistry (val), NavigationCommands (val), NavigateDown (val)
    -- types: a1: table, a2: table?
    return function(a1_2)
        -- Line: 28
        -- upvalues: a2 (val), a1 (val), routeIdentity (upval), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: createNavigationHandle (upval), AppNavigationRegistry (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval)
        local v1 = false

        if a2 ~= nil then
            v1 = a2.deduplicate == true
        end

        local bypassNavigationLock = if a2 == nil then nil else a2.bypassNavigationLock

        local function matchesIdentity(a1_2) -- Line: 32; upvalues: a1 (upval)
            if a1_2.routeName ~= a1.name then
                return false
            end

            local params = a1_2.params

            return (tostring(if params == nil then nil else params.detail))
                == tostring(a1.detail)
        end

        if v1 then
            local v2 = routeIdentity.findOpenRouteIdentity(a1_2, a1)

            if v2 ~= nil then
                local v3 = if not FFlagSignalsNavP3Dispatch then
                    createNavigationHandle.fromRoduxStore(a1_2, v2.key)
                else
                    createNavigationHandle.new(AppNavigationRegistry.get().getState, v2.key)
                v3.deduplicated = true

                return v3
            end
        end

        local u44 = routeIdentity.snapshotRouteKeys(a1_2)

        local function matchesNewPush(a1_2) -- Line: 58; upvalues: a1 (upval), u44 (val)
            local v1

            if a1_2.routeName == a1.name then
                local params = a1_2.params
                v1 = (tostring(if params == nil then nil else params.detail))
                    == tostring(a1.detail)
            else
                v1 = false
            end

            if v1 then
                v1 = u44[a1_2.key] == nil
            end

            return v1
        end

        if not FFlagSignalsNavP3Dispatch then
            a1_2:dispatch((NavigateDown(a1, bypassNavigationLock)))
            return createNavigationHandle.fromRoduxStore(a1_2, matchesNewPush)
        end

        NavigationCommands.down(NavigationCommands.fromLegacyPage(a1), bypassNavigationLock)

        if not AppNavigationRegistry.isRegistered() then
            return nil
        end

        return createNavigationHandle.new(AppNavigationRegistry.get().getState, matchesNewPush)
    end
end