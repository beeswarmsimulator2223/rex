-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.useIsRouteOnScreen
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useEarlyIsFocused = require(Parent.Navigation).useEarlyIsFocused
local getCurrentNavigationState = require(Parent.Navigation).getCurrentNavigationState
local OnScreenContext = require(script.Parent.OnScreenContext)
local u31 = game:DefineFastFlag("EnableOnScreenAPICheckDescendants", false)

return function()
    -- Line: 12
    -- upvalues: useNavigation (val), React (val), OnScreenContext (val), useEarlyIsFocused (val), u31 (val)
    -- upvalues: getCurrentNavigationState (val)
    local v1 = useNavigation()
    local key = if not v1.state then nil else v1.state.key
    local v2 = React.useContext(OnScreenContext)
    local v3 = useEarlyIsFocused()

    if v2 ~= nil and v2.isOnScreen ~= nil then
        local v4

        if not u31 then
            v4 = false

            if v2.isOnScreen == true then
                v4 = true

                if v2.currentRouteKey ~= nil then
                    v4 = v2.currentRouteKey == key
                end
            end

            return v4
        end

        v4 = true

        if v2.currentRouteKey ~= nil then
            v4 = v2.currentRouteKey == key
        end

        if not v4 and v1.state then
            v4 = v2.currentRouteKey == getCurrentNavigationState(v1.state).key
        end

        local v5 = false

        if v2.isOnScreen == true then
            v5 = v4
        end

        return v5
    end

    return v3
end