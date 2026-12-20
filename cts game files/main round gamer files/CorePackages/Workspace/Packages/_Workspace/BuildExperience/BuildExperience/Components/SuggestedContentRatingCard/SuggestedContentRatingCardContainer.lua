-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SuggestedContentRatingCard.SuggestedContentRatingCardContainer
-- Decompile time: 1.50 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local SuggestedContentRatingCardView = require(script.Parent.SuggestedContentRatingCardView)
local useSuggestedContentRatingCardViewModel = require(script.Parent.useSuggestedContentRatingCardViewModel)

return function(a1)
    -- Line: 14
    -- upvalues: useSuggestedContentRatingCardViewModel (val), React (val), SuggestedContentRatingCardView (val)
    -- types: a1: table
    local v1 = useSuggestedContentRatingCardViewModel(a1.universeId)

    if v1.displayName == nil then
        return nil
    end

    return React.createElement(
        SuggestedContentRatingCardView,
        {
            displayName = v1.displayName,
            isAccepting = v1.isAccepting,
            onAccept = v1.onAccept,
            layoutOrder = a1.layoutOrder,
        }
    )
end