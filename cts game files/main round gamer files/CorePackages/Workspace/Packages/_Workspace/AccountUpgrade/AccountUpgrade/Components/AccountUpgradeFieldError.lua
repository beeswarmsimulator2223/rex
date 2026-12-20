-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.AccountUpgradeFieldError
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local React = require(Parent.React)
local Text = (require(Parent.Foundation)).Text

return function(a1) -- Line: 15; upvalues: React (val), Text (val); types: a1: table
    if a1.text ~= nil and a1.text ~= "" then
        return React.createElement(
            Text,
            {
                tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-system-alert",
                Text = a1.text,
                LayoutOrder = a1.LayoutOrder,
                testId = a1.testId,
            }
        )
    end

    return nil
end