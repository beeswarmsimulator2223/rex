-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.GameCardComponents.GameAssetCard
-- Decompile time: 4.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local AssetCardTypes = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes)
local AssetCardView = require(AppChat.Components.ChatConversation.AssetCardView.AssetCardView)

require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

local IconName = Foundation.Enums.IconName
local Status = AssetCardTypes.Status
local useAbbreviatedNumberLocalization = Localization.Hooks.useAbbreviatedNumberLocalization
local useLocalization = Localization.Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 37
    -- upvalues: useAbbreviatedNumberLocalization (val), useLocalization (val), Status (val), React (val)
    -- upvalues: AssetCardView (val), IconName (val), Foundation (val)
    -- types: a1: table
    local v1 = useAbbreviatedNumberLocalization(a1.gamePlayerCount)
    local v2 = useLocalization({errorText = "Feature.Chat.Label.ContentLoadingFailed"})
    local Error = if not a1.isError then
        if not a1.isLoading then Status.Ready else Status.Loading
    else
        Status.Error
    local v3 = false

    if a1.gameThumbnail ~= nil then
        v3 = a1.gameThumbnail ~= ""
    end

    local createElement = React.createElement
    local v4 = {
        status = Error,
        errorText = v2.errorText,
        groupShape = a1.groupShape,
        mediaRef = a1.mediaRef,
        LayoutOrder = a1.LayoutOrder,
    }
    v4.media = {
        aspectRatio = 1.7777777777777777,
        image = if not v3 then nil else Content.fromUri(a1.gameThumbnail),
        onActivated = a1.onThumbnailActivated,
        isSelectable = a1.onThumbnailActivated ~= nil,
    }
    local v5 = {titleText = a1.gameName, isTitleLoading = a1.isLoading}
    local v6 = {rating = a1.gameRating, playerCount = v1}
    v5.gameStats = v6
    v5.isGameStatsLoading = a1.isLoading
    v5.onActivated = a1.onMetadataActivated

    if not a1.onPlayButtonActivated then
        v6 = nil
    else
        v6 = {
            isSelectable = true,
            icon = if not a1.playButtonLabel then IconName.PlayLarge else nil,
            label = a1.playButtonLabel,
        }
        v6.variant = if not a1.playButtonLabel then
            nil
        else
            Foundation.Enums.ButtonVariant.SubEmphasis
        v6.onActivated = a1.onPlayButtonActivated
    end

    v5.action = v6
    v4.footer = v5

    return createElement(AssetCardView, v4)
end)