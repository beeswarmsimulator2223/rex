-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.SuccessModal.AccountUpgradeDialogActions
-- Decompile time: 2.68 ms

local Parent = script:FindFirstAncestor("AccountUpgrade").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonGroup = Foundation.ButtonGroup
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation

return function(a1) -- Line: 30; upvalues: React (val), ButtonGroup (val), Orientation (val); types: a1: table
    local v1 = {}

    for i, j in a1.buttons do
        table.insert(
            v1,
            {
                text = j.text,
                variant = j.variant,
                onActivated = j.onActivated,
                isDisabled = j.isDisabled,
                isLoading = j.isLoading,
            }
        )
    end

    return React.createElement(
        ButtonGroup,
        {
            buttons = v1,
            orientation = Orientation.Vertical,
            LayoutOrder = a1.LayoutOrder or 3,
            testId = a1.testId or "account-upgrade-dialog-actions",
        }
    )
end