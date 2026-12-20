-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.useImmersiveChrome
-- Decompile time: 14.39 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local useSignalState = SignalsReact.useSignalState

require(script.Parent.FeedTypes)

local immersiveChromeMachine = require(script.Parent.immersiveChromeMachine)
local GetImmersiveChromeStore = require(Moments.Stores.GetImmersiveChromeStore)

require(Moments.Utils.navBarChromeAdapter)

local GetFIntMomentsImmersiveHideAfterAdvances = require(Moments.Flags.GetFIntMomentsImmersiveHideAfterAdvances)
local GetFIntMomentsImmersiveShownDwellMs = require(Moments.Flags.GetFIntMomentsImmersiveShownDwellMs)
local GetFIntMomentsImmersiveHiddenCooldownMs = require(Moments.Flags.GetFIntMomentsImmersiveHiddenCooldownMs)
local GetFFlagMomentsPersistHeaderOnProfilePeek = require(Moments.Flags.GetFFlagMomentsPersistHeaderOnProfilePeek)
local FFlagMomentsHideNavBarOnScroll = require(Moments.Flags.FFlagMomentsHideNavBarOnScroll)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent

local function defaultFireEvent(a1, a2, a3)
    -- Line: 91
    -- upvalues: EventNames (val), fireAnalyticsEvent (val)
    -- types: a1: boolean, a3: number
    fireAnalyticsEvent(
        if not a1 then EventNames.MomentsChromeAutoHidden else EventNames.MomentsChromeRestored,
        {trigger = a2, index = tostring(a3)}
    )
end

