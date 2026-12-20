-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Share.useShareMoment
-- Decompile time: 3.46 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)

require(Parent.MomentsTypes)

local FeedContext = require(Moments.Components.Feed.FeedContext)
local SignalActionType = require(Moments.Enums.SignalActionType)
local MomentContext = require(Moments.Components.Feed.Items.Moment.MomentContext)
local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)
local shareMoment = require(script.Parent.shareMoment)
local useLocalization = Localization.Hooks.useLocalization
local u42 = {
    shareLinkTitle = "Feature.Moments.Label.ShareLinkTitle",
    linkCopied = "Feature.Moments.Label.LinkCopied",
    linkCopyFailed = "Feature.Moments.Label.LinkCopyFailed",
}

return function(a1)
    -- Line: 32
    -- upvalues: MomentContext (val), React (val), FeedContext (val), useLocalization (val), u42 (val)
    -- upvalues: makeRecommendationAttribution (val), SignalActionType (val), shareMoment (val)
    local u3 = MomentContext.useMoment()
    local momentId = u3.momentId
    local u9 = React.useContext(FeedContext.FeedContext)
    local u12 = useLocalization(u42)
    local useCallback = React.useCallback
    local v1 = {momentId, a1, u9, u12, u3.store}

    return {
        onShareActivated = useCallback(
            function()
                -- Line: 40
                -- upvalues: makeRecommendationAttribution (upval), a1 (val), u3 (val), u9 (val)
                -- upvalues: SignalActionType (upval), shareMoment (upval), momentId (val), u12 (val)
                local u14 = makeRecommendationAttribution(if not a1 then nil else a1.recommendationMetadata, nil, u3.store.getData(false).contentType)
                local v1 = nil

                if u14 and u9 then
                    function v1(a1)
                        -- Line: 53
                        -- upvalues: u9 (upval), SignalActionType (upval), u14 (val)
                        -- types: a1: table
                        return u9.logAction(SignalActionType.Share, u14, a1)
                    end
                end

                local v2 = shareMoment
                local v3 = {momentId = momentId}
                v3.feedItemId = if not a1 then
                    nil
                else
                    if not a1.recommendationMetadata then
                        nil
                    else
                        a1.recommendationMetadata.feedItemId
                v3.feedSessionId = if not a1 then
                    nil
                else
                    if not a1.recommendationMetadata then
                        nil
                    else
                        a1.recommendationMetadata.tracingId
                v3.description = if not a1 then
                    nil
                else
                    if not a1.metadata then nil else a1.metadata.description
                v3.logAction = v1
                v3.strings = {
                    linkPreviewTitle = u12.shareLinkTitle,
                    linkCopied = u12.linkCopied,
                    linkCopyFailed = u12.linkCopyFailed,
                }

                v2(v3)
            end,
            v1
        ),
    }
end