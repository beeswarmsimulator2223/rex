-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SupportPaneTopRoutePublisher
-- Decompile time: 1.64 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local React = require(Parent.React)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local routeIdentityMatches = require(script.Parent.Parent.Utils.routeIdentityMatches)

return function(a1)
    -- Line: 16
    -- upvalues: React (val), SplitPaneStore (val), routeIdentityMatches (val)
    -- types: a1: table
    local routeState = a1.routeState
    local v1 = {routeState}

    React.useEffect(
        function() -- Line: 18; upvalues: routeState (val), SplitPaneStore (upval), routeIdentityMatches (upval)
            if routeState == nil then
                return
            end

            local u3 = SplitPaneStore.getStore()

            local function u4(a1, a2)
                -- Line: 23
                -- upvalues: routeIdentityMatches (upval), routeState (upval)
                -- types: a1: string, a2: table?
                return routeIdentityMatches(routeState, a1, a2)
            end

            local key = routeState.key

            u3.setSupportPaneTopRouteMatcher(u4)
            u3.setSupportPaneTopRouteKey(key)

            return function() -- Line: 29; upvalues: u3 (val), u4 (val), key (val)
                if (u3.getSupportPaneTopRouteMatcher(false)) == u4 then
                    u3.setSupportPaneTopRouteMatcher(nil)
                end

                if (u3.getSupportPaneTopRouteKey(false)) == key then
                    u3.setSupportPaneTopRouteKey(nil)
                end
            end
        end,
        v1
    )

    return nil
end