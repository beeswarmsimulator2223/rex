-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.InExperience.AccountUpgradePromptApp
-- Decompile time: 8.42 ms

local Players = game:GetService("Players")
local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local Parent = AccountUpgrade.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local InExperienceProviderContainer = require(Parent.InExperienceContainer).InExperienceProviderContainer

require(AccountUpgrade.AccountUpgradeFlow)

local AccountUpgradeContainer = require(AccountUpgrade.Components.AccountUpgradeContainer)
local AccountUpgradeSuccessView = require(AccountUpgrade.SuccessModal.AccountUpgradeSuccessView)
local respawnIntoExperience = require(script.Parent.respawnIntoExperience)
local resolveSuccessIdentity = require(script.Parent.resolveSuccessIdentity)
local FStringAccountUpgradeLinkedAccountType = require(AccountUpgrade.Flags.FStringAccountUpgradeLinkedAccountType)

return function(a1)
    -- Line: 35
    -- upvalues: React (val), Players (val), respawnIntoExperience (val), resolveSuccessIdentity (val)
    -- upvalues: AccountUpgradeSuccessView (val), FStringAccountUpgradeLinkedAccountType (val)
    -- upvalues: AccountUpgradeContainer (val), CoreScriptsRootProvider (val), Foundation (val)
    -- upvalues: InExperienceProviderContainer (val)
    -- types: a1: table
    local v1, v2 = React.useState(nil)
    local u9, u10 = React.useState(nil)
    local LocalPlayer = Players.LocalPlayer
    local Name = if not LocalPlayer then nil else LocalPlayer.Name
    local onComplete = a1.onComplete
    local v3 = React.useCallback(
        function(a1) -- Line: 45; upvalues: u10 (val); types: a1: table
            if a1.isSuccess then
                u10(a1)
            end
        end,
        {}
    )
    local v4 = {onComplete, u9}
    local u30 = React.useCallback(
        function() -- Line: 51; upvalues: u9 (val), onComplete (val)
            if u9 ~= nil then
                onComplete(u9)
            end
        end,
        v4
    )
    local v5 = {u30}
    local v6 = React.useCallback(
        function() -- Line: 59; upvalues: u30 (val), respawnIntoExperience (upval)
            u30()
            respawnIntoExperience()
        end,
        v5
    )

    if u9 == nil then
        v4 = React.createElement(
            AccountUpgradeContainer,
            {
                hasBackdrop = true,
                flow = a1.flow,
                currentUsername = Name,
                onClose = a1.onDismiss,
                onSignUpComplete = v3,
            }
        )
    else
        v5 = resolveSuccessIdentity(
            u9,
            {
                username = Name,
                displayName = if not LocalPlayer then nil else LocalPlayer.DisplayName,
            }
        )
        v4 = React.createElement(
            AccountUpgradeSuccessView,
            {
                hasBackdrop = true,
                userId = if not LocalPlayer then 0 else LocalPlayer.UserId,
                displayName = v5.displayName,
                username = v5.username,
                didUsernameChange = v5.didUsernameChange,
                linkedAccountType = FStringAccountUpgradeLinkedAccountType,
                onRespawnNow = v6,
                onApplyLater = u30,
                onConfirm = u30,
            }
        )
    end

    return React.createElement(
        CoreScriptsRootProvider,
        {},
        {
            ModalFix = React.createElement(
                "ImageButton",
                {BackgroundTransparency = 1, Modal = true, Size = UDim2.fromOffset(0, 0)}
            ),
            Overlay = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 1),
                    ref = v2,
                }
            ),
            Content = if not v1 then
                nil
            else
                React.createElement(
                    Foundation.OverlayProvider,
                    {gui = v1},
                    {
                        Providers = React.createElement(
                            InExperienceProviderContainer,
                            {},
                            v4
                        ),
                    }
                ),
        }
    )
end