-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.ImmersiveChromeController
-- Decompile time: 5.49 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)

require(Parent.Signals)

local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(script.Parent.FeedTypes)

local useImmersiveChrome = require(script.Parent.useImmersiveChrome)
local navBarChromeAdapter = require(Moments.Utils.navBarChromeAdapter)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local usePreferredInput = require(Moments.Hooks.usePreferredInput)

require(Moments.Components.VerticalPager)

local MediaPreloadProvider = MomentsCommon.Media.MediaPreloadProvider
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local FormFactor = MomentsCommon.Enums.FormFactor
local usePreferences = Foundation.Hooks.usePreferences

return function(a1)
    -- Line: 57
    -- upvalues: MediaPreloadProvider (val), usePreferredInput (val), useFormFactor (val), usePreferences (val)
    -- upvalues: FormFactor (val), React (val), FFlagMomentsHideNavBarOnScroll (val), navBarChromeAdapter (val)
    -- upvalues: useImmersiveChrome (val)
    -- types: a1: table
    local pager = a1.pager
    local u4 = MediaPreloadProvider.useMediaControllerProvider()
    local v1 = usePreferredInput()
    local v2 = useFormFactor()
    local reducedMotion = usePreferences().reducedMotion
    local v3 = false

    if v1 == Enum.PreferredInput.Touch then
        v3 = v2 == FormFactor.MobilePortrait
    end

    local v4 = {pager, u4}
    local v5 = React.useMemo(
        function() -- Line: 71; upvalues: u4 (val), pager (val)
            return function(a1) -- Line: 72; upvalues: u4 (upval), pager (upval)
                if u4 == nil then
                    return true
                end

                local v1 = pager.getCurrentItem(a1)

                if v1 ~= nil and v1.kind == "moment" then
                    local momentId = v1.moment.momentId
                    local v2 = u4.getControllerMap(a1)[momentId]

                    if v2 == nil then
                        return true
                    end

                    return v2.getState(a1).isPlaying
                end

                return true
            end
        end,
        v4
    )
    local useMemo_2 = React.useMemo
    local v6 = {a1.controllerRef}
    local v7 = useMemo_2(
        function() -- Line: 92; upvalues: a1 (val)
            return function(a1_2) -- Line: 93; upvalues: a1 (upval)
                local current = a1.controllerRef.current

                if current == nil then
                    return false
                end

                return current.getScrollState(a1_2) ~= "Idle"
            end
        end,
        v6
    )
    local hideAppNavBarAfterSwipes = a1.hideAppNavBarAfterSwipes
    v6 = nil
    local v8 = nil

    if FFlagMomentsHideNavBarOnScroll then
        local useMemo_3 = React.useMemo
        local v9 = {a1.controllerRef}
        v6 = useMemo_3(
            function() -- Line: 109; upvalues: a1 (val)
                return function(a1_2) -- Line: 110; upvalues: a1 (upval)
                    local getDragTravel
                    local current = a1.controllerRef.current

                    if (if current == nil then nil else current.getDragTravel) == nil then
                        return Vector2.zero
                    end

                    return getDragTravel(a1_2)
                end
            end,
            v9
        )
        local useMemo_4 = React.useMemo
        v9 = {hideAppNavBarAfterSwipes ~= nil}
        v8 = useMemo_4(
            function() -- Line: 121; upvalues: hideAppNavBarAfterSwipes (val), navBarChromeAdapter (upval)
                if hideAppNavBarAfterSwipes ~= nil then
                    return (navBarChromeAdapter())
                end

                return nil
            end,
            v9
        )
    end

    local v10 = {
        pager = pager,
        active = a1.active,
        getActiveIsPlaying = v5,
        getIsScrolling = v7,
        inputAllowed = v3,
        reducedMotion = reducedMotion,
        coveringOverlay = a1.coveringOverlay,
        navBarChrome = v8,
    }
    v10.getDragTravel = if v8 == nil then nil else v6
    v10.hideAfterAdvances = if v8 == nil then
        nil
    else
        if hideAppNavBarAfterSwipes ~= nil then
            if not (hideAppNavBarAfterSwipes > 0) then (1 / 0) else hideAppNavBarAfterSwipes
        else
            nil

    useImmersiveChrome(v10)

    return nil
end