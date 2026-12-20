-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InExperienceSideSheetStore.InExperienceSideSheetStore.Constants
-- Decompile time: 0.61 ms

local v1
local Parent = script.Parent.Parent

return {
    SideSheetDisplayOrder = 12,
    WindowBesideSideSheetDisplayOrder = 13,
    GalleryCarouselDisplayOrder = 14,
    GalleryCreationFlowDisplayOrder = 15,
    FriendsChatFrameDisplayOrder = 20,
    FriendsChatDisplayOrder = 30,
    FriendsChatOverlayDisplayOrder = 40,
    PurchasePromptDisplayOrder = v1,
    PurchasePromptTooltipDisplayOrder = (if not require(Parent.SharedFlags.FFlagCapturesGalleryAboveSideSheet) then 14 else 16) + 1,
    IntegrationIds = {People = "people", InviteFriends = "invite_friends", ConnectDropdown = "connect_dropdown"},
}