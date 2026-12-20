-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusBadge.PostStatusBadgeContainer
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local PostStatusBadgeView = require(script.Parent.PostStatusBadgeView)
local usePostStatusBadgeViewModel = require(script.Parent.usePostStatusBadgeViewModel)

return function(a1) -- Line: 12; upvalues: usePostStatusBadgeViewModel (val), React (val), PostStatusBadgeView (val)
    local v1 = usePostStatusBadgeViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(PostStatusBadgeView, v1)
end