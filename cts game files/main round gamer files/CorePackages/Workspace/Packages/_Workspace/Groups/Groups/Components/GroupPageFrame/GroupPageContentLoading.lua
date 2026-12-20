-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupPageFrame.GroupPageContentLoading
-- Decompile time: 0.78 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

return React.memo(function() -- Line: 11; upvalues: React (val), Foundation (val)
    return React.createElement(
        Foundation.View,
        {
            tag = "col align-x-center align-y-center",
            testId = "GroupPageFrame.ContentLoading",
            Size = UDim2.new(1, 0, 0, 240),
        },
        {Spinner = React.createElement(Foundation.Loading)}
    )
end)