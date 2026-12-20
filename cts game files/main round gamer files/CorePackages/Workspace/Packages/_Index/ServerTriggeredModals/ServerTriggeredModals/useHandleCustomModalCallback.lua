-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.useHandleCustomModalCallback
-- Decompile time: 2.45 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local SocialUpsell = require(Parent.SocialUpsell)
local CustomModalType = require(ServerTriggeredModals.CustomModalType)
local reportModalImpression = require(ServerTriggeredModals.reportModalImpression)
local sendModalImpressionEvent = (require(Parent.ServerTriggeredModalImpressions)).sendModalImpressionEvent
local SocialUpsellType = SocialUpsell.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local UpsellComponent = SocialUpsell.Analytics.Enum.UpsellComponent
local useSocialUpsellOverlayController = SocialUpsell.Hooks.useSocialUpsellOverlayController

return function(a1, a2)
    -- Line: 16
    -- upvalues: useSocialUpsellOverlayController (val), React (val), CustomModalType (val), SocialUpsellType (val)
    -- upvalues: UpsellEntrySurfaceType (val), UpsellComponent (val), reportModalImpression (val)
    -- upvalues: sendModalImpressionEvent (val)
    local u4 = useSocialUpsellOverlayController(false)
    return React.useCallback(
        function(a1)
            -- Line: 19
            -- upvalues: CustomModalType (upval), u4 (val), SocialUpsellType (upval), UpsellEntrySurfaceType (upval)
            -- upvalues: UpsellComponent (upval), reportModalImpression (upval), a2 (val)
            -- upvalues: sendModalImpressionEvent (upval)
            if a1.modalType == CustomModalType.SocialFaceAgeEstimationUpsell then
                u4.openSocialOverlay(
                    SocialUpsellType.FacialAgeEstimation,
                    {
                        upsellEntrySurface = UpsellEntrySurfaceType.Homepage,
                        upsellEntryComponent = UpsellComponent.Modal,
                        onMounted = function()
                            -- Line: 24
                            -- upvalues: reportModalImpression (upval), a2 (upval), a1 (val)
                            -- upvalues: sendModalImpressionEvent (upval)
                            reportModalImpression(a2, a1.modalId, a1.modalType)
                            sendModalImpressionEvent(a1.modalId, a1.modalType)
                        end,
                    }
                )
            end
        end,
        {a2, a1, u4.openSocialOverlay}
    )
end