-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.CommentsListRowContext
-- Decompile time: 0.95 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.Foundation)
require(Parent.MomentsTypes)

local React = require(Parent.React)
local u17 = React.createContext(nil)

return {
    CommentsListRowContext = u17,
    useCommentsListRow = function() -- Line: 35; upvalues: React (val), u17 (val)
        local v1 = React.useContext(u17)
        assert(v1 ~= nil, "Comments list rows must render inside CommentsListRowContext")

        return v1
    end,
}