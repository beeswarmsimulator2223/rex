-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Join.useJoinCtaImpression
-- Decompile time: 3.90 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentsCommon = require(Parent.MomentsCommon)
local VerticalPager = require(Moments.Components.VerticalPager)
local useMomentsSession = require(Moments.Stores.GetMomentsStore.MomentsSessionContext).useMomentsSession
local makeJoinImpressionFields = require(Moments.Analytics.makeJoinImpressionFields)
local MomentImpressionMemory = require(Moments.Components.Feed.Items.Moment.MomentImpressionMemory)
local FFlagMomentsFixOverlayRemountImpressions = require(Moments.Flags.FFlagMomentsFixOverlayRemountImpressions)
local Analytics = MomentsCommon.Analytics
local EventNames = Analytics.EventNames
local useSignalState = SignalsReact.useSignalState
local useVerticalPager = VerticalPager.useVerticalPager
local usePagerItem = VerticalPager.usePagerItem

return function(a1, a2)
    -- Line: 51
    -- upvalues: useVerticalPager (val), usePagerItem (val), useMomentsSession (val), React (val), Signals (val)
    -- upvalues: useSignalState (val), FFlagMomentsFixOverlayRemountImpressions (val), MomentImpressionMemory (val)
    -- upvalues: makeJoinImpressionFields (val), Analytics (val), EventNames (val)
    -- types: a1: boolean, a2: boolean
    local u3 = useVerticalPager()
    local v1 = usePagerItem()
    local u7 = useMomentsSession()
    local item = v1.item
    local v2 = {u3, item}
    local u18 = useSignalState(
        (React.useMemo(
            function() -- Line: 58; upvalues: Signals (upval), item (val), u3 (val)
                return Signals.createComputed(function(a1) -- Line: 59; upvalues: item (upval), u3 (upval)
                    if item == nil then
                        return false
                    end

                    return (u3.store.getCurrentItem(a1)) == item
                end)
            end,
            v2
        ))
    )
    local joinCta = if not FFlagMomentsFixOverlayRemountImpressions then
        React.useRef(false)
    else
        MomentImpressionMemory.useImpressionRef("joinCta")
    local v3 = {u18, a2, a1, item, u7}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: joinCta (val), u18 (val), a2 (val), a1 (val), item (val), makeJoinImpressionFields (upval)
            -- upvalues: u7 (val), Analytics (upval), EventNames (upval)
            local current = joinCta.current
            joinCta.current = u18

            if a2 and not a1 then
                if u18 and not current then
                    if item ~= nil and item.kind == "moment" then
                        local v1 = makeJoinImpressionFields(item.moment, u7.getSessionSource(false))

                        if v1 ~= nil then
                            Analytics.fireAnalyticsEvent(EventNames.FeedExperienceJoinImpression, v1)
                        end
                    end
                end
            end
        end,
        v3
    )
end