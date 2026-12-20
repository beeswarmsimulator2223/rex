-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.routeIdentity
-- Decompile time: 3.43 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch

require(Parent.Navigation)

local AppNavigationRegistry = require(Parent.RobloxAppNavigation).AppNavigationRegistry

local function readNavState(a1) -- Line: 19; upvalues: FFlagSignalsNavP3Dispatch (val), AppNavigationRegistry (val)
    if FFlagSignalsNavP3Dispatch then
        if AppNavigationRegistry.isRegistered() then
            return AppNavigationRegistry.get().getState(false)
        end

        return nil
    end

    local Navigation = a1:getState().Navigation

    if Navigation ~= nil then
        return Navigation.roactNavigationState
    end

    return nil
end

local function matchesIdentity(a1, a2) -- Line: 30; types: a2: table
    if a1.routeName ~= a2.name then
        return false
    end

    local params = a1.params

    return (tostring(if params == nil then nil else params.detail)) == tostring(a2.detail)
end

local function findOnFocusedPath(a1, a2) -- Line: 42; types: a2: function
    local routes
    local v1 = a1

    while v1 ~= nil do
        if a2(v1) then
            return v1
        end

        routes = v1.routes

        if routes == nil then
            return nil
        end

        v1 = routes[v1.index]
    end

    return nil
end

return {
    findOnFocusedPath = findOnFocusedPath,
    findOpenRouteIdentity = function(a1, a2)
        -- Line: 59
        -- upvalues: findOnFocusedPath (val), FFlagSignalsNavP3Dispatch (val), AppNavigationRegistry (val)
        -- types: a2: table
        local roactNavigationState

        if not FFlagSignalsNavP3Dispatch then
            local Navigation = a1:getState().Navigation
            roactNavigationState = if Navigation == nil then nil else Navigation.roactNavigationState
        else
            roactNavigationState = if not AppNavigationRegistry.isRegistered() then
                nil
            else
                AppNavigationRegistry.get().getState(false)
        end

        return (findOnFocusedPath(
            roactNavigationState,
            function(a1) -- Line: 60; upvalues: a2 (val)
                local v1 = a2

                if a1.routeName ~= v1.name then
                    return false
                end

                local params = a1.params

                return (tostring(if params == nil then nil else params.detail))
                    == tostring(v1.detail)
            end
        ))
    end,
    snapshotRouteKeys = function(a1) -- Line: 67; upvalues: FFlagSignalsNavP3Dispatch (val), AppNavigationRegistry (val)
        local roactNavigationState, visit
        local u1 = {}

        function visit(a1) -- Line: 69; upvalues: u1 (val), visit (val)
            if a1 == nil then
                return
            end

            if a1.key ~= nil then
                u1[a1.key] = true
            end

            if a1.routes ~= nil then
                for i, j in a1.routes do
                    visit(j)
                end
            end
        end

        if not FFlagSignalsNavP3Dispatch then
            local Navigation = a1:getState().Navigation
            roactNavigationState = if Navigation == nil then nil else Navigation.roactNavigationState
        else
            roactNavigationState = if not AppNavigationRegistry.isRegistered() then
                nil
            else
                AppNavigationRegistry.get().getState(false)
        end

        if roactNavigationState == nil then
            return u1
        end

        if roactNavigationState.key ~= nil then
            u1[roactNavigationState.key] = true
        end

        if roactNavigationState.routes ~= nil then
            for i, j in roactNavigationState.routes do
                visit(j)
            end
        end

        return u1
    end,
}