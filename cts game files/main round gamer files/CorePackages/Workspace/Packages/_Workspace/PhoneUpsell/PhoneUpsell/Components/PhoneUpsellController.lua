-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.PhoneUpsellController
-- Decompile time: 8.71 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local LocalizationService = game:GetService("LocalizationService")
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local StyleProviderWithDefaultTheme = require(Parent.Style).StyleProviderWithDefaultTheme
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Images = UIBlox.App.ImageSet.Images
local Toast = UIBlox.App.Dialog.Toast
local GetFFlagNotificationModalSetMenuIsOpen = require(Parent.SharedFlags).GetFFlagNotificationModalSetMenuIsOpen
local OpenModal = require(Parent.NotificationModalsManager).OpenModal
local CloseModal = require(Parent.NotificationModalsManager).CloseModal
local InExperienceProviderContainer = require(Parent.InExperienceContainer).InExperienceProviderContainer
local InGameUpsellContainer = require(PhoneUpsell.Components.InGame.InGameUpsellContainer)
local u70 = nil

local function u71(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), useStyle (val), React (val), Toast (val), Images (val)
    return React.createElement(
        React.Fragment,
        {},
        {
            PhoneToast = React.createElement(
                Toast,
                {
                    duration = 3,
                    toastContent = {
                        iconColorStyle = {
                            Transparency = 0,
                            Color = (useStyle()).Tokens.Color.System.Success.Color3,
                        },
                        iconImage = Images["icons/status/success_large"],
                        toastTitle = (useLocalization({titleKey = "Feature.VerificationUpsell.Heading.PhoneNumberVerified"})).titleKey,
                        onDismissed = a1.onDismissed,
                    },
                }
            ),
        }
    )
end

return {
    openPhoneUpsell = function(a1)
        -- Line: 54
        -- upvalues: u70 (ref), ReactRoblox (val), OpenModal (val), InExperienceProviderContainer (val), React (val)
        -- upvalues: InGameUpsellContainer (val), Cryo (val), CloseModal (val), LocalizationProvider (val)
        -- upvalues: Localization (val), LocalizationService (val), StyleProviderWithDefaultTheme (val), u71 (val)
        -- upvalues: GetFFlagNotificationModalSetMenuIsOpen (val)
        if u70 == nil then
            local Folder = Instance.new("Folder")
            Folder.Name = "PhoneUpsellToasts"
            Folder.Parent = game:GetService("CoreGui")
            u70 = ReactRoblox.createRoot(Folder)
        end

        OpenModal(
            "PHONE_UPSELL_KEY",
            InExperienceProviderContainer,
            {
                DisableBackgroundDismiss = true,
                Props = {
                    children = React.createElement(
                        InGameUpsellContainer,
                        Cryo.Dictionary.join(
                            a1,
                            {
                                closeUpsell = function() -- Line: 66; upvalues: CloseModal (upval), a1 (val)
                                    CloseModal("PHONE_UPSELL_KEY")

                                    if a1.closeUpsell then
                                        a1.closeUpsell()
                                    end
                                end,
                                onSuccess = function()
                                    -- Line: 72
                                    -- upvalues: CloseModal (upval), a1 (val), u70 (upval), React (upval)
                                    -- upvalues: LocalizationProvider (upval), Localization (upval)
                                    -- upvalues: LocalizationService (upval), StyleProviderWithDefaultTheme (upval)
                                    -- upvalues: u71 (upval)
                                    CloseModal("PHONE_UPSELL_KEY")

                                    if a1.onSuccessBeforeToast then
                                        a1.onSuccessBeforeToast()
                                    end

                                    u70:render(
                                        (React.createElement(
                                            "ScreenGui",
                                            {
                                                IgnoreGuiInset = true,
                                                ResetOnSpawn = false,
                                                DisplayOrder = 0,
                                                Enabled = true,
                                                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                                            },
                                            {
                                                ContainerFrame = React.createElement(
                                                    "Frame",
                                                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                                                    {LocalizationProvider = React.createElement(
                                                        LocalizationProvider,
                                                        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
                                                        {StyleProvider = React.createElement(
                                                            StyleProviderWithDefaultTheme,
                                                            {},
                                                            {Frame = React.createElement(
                                                                "Frame",
                                                                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                                                                {Toast = React.createElement(
                                                                    u71,
                                                                    {
                                                                        onDismissed = function()
                                                                            -- Line: 97
                                                                            -- upvalues: a1 (upval), u70 (upval)
                                                                            if a1.onSuccess then
                                                                                a1.onSuccess()
                                                                            end

                                                                            u70:unmount()
                                                                        end,
                                                                    },
                                                                    {}
                                                                )}
                                                            )}
                                                        )}
                                                    )}
                                                ),
                                            }
                                        ))
                                    )
                                end,
                            }
                        )
                    ),
                },
                BlockNonCoreUserInput = GetFFlagNotificationModalSetMenuIsOpen(),
            }
        )
    end,
}