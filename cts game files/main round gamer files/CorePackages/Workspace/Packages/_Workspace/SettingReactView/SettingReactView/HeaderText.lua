-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SettingReactView.SettingReactView.HeaderText
-- Decompile time: 1.96 ms

local Parent = script.Parent.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text

return React.memo(function(a1) -- Line: 15; upvalues: React (val), Text (val); types: a1: table
    return React.createElement(
        Text,
        {
            tag = "auto-xy content-emphasis text-heading-small",
            testId = "settings-header-text",
            Text = a1.text,
        }
    )
end)