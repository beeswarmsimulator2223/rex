-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.openProfileFramesSubscriptionUpsell
-- Decompile time: 1.59 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local AmpUpsell = require(Parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local PurchaseClientSessionIdType = RobloxSubscriptionPurchaseApp.PurchaseClientSessionIdType
local ProfileFrameAmpConstants = require(AvatarExperienceProfilePictureEditor.Common.ProfileFrameAmpConstants)

return function(a1)
    -- Line: 24
    -- upvalues: SurfaceName (val), SurfaceContext (val), PurchaseClientSessionIdType (val)
    -- upvalues: OpenAmpWizardContainer (val), ProfileFrameAmpConstants (val), AccessResponseEnum (val)
    -- types: a1: table
    local dispatch = a1.dispatch
    local onGranted = a1.onGranted
    local onDenied = a1.onDenied
    local purchaseFlowUuid = a1.purchaseFlowUuid
    local v1 = {
        purchaseUIOptions = {showBackButton = false},
        surfaceName = SurfaceName.ProfileFramesUpsell,
        surfaceContext = SurfaceContext.InApp,
    }
    v1.analyticsContext = if not purchaseFlowUuid or purchaseFlowUuid == "" then
        nil
    else
        {
            clientSessionId = {
                clientSessionIdType = PurchaseClientSessionIdType.PurchaseFlowUUID,
                clientSessionId = purchaseFlowUuid,
            },
        }

    dispatch(
        OpenAmpWizardContainer(
            ProfileFrameAmpConstants.FEATURE_NAME,
            function(a1, a2) -- Line: 46; upvalues: AccessResponseEnum (upval), onGranted (val), onDenied (val)
                if a1 ~= AccessResponseEnum.Granted then
                    if onDenied then
                        onDenied()
                    end

                    return
                end

                if not onGranted then
                    return
                end

                onGranted()
            end,
            v1,
            ProfileFrameAmpConstants.ENTRY_POINT_EVENT_CTX,
            nil,
            ProfileFrameAmpConstants.NAME_SPACE
        )
    )
end