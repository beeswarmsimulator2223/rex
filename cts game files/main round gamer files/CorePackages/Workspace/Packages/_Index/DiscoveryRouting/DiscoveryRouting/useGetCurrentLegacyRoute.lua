-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryRouting.DiscoveryRouting.useGetCurrentLegacyRoute
-- Decompile time: 1.37 ms

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local React = require(Parent.React)
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local NavigationRodux = require(Parent.NavigationRodux)
local selectCurrentLegacyRoute = NavigationRodux.Selectors.selectCurrentLegacyRoute
local GetLegacyNavigationStore = NavigationRodux.GetLegacyNavigationStore
local FFlagSignalsNavP2NavigationPrimitives = (require(Parent.SharedFlags)).FFlagSignalsNavP2NavigationPrimitives

local function getCurrentLegacyRouteFromSignals() -- Line: 17; upvalues: GetLegacyNavigationStore (val)
    return GetLegacyNavigationStore(false).getCurrentLegacyRoute(false)
end

return function()
    -- Line: 23
    -- upvalues: FFlagSignalsNavP2NavigationPrimitives (val), getCurrentLegacyRouteFromSignals (val), useStore (val)
    -- upvalues: React (val), selectCurrentLegacyRoute (val)
    if FFlagSignalsNavP2NavigationPrimitives then
        return getCurrentLegacyRouteFromSignals
    end

    local u3 = useStore()

    return React.useCallback(
        function() -- Line: 28; upvalues: selectCurrentLegacyRoute (upval), u3 (val)
            return selectCurrentLegacyRoute(u3:getState())
        end,
        {u3}
    )
end