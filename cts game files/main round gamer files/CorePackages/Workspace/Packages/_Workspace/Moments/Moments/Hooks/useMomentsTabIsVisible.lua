-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useMomentsTabIsVisible
-- Decompile time: 3.46 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local Selectors = NavigationRodux.Selectors
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local React = require(Parent.React)
local GetLegacyNavigationStore = if not FFlagSignalsNavP3hMisc then
    nil
else
    NavigationRodux.GetLegacyNavigationStore
local isNavigationAvailable = if not FFlagSignalsNavP3hMisc then
    nil
else
    require(Parent.RobloxAppNavigation).isNavigationAvailable

local function routeContainsMoments(a1) -- Line: 35; upvalues: AppPage (val)
    if type(a1) ~= "table" then
        return false
    end

    for i, j in a1 do
        if type(j) == "table" and j.name == AppPage.Moments then
            return true
        end
    end

    return false
end

return function()
    -- Line: 47
    -- upvalues: FFlagSignalsNavP3hMisc (val), GetLegacyNavigationStore (val), React (val), AppPage (val)
    -- upvalues: useSignalState (val), isNavigationAvailable (val), useSelector (val), FFlagUseNavigationSelectors (val)
    -- upvalues: routeContainsMoments (val), Selectors (val)
    if not FFlagSignalsNavP3hMisc then
        return useSelector(function(a1)
            -- Line: 60
            -- upvalues: FFlagUseNavigationSelectors (upval), routeContainsMoments (upval), Selectors (upval)
            if not a1.Navigation then
                return true
            end

            if FFlagUseNavigationSelectors then
                return (routeContainsMoments(Selectors.selectCurrentLegacyRoute(a1)))
            end

            local history = a1.Navigation.history

            if not history then
                return false
            end

            return (routeContainsMoments(history[#history]))
        end)
    end

    local u3 = GetLegacyNavigationStore(false)
    local v1 = useSignalState(
        (React.useMemo(
            function() -- Line: 50; upvalues: u3 (val), AppPage (upval)
                return u3.getRouteContainsPageSignal(AppPage.Moments)
            end,
            {}
        ))
    )

    if not isNavigationAvailable() then
        return true
    end

    return v1
end