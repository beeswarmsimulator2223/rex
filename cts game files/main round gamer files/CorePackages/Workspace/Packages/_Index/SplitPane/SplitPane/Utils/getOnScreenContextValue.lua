-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Utils.getOnScreenContextValue
-- Decompile time: 3.13 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local AppSplitView = require(Parent.AppSplitView)
local Navigation = require(Parent.Navigation)
local Constants = (require(Parent.NavigationRodux)).Constants

require(script.Parent.Parent.Hooks.useSplitLayoutStatus)

local getCurrentNavigationState = Navigation.getCurrentNavigationState
local SupportPaneMode = AppSplitView.Enums.SupportPaneMode
local TempRnSwitchNavigatorName = Constants.TempRnSwitchNavigatorName
local u27 = {isOnScreen = false}

local function onScreenRouteKeyForScreen(a1)
    -- Line: 20
    -- upvalues: TempRnSwitchNavigatorName (val), getCurrentNavigationState (val)
    local descriptor = a1.descriptor
    local state = descriptor.state

    if state ~= nil and state.routeName == TempRnSwitchNavigatorName then
        local v1 = getCurrentNavigationState(state)

        if v1 ~= nil and v1.key ~= nil then
            return v1.key
        end

        return descriptor.key
    end

    return descriptor.key
end

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: SupportPaneMode (val), u27 (val), TempRnSwitchNavigatorName (val), getCurrentNavigationState (val)
    -- types: a2: number
    local key, v1
    local v2 = false
    local v3 = nil
    local v4 = nil
    local supportPaneMode = nil

    if a1 ~= nil then
        supportPaneMode = a1.supportPaneMode

        if a1.isRootAppStack and a1.isSplitEnabled then
            v3 = a1.contentTopCandidate or a1.splitPrimaryIndex

            if a1.isRouteActiveOnPane then
                v4 = a1.paneIndices[#a1.paneIndices]
            end

            v1 = true

            if v3 == nil then
                v1 = v4 ~= nil
            end

            v2 = v1
        end
    end

    if not v2 then
        return nil
    end

    v1 = true

    if a2 ~= v4 then
        v1 = false

        if a2 == v3 then
            v1 = supportPaneMode ~= SupportPaneMode.Expanded
        end
    end

    if not v1 then
        return u27
    end

    local v5 = {isOnScreen = true}
    local descriptor = a3.descriptor
    local state = descriptor.state

    if state == nil then
        key = descriptor.key
    elseif state.routeName == TempRnSwitchNavigatorName then
        local v6 = getCurrentNavigationState(state)
        key = if v6 == nil then
            descriptor.key
        else
            if v6.key == nil then descriptor.key else v6.key
    else
        key = descriptor.key
    end

    v5.currentRouteKey = key

    return v5
end