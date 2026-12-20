-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.computeSplitEligibility
-- Decompile time: 2.88 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local Navigation = require(Parent.Navigation)
local RoactNavigation = require(Parent.RoactNavigation)
local Constants = (require(Parent.NavigationRodux)).Constants
local SplitPaneSlot = require(Parent.AppSplitView).Enums.SplitPaneSlot
local FFlagAXFixSplitPaneHomeTryOnReset = (require(Parent.SharedFlags)).FFlagAXFixSplitPaneHomeTryOnReset
local ViewState = Navigation.ViewState
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName

local function getUpdatedNavigation(a1) -- Line: 16
    local v1 = if not a1._dangerouslyGetParent then nil else a1._dangerouslyGetParent()
    local key = if a1.state == nil then nil else a1.state.key

    if v1 and key then
        return v1.getChildNavigation(key) or a1
    end

    return a1
end

local function resolveOptions(a1)
    -- Line: 25
    -- upvalues: TempRnSwitchNavigatorName (val), RoactNavigation (val)
    -- types: a1: table
    local descriptor = a1.descriptor
    local state = descriptor.state

    if state ~= nil
        and state.routeName == TempRnSwitchNavigatorName
        and descriptor.navigation ~= nil then
        local navigation = descriptor.navigation
        local v1 = if not navigation._dangerouslyGetParent then
            nil
        else
            navigation._dangerouslyGetParent()
        local key = if navigation.state == nil then nil else navigation.state.key

        return RoactNavigation.getActiveChildNavigationOptions(v1 and key and v1.getChildNavigation(key) or navigation)
            or {}
    end

    return descriptor.options
end

return function(a1)
    -- Line: 35
    -- upvalues: ViewState (val), FFlagAXFixSplitPaneHomeTryOnReset (val), resolveOptions (val), SplitPaneSlot (val)
    -- types: a1: table
    local splitPaneEligibility, v1, v2

    for i = #a1, 1, -1 do
        v1 = a1[i]

        if v1.viewState ~= ViewState.Closing then
            v2 = resolveOptions(v1)
            splitPaneEligibility = v2.splitPaneEligibility

            if splitPaneEligibility == nil then
                if not v2.transparent and not v2.overlayEnabled then
                    if splitPaneEligibility == SplitPaneSlot.Content then
                        return true
                    end

                    if splitPaneEligibility == nil then
                        return false
                    end
                end

                continue
            end

            if splitPaneEligibility == SplitPaneSlot.Content then
                return true
            end

            if splitPaneEligibility == nil then
                return false
            end
        elseif FFlagAXFixSplitPaneHomeTryOnReset then
            v2 = resolveOptions(v1)

            if v2.splitPaneEligibility == nil
                and not v2.transparent
                and not v2.overlayEnabled then
                return false
            end
        end
    end

    return false
end