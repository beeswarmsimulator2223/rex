-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.toMomentAssetCardProps
-- Decompile time: 2.68 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)

require(Parent.React)

local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local MomentDetailsStatus = require(script.Parent.MomentDetailsStatus)
require(script.Parent.MomentShareCardView)

local IconName = Foundation.Enums.IconName
local Status = AssetCardTypes.Status
local u37 = {}
u37[MomentDetailsStatus.Loading] = Status.Loading
u37[MomentDetailsStatus.Ready] = Status.Ready
u37[MomentDetailsStatus.Unavailable] = Status.Error
u37[MomentDetailsStatus.Locked] = Status.Error
u37[MomentDetailsStatus.Error] = Status.Error

return function(a1, a2)
    -- Line: 34
    -- upvalues: u37 (val), Status (val), MomentDetailsStatus (val), IconName (val)
    -- types: a2: table
    local Loading = u37[a1.status] or Status.Loading
    return {
        status = Loading,
        errorText = if Loading == Status.Error then
            if a1.status ~= MomentDetailsStatus.Error then
                a2.unavailableText
            else
                a2.errorText
        else
            nil,
        groupShape = a2.groupShape,
        mediaRef = a2.mediaRef,
        media = {
            aspectRatio = 1,
            image = if not a1.hasMedia then nil else a1.posterContent,
            isLoading = not a1.isPosterLoaded,
            overlayIcon = if not a1.isVideo then nil else IconName.PlayLarge,
            onActivated = a1.onActivated,
            isSelectable = a1.selectable,
        },
        footer = {
            titleText = a1.username,
            isTitleLoading = a1.isUsernameLoading,
            subtitleText = a1.metadataText,
            subtitleIcon = if not a2.showMomentsGlyph then nil else IconName.Moments,
            isSubtitleLoading = a1.isMetadataLoading,
            onActivated = a1.onActivated,
        },
    }
end