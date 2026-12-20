-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialExperienceJoin.SocialExperienceJoin.Components.PurchaseExperienceModal.PurchaseExperienceModal
-- Decompile time: 2.28 ms

local SocialExperienceJoin = script:FindFirstAncestor("SocialExperienceJoin")
local Parent = SocialExperienceJoin.Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local UIBlox = require(Parent.UIBlox)
local useLocalization = Localization.Hooks.useLocalization
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local TextKeys = require(SocialExperienceJoin.Common.TextKeys)

return function(a1)
    -- Line: 22
    -- upvalues: useLocalization (val), TextKeys (val), React (val), InteractiveAlert (val), ButtonType (val)
    -- types: a1: table
    local v1 = useLocalization({
        titleText = TextKeys.PurchaseExperienceModalTitle,
        bodyText = {
            TextKeys.PurchaseExperienceModalBody,
            gameName = a1.experienceName,
            X = a1.price,
        },
        confirmButtonText = TextKeys.Unlock,
        cancelButtonText = TextKeys.Cancel,
        successToastTitle = TextKeys.SuccessPurchaseToastTitle,
        successToastMessage = {
            TextKeys.SuccessPurchaseToastMessage,
            gameName = a1.experienceName,
            price = a1.price,
        },
    })
    return React.createElement(
        InteractiveAlert,
        {
            screenSize = a1.screenSize,
            title = v1.titleText,
            bodyText = v1.bodyText,
            buttonStackInfo = {
                buttons = {
                    {
                        props = {text = v1.cancelButtonText, onActivated = a1.cancelPurchase},
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {text = v1.confirmButtonText, onActivated = a1.purchaseExperience},
                    },
                },
            },
        }
    )
end