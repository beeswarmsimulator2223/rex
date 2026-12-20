-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusCard.PostStatusCardContainer
-- Decompile time: 1.36 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local PostStatusCardView = require(script.Parent.PostStatusCardView)
local usePostStatusCardViewModel = require(script.Parent.usePostStatusCardViewModel)
local useHidePostStatusToast = require(Moments.Components.PostFeedback.PostStatusToast.useHidePostStatusToast)
local FFlagMomentsHidePostStatusToast = SharedFlags.FFlagMomentsHidePostStatusToast

return function()
    -- Line: 14
    -- upvalues: FFlagMomentsHidePostStatusToast (val), useHidePostStatusToast (val), usePostStatusCardViewModel (val)
    -- upvalues: React (val), PostStatusCardView (val)
    if FFlagMomentsHidePostStatusToast then
        useHidePostStatusToast()
    end

    local v1 = usePostStatusCardViewModel()

    if v1 == nil then
        return nil
    end

    return React.createElement(PostStatusCardView, v1)
end