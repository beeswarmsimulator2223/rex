-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.EdpVideoEligibility.useEdpVideoEligibilityViewModel
-- Decompile time: 3.70 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VerticalPagerContext = require(Moments.Components.VerticalPager.VerticalPagerContext)

require(Moments.Components.Feed.FeedTypes)

local GameGetPlayabilityStore = require(Parent.DataHydration.GameGetPlayabilityStore)
local isVideoEligibleForPlayability = require(Parent.VideoUtils).isVideoEligibleForPlayability
local useSignalState = SignalsReact.useSignalState
local useVerticalPager = VerticalPagerContext.useVerticalPager
local u35 = {}
u35.data = Signals.createComputed(function() -- Line: 35
    return nil
end)
u35.status = Signals.createComputed(function() -- Line: 38
    return "Ready"
end)

return function(a1)
    -- Line: 43
    -- upvalues: useVerticalPager (val), GameGetPlayabilityStore (val), React (val), u35 (val), useSignalState (val)
    -- upvalues: isVideoEligibleForPlayability (val)
    -- types: a1: table
    local u2 = useVerticalPager()
    local u5 = GameGetPlayabilityStore(false)
    local u9 = tostring(a1.universeId or 0)
    local u15 = false

    if a1.universeId ~= nil then
        u15 = 0 < a1.universeId
    end

    local u19 = React.useRef(false)
    local v1 = {u15, u5, u9}
    local v2 = React.useMemo(
        function() -- Line: 50; upvalues: u15 (val), u35 (upval), u5 (val), u9 (val)
            if not u15 then
                return u35
            end

            return (u5.getAndFetchPlayability(u9))
        end,
        v1
    )
    local v3 = useSignalState(v2.data)
    v1 = useSignalState(v2.status)
    local v4 = isVideoEligibleForPlayability(v1 == "Ready", v3)
    local u50 = if not u15 then
        "Ineligible"
    else
        if v1 ~= "Failed" then
            if v1 == "Ready" then if not v4 then "Ineligible" else "Eligible" else "Loading"
        else
            "Ineligible"
    local useEffect = React.useEffect
    local v5 = {u2, a1.momentId, u50}

    useEffect(
        function() -- Line: 71; upvalues: u50 (ref), u19 (val), u2 (val), a1 (val)
            if u50 == "Ineligible" and not u19.current then
                for i, j in u2.store.getItems(false) do
                    if j.kind == "moment" and j.moment.momentId == a1.momentId then
                        u19.current = true
                        u2.removeItem(i)

                        return
                    end
                end
            end
        end,
        v5
    )

    return {status = u50}
end