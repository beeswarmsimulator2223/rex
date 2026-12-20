-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsBackHeader
-- Decompile time: 1.42 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local MomentsHeaderContainer = require(Moments.Components.MomentsHeader.MomentsHeaderContainer)
local FFlagMomentsCreateAvatarPosts = (require(Parent.SharedFlags)).FFlagMomentsCreateAvatarPosts

return function(a1)
    -- Line: 17
    -- upvalues: React (val), MomentsHeaderContainer (val), FFlagMomentsCreateAvatarPosts (val)
    -- types: a1: table
    return React.createElement(
        MomentsHeaderContainer,
        {
            variant = "back",
            showTopScrim = true,
            layoutOrder = a1.layoutOrder,
            onBack = a1.onBack,
            onCreatePressed = a1.onCreatePressed,
            onCreateAvatarMomentPressed = if not FFlagMomentsCreateAvatarPosts then nil else a1.onCreateAvatarMomentPressed,
            onNavigateToTrending = a1.onNavigateToTrending,
            onNavigateToMyMoments = a1.onNavigateToMyMoments,
        }
    )
end