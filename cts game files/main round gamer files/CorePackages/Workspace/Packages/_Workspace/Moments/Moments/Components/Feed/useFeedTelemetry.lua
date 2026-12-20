-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.useFeedTelemetry
-- Decompile time: 16.86 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(script.Parent.FeedTypes)

local NavigationDestinationType = require(Moments.Enums.NavigationDestinationType)
local FFlagMomentsFixRecommendationImpressionLifecycle = require(Moments.Flags.FFlagMomentsFixRecommendationImpressionLifecycle)
local FFlagMomentsNavigationEvent = require(Moments.Flags.FFlagMomentsNavigationEvent)
local FFlagMomentsEndDwellWhenAppHidden = require(Moments.Flags.FFlagMomentsEndDwellWhenAppHidden)
local FFlagMomentsDeferAvatarPostsHydration = require(Parent.SharedFlags).FFlagMomentsDeferAvatarPostsHydration
local HttpService = game:GetService("HttpService")

local function isAway(a1) -- Line: 65; types: a1: table
    local getIsAway = a1.getIsAway
    local v1 = false

    if getIsAway ~= nil then
        v1 = getIsAway(false)
    end

    return v1
end

local function mintViewId() -- Line: 120; upvalues: HttpService (val)
    return HttpService:GenerateGUID(false)
end

local function resolvePagerDestination(a1, a2, a3)
    -- Line: 126
    -- upvalues: NavigationDestinationType (val)
    -- types: a1: table?, a2: string?, a3: number
    if a1 ~= nil and a2 ~= nil and a1.leftItemId == a2 and a1.toIndex == a3 then
        return a1.destination
    end

    return NavigationDestinationType.Unknown
end

