-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Selectors
-- Decompile time: 1.50 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
require(NavigationRodux.Parent.Navigation)
require(NavigationRodux.types)

local function selectNavigationState(a1) -- Line: 13
    return a1.Navigation
end

return {
    selectCurrentRoactNavigationRoute = function(a1) -- Line: 17
        return a1.Navigation.currentRoute
    end,
    selectLegacyHistory = function(a1) -- Line: 21
        return a1.Navigation.history
    end,
    selectNavigationLocked = function(a1) -- Line: 35
        return a1.Navigation.lockNavigationActions
    end,
    selectBackNavigationDisableCounter = function(a1) -- Line: 39
        return a1.Navigation.backNavigationDisableCounter
    end,
    selectCurrentPageName = function(a1) -- Line: 43
        local history = a1.Navigation.history
        local v1 = history[#history]

        return v1[#v1].name
    end,
    selectCurrentLegacyRoute = function(a1) -- Line: 25
        local history = a1.Navigation.history
        return history[#history]
    end,
    selectCurrentLegacyPage = function(a1) -- Line: 30
        local history = a1.Navigation.history
        local v1 = history[#history]

        return v1[#v1]
    end,
}