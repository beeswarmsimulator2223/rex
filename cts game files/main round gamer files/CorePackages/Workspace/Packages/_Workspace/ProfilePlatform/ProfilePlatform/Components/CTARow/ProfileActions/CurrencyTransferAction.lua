-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.CurrencyTransferAction
-- Decompile time: 4.01 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SharedFlags = require(Parent.SharedFlags)
local Enums_2 = require(Parent.CurrencyTransfers).Enums
local TransferDirection = Enums_2.TransferDirection
local TransferOrigination = Enums_2.TransferOrigination
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformEnableCurrencyTransfer = SharedFlags.FFlagProfilePlatformEnableCurrencyTransfer
local v1 = {}
local CurrencyTransfer = Enums.ProfileActions.CurrencyTransfer
v1[CurrencyTransfer] = if not FFlagProfilePlatformEnableCurrencyTransfer then
    nil
else
    function(a1)
        -- Line: 18
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), TransferDirection (val)
        -- upvalues: TransferOrigination (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.CurrencyTransfer]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 22
            -- upvalues: a1 (val), Enums (upval), EventNames (upval), TransferDirection (upval)
            -- upvalues: TransferOrigination (upval)
            if a1.buttonSurface ~= Enums.ButtonSurface.ContextualMenu then
                a1.analytics.fireAnalyticsEvent(
                    EventNames.CTAButtonCurrencyTransfer,
                    {buttonSurface = a1.buttonSurface}
                )
            else
                a1.analytics.fireAnalyticsEvent(
                    EventNames.ContextualMenuButtonCurrencyTransfer,
                    {buttonSurface = a1.buttonSurface}
                )
            end

            local navigateTo = a1.navigateTo and a1.navigateTo.navigateToTransfer

            if navigateTo then
                navigateTo({
                    recipientUserId = a1.profileId,
                    direction = TransferDirection.Send,
                    transferOrigination = TransferOrigination.Profile,
                })
            end
        end

        v1.onActivated = v2

        return v1
    end

return v1