-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.EditProfileImageFooter
-- Decompile time: 1.47 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

require(AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers)

return function(a1)
    -- Line: 29
    -- upvalues: React (val), Button (val), ButtonVariant (val), InputSize (val), FillBehavior (val), View (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row gap-small size-full-0 auto-y padding-x-xlarge padding-bottom-medium padding-top-medium",
            LayoutOrder = a1.layoutOrder,
        },
        if a1.footerCta == "purchaseEmote" then
            {Purchase = a1.renderRecommendedEmotePurchaseFooter(a1.selectedEmoteId)}
        else
            if a1.footerCta ~= "subscribePlus" then
                {
                    Save = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = a1.localizedSaveLabel,
                            variant = ButtonVariant.Emphasis,
                            size = InputSize.Medium,
                            fillBehavior = FillBehavior.Fill,
                            isLoading = a1.isSaving,
                            isDisabled = a1.isSaving,
                            onActivated = a1.onSave,
                        }
                    ),
                }
            else
                {
                    Subscribe = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            text = a1.localizedSubscribeLabel,
                            variant = ButtonVariant.Emphasis,
                            size = InputSize.Medium,
                            fillBehavior = FillBehavior.Fill,
                            onActivated = function() -- Line: 44; upvalues: a1 (val)
                                a1.onOpenProfileFramesSubscriptionUpsell("footer")
                            end,
                        }
                    ),
                }
    )
end