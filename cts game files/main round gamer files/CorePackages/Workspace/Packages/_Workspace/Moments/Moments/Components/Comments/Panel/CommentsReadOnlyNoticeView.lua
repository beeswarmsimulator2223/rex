-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.Panel.CommentsReadOnlyNoticeView
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization
local u17 = {readOnly = "Feature.Moments.Label.CommentsReadOnly"}

return function() -- Line: 14; upvalues: useLocalization (val), u17 (val), React (val), Foundation (val)
    return React.createElement(
        Foundation.Text,
        {
            tag = "auto-xy text-body-small content-muted",
            testId = "moments-comments-read-only",
            Text = (useLocalization(u17)).readOnly,
        }
    )
end