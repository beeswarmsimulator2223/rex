-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Components.PhoneVerificationUpsellOverlayWrapper
-- Decompile time: 3.58 ms

local PhoneUpsell = script:FindFirstAncestor("PhoneUpsell")
local Parent = PhoneUpsell.Parent
local React = require(Parent.React)

require(PhoneUpsell.Components.PhoneVerificationUpsellOverlay)

local UpsellContainer = require(PhoneUpsell.Components.UpsellContainer)
local PhoneVerificationStatusOverlay = require(PhoneUpsell.Components.PhoneVerificationStatusOverlay)
local Cryo = require(Parent.Cryo)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local mergeProps = require(PhoneUpsell.Utils.mergeProps)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local FFlagFixUpsellVerificationToNavigateToOverlays = require(PhoneUpsell.Flags.FFlagFixUpsellVerificationToNavigateToOverlays)
local u46 = {}

function u46.onSuccess() -- Line: 25
end

function u46.closeUpsell() -- Line: 26
end

return function(a1)
    -- Line: 31
    -- upvalues: mergeProps (val), u46 (val), React (val), ImageSetLabel (val), Images (val)
    -- upvalues: FFlagFixUpsellVerificationToNavigateToOverlays (val), useLocalization (val), UpsellContainer (val)
    -- upvalues: Cryo (val), PhoneVerificationStatusOverlay (val)
    local u4 = mergeProps(u46, a1)
    local v1, u9 = React.useState(false)

    return React.createElement(
        React.Fragment,
        nil,
        {
            PhoneVerificationUpsellOverlay = React.createElement(
                UpsellContainer,
                Cryo.Dictionary.join(
                    u4,
                    {
                        onSuccess = function()
                            -- Line: 42
                            -- upvalues: u9 (val), FFlagFixUpsellVerificationToNavigateToOverlays (upval), u4 (val)
                            u9(true)

                            task.delay(
                                3,
                                function()
                                    -- Line: 44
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
                        end,
                    }
                )
            ),
            SuccessOverlay = v1
                and React.createElement(
                    PhoneVerificationStatusOverlay,
                    {
                        image = React.createElement(
                            ImageSetLabel,
                            {
                                BackgroundTransparency = 1,
                                Size = UDim2.fromOffset(40, 40),
                                Image = Images["icons/status/success_large"],
                            }
                        ),
                        text = (useLocalization({
                            verifySuccessKey = "Feature.VerificationUpsell.Heading.VerifiedSuccessfully.V2",
                        })).verifySuccessKey,
                    }
                ),
        }
    )
end