return function(a1)
    -- Line: 99
    -- upvalues: FFlagMomentsHideNavBarOnScroll (val), React (val), GetImmersiveChromeStore (val)
    -- upvalues: defaultFireEvent (val), GetFIntMomentsImmersiveHideAfterAdvances (val)
    -- upvalues: GetFIntMomentsImmersiveShownDwellMs (val), GetFIntMomentsImmersiveHiddenCooldownMs (val)
    -- upvalues: immersiveChromeMachine (val), Signals (val), useSignalState (val)
    -- upvalues: GetFFlagMomentsPersistHeaderOnProfilePeek (val)
    -- types: a1: table
    local pager = a1.pager
    local active = a1.active
    local getActiveIsPlaying = a1.getActiveIsPlaying
    local getIsScrolling = a1.getIsScrolling
    local inputAllowed = a1.inputAllowed
    local reducedMotion = a1.reducedMotion
    local u9 = a1.coveringOverlay == true
    local navBarChrome = if not FFlagMomentsHideNavBarOnScroll then nil else a1.navBarChrome
    local getDragTravel = if not FFlagMomentsHideNavBarOnScroll then nil else a1.getDragTravel
    local u23 = React.useMemo(
        function() -- Line: 113; upvalues: a1 (val), GetImmersiveChromeStore (upval)
            return a1.store or GetImmersiveChromeStore(false)
        end,
        {}
    )
    local featureEnabledOverride = if a1.featureEnabledOverride == nil then
        true
    else
        a1.featureEnabledOverride
    local u30 = React.useRef(1)
    local u35 = React.useRef(featureEnabledOverride)
    u35.current = featureEnabledOverride
    local u43 = React.useRef(a1.fireEvent or defaultFireEvent)
    local fireEvent_2 = a1.fireEvent or defaultFireEvent
    u43.current = fireEvent_2
    local u61 = nil
    local u66 = nil

    if FFlagMomentsHideNavBarOnScroll then
        u61 = React.useRef(navBarChrome)
        u66 = React.useRef(false)
    end

    if u61 ~= nil then
        u61.current = navBarChrome
    end

    local u93 = React.useMemo(
        function()
            -- Line: 142
            -- upvalues: a1 (val), GetFIntMomentsImmersiveHideAfterAdvances (upval)
            -- upvalues: GetFIntMomentsImmersiveShownDwellMs (upval), GetFIntMomentsImmersiveHiddenCooldownMs (upval)
            -- upvalues: navBarChrome (val), immersiveChromeMachine (upval), u23 (val), u61 (ref), u35 (val), u43 (val)
            -- upvalues: u30 (val)
            local config = a1.config

            if not config then
                config = {}
                local hideAfterAdvances = a1.hideAfterAdvances
                    or GetFIntMomentsImmersiveHideAfterAdvances()
                config.hideAfterAdvances = hideAfterAdvances
                config.shownDwellMs = GetFIntMomentsImmersiveShownDwellMs()
                config.hiddenCooldownMs = GetFIntMomentsImmersiveHiddenCooldownMs()
            end

            if navBarChrome ~= nil then
                config = table.clone(config)
                config.hideAwayFromPausedItem = true
            end

            return immersiveChromeMachine(
                config,
                {
                    now = a1.now
                        or function() -- Line: 154
                            return os.clock() * 1000
                        end,
                    setChromeVisible = function(a1, a2)
                        -- Line: 159
                        -- upvalues: u23 (upval), u61 (upval), u35 (upval), u43 (upval), u30 (upval)
                        -- types: a1: boolean
                        u23.setChromeVisible(a1)

                        local current = if u61 == nil then nil else u61.current

                        if current ~= nil then
                            if a1 or a2 ~= "force" then
                                current.setVisible(a1)
                            end
                        end

                        if u35.current then
                            u43.current(a1, a2, u30.current)
                        end
                    end,
                }
            )
        end,
        {}
    )
    local v1 = {pager, getActiveIsPlaying, getIsScrolling, u93}

    React.useEffect(
        function()
            -- Line: 175
            -- upvalues: Signals (upval), pager (val), getActiveIsPlaying (val), getIsScrolling (val), u30 (val)
            -- upvalues: u93 (val), u66 (ref), u61 (ref)
            return (Signals.createEffect(function(a1)
                -- Line: 176
                -- upvalues: pager (upval), getActiveIsPlaying (upval), getIsScrolling (upval), u30 (upval), u93 (upval)
                -- upvalues: u66 (upval), u61 (upval)
                local v1 = pager.getCount(a1)
                local v2 = pager.getCurrentIndex(a1)
                local v3 = getActiveIsPlaying(a1)
                local v4 = getIsScrolling(a1)
                u30.current = v2

                u93.setCount(v1)
                u93.onActiveUpdate(v2, v3, v4)

                if u66 ~= nil and u66.current and not v4 then
                    u66.current = false
                    local current = if u61 == nil then nil else u61.current

                    if current ~= nil and u93.isVisible() then
                        current.setVisible(true)
                    end
                end
            end))
        end,
        v1
    )

    local u131 = useSignalState(u23.getOverlayCovering)
    local u133 = GetFFlagMomentsPersistHeaderOnProfilePeek()
    local u143 = not u133 and u131 or u9
    local u147 = React.useRef(false)
    local v2 = {
        active,
        inputAllowed,
        reducedMotion,
        featureEnabledOverride,
        u131,
        u9,
        u143,
        u133,
        navBarChrome,
        u93,
    }

    React.useEffect(
        function()
            -- Line: 223
            -- upvalues: u133 (val), u131 (val), active (val), u147 (val), navBarChrome (val), inputAllowed (val)
            -- upvalues: reducedMotion (val), featureEnabledOverride (val), u93 (val), u9 (val), u143 (val)
            if u133 then
                if not u131 then
                    if active then
                        u147.current = false
                    end
                elseif not active then
                    u147.current = true
                elseif active then
                    u147.current = false
                end
            end

            local v1 = not active and not (u133 and u147.current)
            local v2 = false

            if navBarChrome == nil then
                v2 = not inputAllowed or reducedMotion
            end

            u93.setForceShow((v1 or v2 or not featureEnabledOverride) and not (u131 or u9))
            u93.setForceHide(u143)
        end,
        v2
    )

    v2 = {u23, u93}
    React.useEffect(
        function() -- Line: 255; upvalues: u23 (val), u93 (val)
            u23.setRevealHandler(u93.reveal)
            return function() -- Line: 257; upvalues: u23 (upval)
                u23.setRevealHandler(nil)
            end
        end,
        v2
    )

    v2 = {u23}
    React.useEffect(
        function() -- Line: 263; upvalues: u23 (val)
            return function() -- Line: 264; upvalues: u23 (upval)
                u23.setChromeVisible(true)
            end
        end,
        v2
    )

    if FFlagMomentsHideNavBarOnScroll then
        v2 = {navBarChrome, getDragTravel, u93}
        React.useEffect(
            function()
                -- Line: 274
                -- upvalues: navBarChrome (val), getDragTravel (val), Signals (upval), u93 (val), u66 (ref)
                if navBarChrome ~= nil and getDragTravel ~= nil then
                    local u2 = false
                    local u3 = false
                    local u4 = 0

                    return (Signals.createEffect(function(a1)
                        -- Line: 281
                        -- upvalues: getDragTravel (upval), u2 (ref), u3 (ref), u93 (upval), u4 (ref), u66 (upval)
                        -- upvalues: navBarChrome (upval)
                        local v1
                        local v2 = getDragTravel(a1)

                        if v2 == Vector2.zero then
                            u2 = false
                            u3 = false

                            return
                        end

                        if u2 then
                            if not u3 then
                                return
                            end

                            v1 = v2.Y - u4
                            u4 = v2.Y

                            if v1 ~= 0 then
                                if u66 ~= nil then
                                    u66.current = true
                                end

                                navBarChrome.followDrag(v1)
                            end

                            return
                        end

                        v1 = math.abs(v2.X)
                        local v3 = math.abs(v2.Y)

                        if v1 <= 10 and v3 <= 10 then
                            return
                        end

                        u2 = true
                        local v4 = false

                        if v2.Y < 0 then
                            v4 = false

                            if v1 < v3 then
                                v4 = u93.willHideOnNextAdvance()
                            end
                        end

                        u3 = v4
                        u4 = v2.Y
                    end))
                end

                return nil
            end,
            v2
        )

        local u235 = React.useRef(active)
        local v3 = {active, navBarChrome, u93}

        React.useEffect(
            function() -- Line: 318; upvalues: u235 (val), active (val), navBarChrome (val), u93 (val)
                local current = u235.current
                u235.current = active

                if navBarChrome ~= nil and active and not current then
                    u93.reveal()
                end
            end,
            v3
        )

        v3 = {navBarChrome}
        React.useEffect(
            function() -- Line: 328; upvalues: navBarChrome (val)
                if navBarChrome == nil then
                    return nil
                end

                return function() -- Line: 332; upvalues: navBarChrome (upval)
                    navBarChrome.dispose()
                end
            end,
            v3
        )
    end
end