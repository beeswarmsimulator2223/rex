-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingToast
-- Decompile time: 2.47 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildContentRating = require(Parent.DataHydration.BuildContentRating)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

return function(a1, a2)
    -- Line: 11
    -- upvalues: useLocalization (val), LocalizationStrings (val), BuildContentRating (val), SignalsReact (val)
    -- upvalues: React (val)
    -- types: a1: number, a2: function
    local v1 = useLocalization({
        error = LocalizationStrings.PUBLISH_SUGGESTED_RATING_ERROR,
        forbidden = LocalizationStrings.PUBLISH_SUGGESTED_RATING_FORBIDDEN,
        stale = LocalizationStrings.PUBLISH_SUGGESTED_RATING_STALE,
    })
    local u14 = BuildContentRating.getBuildContentRatingStore(false)
    local v2 = SignalsReact.useSignalState(u14.getAcceptFailure)
    local u22 = if v2 == nil then
        nil
    else
        if v2.universeId ~= a1 then nil else v1[v2.outcome]
    local v3 = {u22, a2, u14}

    React.useEffect(
        function() -- Line: 23; upvalues: u22 (val), a2 (val), u14 (val)
            if u22 ~= nil then
                a2(u22)
                u14.clearAcceptFailure()
            end
        end,
        v3
    )
end