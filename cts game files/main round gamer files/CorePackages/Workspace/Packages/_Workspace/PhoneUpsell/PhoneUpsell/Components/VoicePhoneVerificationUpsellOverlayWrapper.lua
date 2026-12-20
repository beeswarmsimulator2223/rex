-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.VoicePhoneVerificationUpsellOverlayWrapper
-- Decompile time: 6.90 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking

require(Parent.LuauPolyfill)

local PostUserOptIn = require(Parent.VoiceChat).PostUserOptIn
require(PhoneUpsell.Components.PhoneVerificationUpsellOverlay)

local UpsellContainer = require(PhoneUpsell.Components.UpsellContainer)
local PhoneVerificationStatusOverlay = require(PhoneUpsell.Components.PhoneVerificationStatusOverlay)
local Cryo = require(Parent.Cryo)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Logging = require(Parent.AppCommonLib).Logging
local FFlagFixUpsellVerificationToNavigateToOverlays = require(PhoneUpsell.Flags.FFlagFixUpsellVerificationToNavigateToOverlays)
local GetFFlagDisablePVUpsellDataConsent = require(Parent.SharedFlags).GetFFlagDisablePVUpsellDataConsent
local FFlagHomePhoneVerificationUpsellNewCopy = (require(Parent.SharedFlags)).FFlagHomePhoneVerificationUpsellNewCopy
local u77 = {
    addPhoneTitleKey = "Feature.VerificationUpsell.Action.AddPhoneVoice",
    addPhoneDescriptionKey = "Feature.VerificationUpsell.Description.AddPhoneBodyVoice",
}

function u77.onSuccess() -- Line: 41
end

function u77.closeUpsell() -- Line: 42
end

return function(a1)
    -- Line: 49
    -- upvalues: mergeProps (val), u77 (val), useRoactService (val), RoactNetworking (val), React (val)
    -- upvalues: useAppPolicy (val), ImageSetLabel (val), Images (val), PostUserOptIn (val)
    -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (val), Logging (val), useLocalization (val)
    -- upvalues: UpsellContainer (val), Cryo (val), FFlagHomePhoneVerificationUpsellNewCopy (val)
    -- upvalues: GetFFlagDisablePVUpsellDataConsent (val), PhoneVerificationStatusOverlay (val)
    local u4 = mergeProps(u77, a1)
    local u7 = useRoactService(RoactNetworking)
    local v1, u12 = React.useState(false)
    local v2, u17 = React.useState(false)
    local v3 = useAppPolicy(function(a1) -- Line: 56
        return a1.RequireExplicitVoiceConsent()
    end)
    local v4 = React.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromOffset(40, 40),
            Image = Images["icons/status/success_large"],
        }
    )
    local v5 = useLocalization({
        verifySuccessKey = "Feature.VerificationUpsell.Heading.VoiceChatEnabledMobile",
        voiceErrorKey = "Feature.VerificationUpsell.Heading.VoiceChatError",
    })

    return React.createElement(
        React.Fragment,
        nil,
        {
            PhoneVerificationUpsellOverlay = React.createElement(
                UpsellContainer,
                Cryo.Dictionary.join(
                    u4,
                    {
                        alwaysShowAddPhoneLegalText = true,
                        onSuccess = function()
                            -- Line: 66
                            -- upvalues: PostUserOptIn (upval), u7 (val), u12 (val)
                            -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (upval), u4 (val), u17 (val)
                            -- upvalues: Logging (upval)
                            ((PostUserOptIn(u7, true, false)):andThen(function(a1)
                                -- Line: 68
                                -- upvalues: u12 (upval), FFlagFixUpsellVerificationToNavigateToOverlays (upval)
                                -- upvalues: u4 (upval), u17 (upval), Logging (upval)
                                if a1 then
                                    u12(true)

                                    task.delay(
                                        3,
                                        function()
                                            -- Line: 71
                                            -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (upval)
                                            -- upvalues: u4 (upval)
                                            if FFlagFixUpsellVerificationToNavigateToOverlays then
                                                u4.closeUpsell()
                                                u4.onSuccess()

                                                return
                                            end

                                            u4.onSuccess()
                                            u4.closeUpsell()
                                        end
                                    )

                                    return
                                end

                                u17(true)

                                task.delay(
                                    5,
                                    function()
                                        -- Line: 82
                                        -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (upval), u4 (upval)
                                        if FFlagFixUpsellVerificationToNavigateToOverlays then
                                            u4.closeUpsell()
                                            u4.onSuccess()

                                            return
                                        end

                                        u4.onSuccess()
                                        u4.closeUpsell()
                                    end
                                )

                                Logging.warn("Error getting UserOptIn. " .. tostring(a1))
                            end)):catch(function()
                                -- Line: 94
                                -- upvalues: u17 (upval), FFlagFixUpsellVerificationToNavigateToOverlays (upval)
                                -- upvalues: u4 (upval), Logging (upval)
                                u17(true)

                                task.delay(
                                    5,
                                    function()
                                        -- Line: 96
                                        -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (upval), u4 (upval)
                                        if FFlagFixUpsellVerificationToNavigateToOverlays then
                                            u4.closeUpsell()
                                            u4.onSuccess()

                                            return
                                        end

                                        u4.onSuccess()
                                        u4.closeUpsell()
                                    end
                                )

                                Logging.warn("Exception posting PostUserOptIn")
                            end)
                        end,
                        addPhoneTitleKey = u4.addPhoneTitleKey,
                        addPhoneDescriptionKey = u4.addPhoneDescriptionKey,
                        addPhoneButtonKey = if not FFlagHomePhoneVerificationUpsellNewCopy then
                            "Feature.VerificationUpsell.Action.EnableVoice"
                        else
                            "Feature.AccountSettings.Action.Verify",
                        addPhoneLegalTextKey = if not v3 then
                            if not FFlagHomePhoneVerificationUpsellNewCopy then
                                "Feature.VerificationUpsell.Description.VoiceLegalDisclaimer"
                            else
                                "Feature.VerificationUpsell.Description.VoiceLegalDisclaimer3"
                        else
                            "Feature.VerificationUpsell.Description.VoiceLegalConsent",
                        requireAddPhoneLegalTextCheckbox = v3,
                        disableLegalText = GetFFlagDisablePVUpsellDataConsent(),
                        shouldShowVerificationText = if not FFlagHomePhoneVerificationUpsellNewCopy then nil else true,
                    }
                )
            ),
            SuccessOverlay = v1
                and React.createElement(
                    PhoneVerificationStatusOverlay,
                    {image = v4, text = v5.verifySuccessKey}
                ),
            ErrorOverlay = v2
                and React.createElement(
                    PhoneVerificationStatusOverlay,
                    {image = v4, text = v5.voiceErrorKey}
                ),
        }
    )
end