-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.AppShell.AccountUpgradeAppShellFlow
-- Decompile time: 2.76 ms

local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)

require(AccountUpgrade.AccountUpgradeFlow)

local AccountUpgradeContainer = require(AccountUpgrade.Components.AccountUpgradeContainer)
require(AccountUpgrade.Components.useAccountUpgradeViewModel)

local isAccountUpgradeErrorUnrecoverable = require(AccountUpgrade.Utils.isAccountUpgradeErrorUnrecoverable)

return function(a1)
    -- Line: 37
    -- upvalues: React (val), isAccountUpgradeErrorUnrecoverable (val), AccountUpgradeContainer (val)
    -- types: a1: table
    local onComplete = a1.onComplete
    local v1 = {onComplete}
    local v2 = React.useCallback(
        function(a1) -- Line: 39; upvalues: onComplete (val); types: a1: table
            if a1.isSuccess then
                onComplete(a1)
            end
        end,
        v1
    )
    local onUnrecoverableFailure = a1.onUnrecoverableFailure

    return React.createElement(
        AccountUpgradeContainer,
        {
            flow = a1.flow,
            currentUsername = a1.currentUsername,
            hasBackdrop = a1.hasBackdrop,
            onClose = a1.onDismiss,
            onSignOut = a1.onSignOut,
            onLegalLinkSelected = a1.onLegalLinkSelected,
            onSignUpComplete = v2,
            onSignUpFailed = React.useCallback(
                function(a1)
                    -- Line: 46
                    -- upvalues: onUnrecoverableFailure (val), isAccountUpgradeErrorUnrecoverable (upval)
                    -- types: a1: number?
                    if onUnrecoverableFailure and isAccountUpgradeErrorUnrecoverable(a1) then
                        onUnrecoverableFailure()
                    end
                end,
                {onUnrecoverableFailure}
            ),
        }
    )
end