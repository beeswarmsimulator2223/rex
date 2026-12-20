-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.PeekViewTopBar
-- Decompile time: 4.52 ms

local Parent = script:FindFirstAncestor("GameDetail").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local Selectors = NavigationRodux.Selectors
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local PeekViewState = require(Parent.PeekView).PeekViewState
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local SharedFlags = require(Parent.SharedFlags)
local FFlagUseNavigationSelectors = SharedFlags.FFlagUseNavigationSelectors
local FFlagSignalsNavP3fGameDetails = SharedFlags.FFlagSignalsNavP3fGameDetails
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useSignalState = require(Parent.SignalsReact).useSignalState
local createComputed = require(Parent.Signals).createComputed
local GetLegacyNavigationStore = require(Parent.NavigationRodux).GetLegacyNavigationStore
local ExperienceDetailsPageUtils = require(script.Parent.ExperienceDetailsPageUtils)

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: useDispatch (val), useDeviceInsets (val), useTokens (val), FFlagSignalsNavP3fGameDetails (val)
    -- upvalues: React (val), GetLegacyNavigationStore (val), createComputed (val), AppPage (val), useSignalState (val)
    -- upvalues: useSelector (val), FFlagUseNavigationSelectors (val), Selectors (val), PeekViewState (val)
    -- upvalues: ExperienceDetailsPageUtils (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateBack (val), View (val), FFlagFixOverlayTopInsetForDeviceSafeInsets (val)
    -- upvalues: shouldUseDeviceSafeInsets (val), IconButton (val), IconName (val), ButtonVariant (val)
    -- upvalues: ButtonSize (val)
    -- types: a1: table
    local pageProps = a1.pageProps
    local onClose = a1.onClose
    local u4 = useDispatch()
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local u23 = if not FFlagSignalsNavP3fGameDetails then
        useSelector(function(a1)
            -- Line: 75
            -- upvalues: FFlagUseNavigationSelectors (upval), Selectors (upval), AppPage (upval)
            local history = if not FFlagUseNavigationSelectors then
                a1.Navigation.history
            else
                Selectors.selectLegacyHistory(a1)
            local v1 = history and history[#history]
            local v2 = 0

            if v1 then
                local v3 = #v1

                for i = 1, v3 do
                    if v1[i].name == AppPage.GameDetail then
                        v2 = v2 + 1

                        if v2 > 1 then
                            return true
                        end
                    end
                end
            end

            return false
        end)
    else
        useSignalState(
            (React.useMemo(
                function()
                    -- Line: 55
                    -- upvalues: GetLegacyNavigationStore (upval), createComputed (upval), AppPage (upval)
                    local u2 = GetLegacyNavigationStore(false)
                    return createComputed(function(a1) -- Line: 57; upvalues: u2 (val), AppPage (upval)
                        local v1 = u2.getCurrentLegacyRoute(a1)
                        local v2 = 0

                        if v1 then
                            local v3 = #v1

                            for i = 1, v3 do
                                if v1[i].name == AppPage.GameDetail then
                                    v2 = v2 + 1

                                    if v2 > 1 then
                                        return true
                                    end
                                end
                            end
                        end

                        return false
                    end)
                end,
                {}
            ))
        )
    local v3 = {u4, u23}

    React.useEffect(
        function() -- Line: 95; upvalues: u23 (ref), u4 (val), PeekViewState (upval)
            return function() -- Line: 96; upvalues: u23 (upval), u4 (upval), PeekViewState (upval)
                if not u23 then
                    u4({type = "SetGameDetailsPeekViewState", viewState = PeekViewState.Closed})
                end
            end
        end,
        v3
    )

    local v4 = ExperienceDetailsPageUtils.getFromPropsOrNavigationParams(pageProps, "showBackButton")
    local u40 = if v4 == nil then u23 else v4
    local v5 = {u40, u4, onClose}
    v3 = React.useCallback(
        function()
            -- Line: 110
            -- upvalues: u40 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u4 (val)
            -- upvalues: NavigateBack (upval), onClose (val)
            if not u40 then
                onClose()
                return
            end

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back()
                return
            end

            u4(NavigateBack())
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {
        tag = "row align-y-center size-full",
        padding = {
            top = UDim.new(0, if not FFlagFixOverlayTopInsetForDeviceSafeInsets then v1.top else if not shouldUseDeviceSafeInsets then v1.top else 0),
            left = UDim.new(0, v2.Padding.Large),
        },
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {isCircular = true, testId = "--discovery-edp-iconbutton-peekview-nav"}
    local ChevronLargeLeft = if not u40 then IconName.X else IconName.ChevronLargeLeft
    v8.icon = ChevronLargeLeft
    v8.variant = ButtonVariant.Utility
    v8.size = ButtonSize.Medium
    v8.onActivated = v3
    v7.NavButton = createElement_2(IconButton, v8)

    return (createElement(View, v6, v7))
end)