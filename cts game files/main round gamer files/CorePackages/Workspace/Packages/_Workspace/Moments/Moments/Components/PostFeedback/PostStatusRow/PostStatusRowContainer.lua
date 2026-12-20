-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostFeedback.PostStatusRow.PostStatusRowContainer
-- Decompile time: 1.00 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local PostStatusRowView = require(script.Parent.PostStatusRowView)
local usePostStatusRowViewModel = require(script.Parent.usePostStatusRowViewModel)

return function(a1) -- Line: 12; upvalues: usePostStatusRowViewModel (val), React (val), PostStatusRowView (val)
    local v1 = usePostStatusRowViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(PostStatusRowView, v1)
end