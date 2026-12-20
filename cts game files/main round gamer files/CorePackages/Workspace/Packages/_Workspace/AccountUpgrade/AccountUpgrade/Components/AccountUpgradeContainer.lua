-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.Components.AccountUpgradeContainer
-- Decompile time: 1.53 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local AccountUpgradeView = require(script.Parent.AccountUpgradeView)
local useAccountUpgradeViewModel = require(script.Parent.useAccountUpgradeViewModel)
local FFlagEnableDesktopSsoSignupDialog = require(AccountUpgrade.Flags.FFlagEnableDesktopSsoSignupDialog)

return function(a1)
    -- Line: 11
    -- upvalues: useAccountUpgradeViewModel (val), FFlagEnableDesktopSsoSignupDialog (val), React (val)
    -- upvalues: AccountUpgradeView (val)
    local v1 = useAccountUpgradeViewModel(a1)

    if FFlagEnableDesktopSsoSignupDialog and a1.isHidden then
        return nil
    end

    return React.createElement(AccountUpgradeView, v1)
end