-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.OnScreenCardProvider
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local FFlagNavigationCommandHandle = (require(Parent.SharedFlags)).FFlagNavigationCommandHandle
local OnScreenStore = require(script.Parent.Parent.Stores.OnScreenStore)
local OnScreenContext = RobloxAppNavigation.OnScreenContext

return function(a1)
    -- Line: 21
    -- upvalues: React (val), FFlagNavigationCommandHandle (val), OnScreenStore (val), OnScreenContext (val)
    -- types: a1: table
    local value = a1.value
    local v1 = React.useRef(nil)
    local current = v1.current

    if value == nil or current == nil or current.isOnScreen ~= value.isOnScreen then
        if value ~= nil then
            v1.current = value
        end
    elseif current.currentRouteKey == value.currentRouteKey then
        value = current
    elseif value ~= nil then
        v1.current = value
    end

    if FFlagNavigationCommandHandle then
        local v2 = {value}
        React.useEffect(
            function() -- Line: 44; upvalues: value (ref), OnScreenStore (upval)
                if value ~= nil and value.isOnScreen == true and value.currentRouteKey ~= nil then
                    local currentRouteKey = value.currentRouteKey
                    OnScreenStore.setRouteOnScreen(currentRouteKey, value)

                    return function() -- Line: 48; upvalues: OnScreenStore (upval), currentRouteKey (val)
                        OnScreenStore.setRouteOnScreen(currentRouteKey, nil)
                    end
                end

                return function() -- Line: 54
                end
            end,
            v2
        )
    end

    return (React.createElement(
        OnScreenContext.Provider,
        {value = value},
        a1.children
    ))
end