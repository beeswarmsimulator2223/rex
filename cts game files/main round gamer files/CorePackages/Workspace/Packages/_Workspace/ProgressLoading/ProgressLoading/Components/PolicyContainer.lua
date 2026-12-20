-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Components.PolicyContainer
-- Decompile time: 0.96 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local useLocalization = Localization.Hooks.useLocalization

return function(a1) -- Line: 14; upvalues: useLocalization (val), React (val), Foundation (val); types: a1: table
    return React.createElement(
        Foundation.Text,
        {
            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-center content-system-contrast",
            Position = a1.position,
            Text = (useLocalization({antiAddictionText = "Authentication.Login.WeChat.AntiAddictionText"})).antiAddictionText,
        }
    )
end