return function(a1, a2)
    -- Line: 140
    -- upvalues: React (val), FFlagMomentsEndDwellWhenAppHidden (val), FFlagMomentsNavigationEvent (val)
    -- upvalues: NavigationDestinationType (val), Signals (val), FFlagMomentsDeferAvatarPostsHydration (val)
    -- upvalues: HttpService (val), FFlagMomentsFixRecommendationImpressionLifecycle (val), Parent (val)
    -- types: a2: table
    local active = a2.active
    local u6 = React.useRef(nil)
    local u10 = React.useRef(1)
    local u14 = React.useRef(0)
    local u18 = React.useRef(nil)
    local u22 = React.useRef(nil)
    local u26 = React.useRef(nil)
    local u30 = React.useRef(a2.telemetry)
    u30.current = a2.telemetry
    local u35 = React.useRef(a2.recommendationSource)
    u35.current = a2.recommendationSource
    local u40 = React.useRef(a2.getAttribution)
    u40.current = a2.getAttribution
    local u45 = React.useRef(a2.onItemBecameActive)
    u45.current = a2.onItemBecameActive
    local u50 = React.useRef(a2.onEndStateReached)
    u50.current = a2.onEndStateReached
    local u55 = React.useRef(a2.onViewEnded)
    u55.current = a2.onViewEnded
    local u60 = React.useRef(a2.inactiveDestination)
    u60.current = a2.inactiveDestination
    local u65 = React.useRef(active)
    u65.current = active
    local u72 = if not FFlagMomentsEndDwellWhenAppHidden then
        nil
    else
        React.useRef({visible = true, getIsAway = a2.getIsAway, pager = a1})

    if FFlagMomentsEndDwellWhenAppHidden then
        u72.current.getIsAway = a2.getIsAway
        u72.current.pager = a1
        u72.current.visible = a2.visible ~= false
    end

    local u114 = React.useCallback(
        function(a1)
            -- Line: 190
            -- upvalues: u6 (val), u14 (val), u18 (val), u22 (val), u30 (val), u10 (val), u35 (val), u55 (val)
            -- upvalues: FFlagMomentsNavigationEvent (upval), NavigationDestinationType (upval)
            local current = u6.current

            if current == nil then
                return nil
            end

            local current_2 = u14.current

            if u18.current ~= nil then
                current_2 = current_2 + (os.clock() - u18.current)
            end

            local current_3 = u22.current
            u6.current = nil
            u18.current = nil
            u14.current = 0
            u22.current = nil

            if current_2 <= 0 then
                return current_3
            end

            u30.current.logView(
                current,
                {
                    durationSeconds = current_2,
                    itemPosition = u10.current,
                    recommendationSource = u35.current,
                }
            )

            local current_5 = u55.current

            if FFlagMomentsNavigationEvent and current_3 ~= nil and current_5 ~= nil then
                current_5(
                    current,
                    {
                        viewId = current_3,
                        durationSeconds = current_2,
                        itemPosition = u10.current,
                        destination = a1 or NavigationDestinationType.Unknown,
                    }
                )
            end

            return current_3
        end,
        {}
    )
    local v1 = {a1, u114}

    React.useEffect(
        function()
            -- Line: 234
            -- upvalues: Signals (upval), a1 (val), FFlagMomentsNavigationEvent (upval), u6 (val), u26 (val)
            -- upvalues: NavigationDestinationType (upval), FFlagMomentsDeferAvatarPostsHydration (upval), u40 (val)
            -- upvalues: u114 (val), u65 (val), u50 (val), u10 (val), u14 (val), u22 (val), HttpService (upval)
            -- upvalues: u18 (val), FFlagMomentsEndDwellWhenAppHidden (upval), u72 (val), u45 (val)
            local u3 = Signals.createEffect(function(a1_2)
                -- Line: 235
                -- upvalues: a1 (upval), FFlagMomentsNavigationEvent (upval), u6 (upval), u26 (upval)
                -- upvalues: NavigationDestinationType (upval), FFlagMomentsDeferAvatarPostsHydration (upval)
                -- upvalues: u40 (upval), u114 (upval), u65 (upval), u50 (upval), u10 (upval), u14 (upval), u22 (upval)
                -- upvalues: HttpService (upval), u18 (upval), FFlagMomentsEndDwellWhenAppHidden (upval), u72 (upval)
                -- upvalues: u45 (upval)
                local v1 = a1.getCurrentItem(a1_2)
                local destination = nil

                if FFlagMomentsNavigationEvent then
                    local current = u6.current
                    local current_2 = u26.current
                    local itemId = if current == nil then nil else current.itemId
                    local v2 = a1.getCurrentIndex(false)
                    destination = if current_2 == nil then
                        NavigationDestinationType.Unknown
                    else
                        if itemId == nil then
                            NavigationDestinationType.Unknown
                        else
                            if current_2.leftItemId ~= itemId then
                                NavigationDestinationType.Unknown
                            else
                                if current_2.toIndex ~= v2 then
                                    NavigationDestinationType.Unknown
                                else
                                    current_2.destination
                    u26.current = nil
                end

                local v3 = nil

                if FFlagMomentsDeferAvatarPostsHydration and v1 ~= nil then
                    v3 = u40.current(v1, a1_2)
                    local current_3 = u6.current

                    if current_3 ~= nil and v3 ~= nil and current_3.itemId == v3.itemId then
                        return
                    end
                end

                u114(destination)

                if v1 == nil then
                    return
                end

                if v1.kind == "endState" then
                    if u65.current and u50.current then
                        u50.current(a1.getCurrentIndex(false))
                    end
                elseif v1.kind == "caughtUp" and u65.current and u50.current then
                    u50.current(a1.getCurrentIndex(false))
                end

                if not FFlagMomentsDeferAvatarPostsHydration then
                    v3 = u40.current(v1)
                end

                if v3 == nil then
                    return
                end

                u6.current = v3
                u10.current = a1.getCurrentIndex(false)
                u14.current = 0
                u22.current = if not FFlagMomentsNavigationEvent then nil else HttpService:GenerateGUID(false)
                u18.current = if not u65.current then nil else os.clock()

                if FFlagMomentsEndDwellWhenAppHidden then
                    local getIsAway = u72.current.getIsAway
                    local v4 = false

                    if getIsAway ~= nil then
                        v4 = getIsAway(false)
                    end

                    if v4 then
                        u18.current = nil
                        u72.current.pendingBegin = v1

                        return
                    end
                end

                if u65.current and u45.current then
                    u45.current(v1)
                end
            end)
            return function() -- Line: 301; upvalues: u3 (val), u114 (upval)
                u3()
                u114()
            end
        end,
        v1
    )

    v1 = {active, a1, u114}
    React.useEffect(
        function()
            -- Line: 312
            -- upvalues: active (val), FFlagMomentsFixRecommendationImpressionLifecycle (upval), u6 (val), a1 (val)
            -- upvalues: u40 (val), u10 (val), u14 (val), u18 (val), FFlagMomentsEndDwellWhenAppHidden (upval)
            -- upvalues: u72 (val), u22 (val), FFlagMomentsNavigationEvent (upval), HttpService (upval), u114 (val)
            -- upvalues: u60 (val)
            local v1

            if not active then
                if FFlagMomentsFixRecommendationImpressionLifecycle then
                    u114(u60.current)
                    return
                end

                if u18.current ~= nil then
                    u14.current = u14.current + (os.clock() - u18.current)
                    u18.current = nil
                end

                return
            end

            if FFlagMomentsFixRecommendationImpressionLifecycle and u6.current == nil then
                v1 = a1.getCurrentItem(false)

                if v1 == nil then
                    return
                end

                local v2 = u40.current(v1)

                if v2 == nil then
                    return
                end

                u6.current = v2
                u10.current = a1.getCurrentIndex(false)
                u14.current = 0
                u18.current = os.clock()

                if FFlagMomentsEndDwellWhenAppHidden then
                    local getIsAway = u72.current.getIsAway
                    local v3 = false

                    if getIsAway ~= nil then
                        v3 = getIsAway(false)
                    end

                    if v3 then
                        u18.current = nil
                    end
                end

                u22.current = if not FFlagMomentsNavigationEvent then nil else HttpService:GenerateGUID(false)

                return
            end

            if u6.current ~= nil and u18.current == nil then
                u18.current = os.clock()

                if FFlagMomentsEndDwellWhenAppHidden then
                    local getIsAway_2 = u72.current.getIsAway
                    v1 = false

                    if getIsAway_2 ~= nil then
                        v1 = getIsAway_2(false)
                    end

                    if v1 then
                        u18.current = nil
                    end
                end
            end
        end,
        v1
    )

    if FFlagMomentsEndDwellWhenAppHidden then
        local getIsAway = a2.getIsAway
        local v2 = {getIsAway}

        React.useEffect(
            function()
                -- Line: 355
                -- upvalues: getIsAway (val), u72 (val), u65 (val), u45 (val), u6 (val), u18 (val), u40 (val), u10 (val)
                -- upvalues: u14 (val), u22 (val), FFlagMomentsNavigationEvent (upval), HttpService (upval)
                -- upvalues: Parent (upval), u114 (val), NavigationDestinationType (upval)
                if getIsAway == nil then
                    return
                end

                local current = u72.current

                local function beginView(a1) -- Line: 360; upvalues: u65 (upval), current (val), u45 (upval)
                    if u65.current and current.visible and u45.current then
                        u45.current(a1)
                    end
                end

                return require(Parent.AppAttention.observeAway)(
                    getIsAway,
                    {
                        onLeave = function() -- Line: 398; upvalues: u114 (upval), NavigationDestinationType (upval)
                            u114(NavigationDestinationType.Exit)
                        end,
                        onReturn = function()
                            -- Line: 365
                            -- upvalues: current (val), u6 (upval), u18 (upval), u65 (upval), u45 (upval), u40 (upval)
                            -- upvalues: u10 (upval), u14 (upval), u22 (upval), FFlagMomentsNavigationEvent (upval)
                            -- upvalues: HttpService (upval)
                            local pendingBegin = current.pendingBegin
                            current.pendingBegin = nil

                            if u6.current ~= nil then
                                if u18.current == nil and u65.current then
                                    u18.current = os.clock()
                                end

                                if pendingBegin ~= nil
                                    and u65.current
                                    and current.visible
                                    and u45.current then
                                    u45.current(pendingBegin)
                                end

                                return
                            end

                            local pager = current.pager
                            local v1 = pager.getCurrentItem(false)

                            if v1 == nil then
                                return
                            end

                            local v2 = u40.current(v1)

                            if v2 == nil then
                                return
                            end

                            u6.current = v2
                            u10.current = pager.getCurrentIndex(false)
                            u14.current = 0
                            u18.current = if not u65.current then nil else os.clock()
                            u22.current = if not FFlagMomentsNavigationEvent then
                                nil
                            else
                                HttpService:GenerateGUID(false)

                            if u65.current and current.visible and u45.current then
                                u45.current(v1)
                            end
                        end,
                    }
                )
            end,
            v2
        )
    end

    return {
        flushView = u114,
        getViewId = function() -- Line: 408; upvalues: u22 (val)
            return u22.current
        end,
        noteUserStep = function(a1, a2)
            -- Line: 411
            -- upvalues: u26 (val), u6 (val), NavigationDestinationType (upval)
            -- types: a1: number, a2: number
            local v1 = a2 - a1

            if v1 ~= 1 and v1 ~= -1 then
                u26.current = nil
                return
            end

            local current = u6.current
            local v2 = {leftItemId = if current == nil then nil else current.itemId, toIndex = a2}
            local NextMoment = if v1 ~= 1 then
                NavigationDestinationType.PreviousMoment
            else
                NavigationDestinationType.NextMoment
            v2.destination = NextMoment
            u26.current = v2
        end,
    }
end