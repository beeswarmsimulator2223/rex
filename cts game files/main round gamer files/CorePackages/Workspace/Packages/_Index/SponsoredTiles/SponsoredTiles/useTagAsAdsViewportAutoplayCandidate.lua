-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.useTagAsAdsViewportAutoplayCandidate
-- Decompile time: 1.45 ms

local CollectionService = game:GetService("CollectionService")
local Parent = script:FindFirstAncestor("SponsoredTiles").Parent
local React = require(Parent.React)
local VideoEndReason = require(Parent.VideoUtils).AnalyticsEnums.VideoEndReason
local AdsViewportAutoplayCandidateTag = require(script.Parent.AdsViewportAutoplayCandidateTag)

return function(a1, a2)
    -- Line: 14
    -- upvalues: React (val), CollectionService (val), AdsViewportAutoplayCandidateTag (val), VideoEndReason (val)
    -- types: a1: table
    local v1 = {a2, a1}
    React.useEffect(
        function()
            -- Line: 18
            -- upvalues: a2 (val), a1 (val), CollectionService (upval), AdsViewportAutoplayCandidateTag (upval)
            -- upvalues: VideoEndReason (upval)
            if not a2 then
                return
            end

            local current = a1.current

            if not current then
                return
            end

            CollectionService:AddTag(current, AdsViewportAutoplayCandidateTag)
            a2:onAdsCandidateRegistered(current)

            return function()
                -- Line: 31
                -- upvalues: CollectionService (upval), current (val), AdsViewportAutoplayCandidateTag (upval)
                -- upvalues: a2 (upval), VideoEndReason (upval)
                CollectionService:RemoveTag(current, AdsViewportAutoplayCandidateTag)
                a2:resetIfActiveInstance(current, VideoEndReason.Unmounted)
            end
        end,
        v1
    )
end