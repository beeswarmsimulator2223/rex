-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadLobby.SquadLobbyJoinDialog.SquadLobbyJoinDialogView
-- Decompile time: 6.53 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Constants = require(Squads.Common.Constants)
local Dialog = Foundation.Dialog
local AvatarSize = Foundation.Enums.AvatarSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 40
    -- upvalues: useTokens (val), DialogSize (val), React (val), Dialog (val), Foundation (val), ButtonVariant (val)
    -- upvalues: Constants (val), AvatarSize (val), Orientation (val)
    -- types: a1: table
    local v1 = useTokens()
    local Medium = if not a1.isWideMode then DialogSize.Small else DialogSize.Medium
    local v2 = if not a1.gameImage then
        nil
    else
        React.createElement(
            Dialog.HeroMedia,
            {
                aspectRatio = 1.7777777777777777,
                media = a1.gameImage,
                scaleType = Enum.ScaleType.Crop,
            }
        )
    local XLarge = if Medium ~= DialogSize.Medium then
        v1.Padding.Large
    else
        v1.Padding.XLarge
    local Medium_2 = v1.Padding.Medium
    local v3 = if not v2 or not a1.rating then
        nil
    else
        React.createElement(
            Foundation.View,
            {tag = "size-full-0 auto-y", LayoutOrder = 1},
            {
                Media = React.createElement(
                    Foundation.View,
                    {tag = "col size-full-0 auto-y"},
                    v2
                ),
                Rating = React.createElement(
                    Foundation.View,
                    {
                        tag = "anchor-bottom-right auto-xy",
                        ZIndex = 2,
                        Position = UDim2.new(1, XLarge - Medium_2, 1, -Medium_2),
                        testId = ("%*--rating"):format(a1.testId),
                    },
                    a1.rating
                ),
            }
        )
    local v4 = {text = a1.joinText, variant = ButtonVariant.Emphasis, onActivated = a1.onJoin}
    local createElement_4 = React.createElement
    local OverlayProvider = Foundation.OverlayProvider
    local v5 = {DisplayOrder = Constants.SQUAD_LOBBY_MODAL_DISPLAY_ORDER}
    local v6 = {}
    local createElement_5 = React.createElement
    local Root = Dialog.Root
    local v7 = {ref = a1.dialogRef, size = Medium}
    v7.disablePortal = if a1.disablePortal == nil then false else a1.disablePortal
    v7.hasBackdrop = if a1.hasBackdrop == nil then true else a1.hasBackdrop
    v7.onClose = a1.onClose
    v7.testId = a1.testId
    local v8 = {HeroMedia = v3 or v2}
    v8.Content = React.createElement(
        Dialog.Content,
        {LayoutOrder = 2},
        {
            Details = React.createElement(
                Foundation.View,
                {tag = "col gap-medium size-full-0 auto-y"},
                {
                    PlayerRow = React.createElement(
                        Foundation.View,
                        {tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = 1},
                        {
                            Avatar = React.createElement(
                                Foundation.Avatar,
                                {
                                    LayoutOrder = 1,
                                    userId = a1.userId,
                                    size = AvatarSize.Medium,
                                    testId = ("%*--avatar"):format(a1.testId),
                                }
                            ),
                            TextColumn = React.createElement(
                                Foundation.View,
                                {tag = "col shrink gap-xxsmall size-full-0 auto-y", LayoutOrder = 2},
                                {
                                    PlayerName = if not a1.playerName then
                                        nil
                                    else
                                        React.createElement(
                                            Foundation.Text,
                                            {
                                                tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
                                                LayoutOrder = 1,
                                                Text = a1.playerName,
                                                testId = ("%*--player-name"):format(a1.testId),
                                            }
                                        ),
                                    PlayingRow = React.createElement(
                                        Foundation.View,
                                        {
                                            tag = "row align-y-center gap-xsmall size-full-0 auto-y",
                                            LayoutOrder = 2,
                                        },
                                        {
                                            IsPlaying = React.createElement(
                                                Foundation.Text,
                                                {tag = "auto-xy text-body-medium text-no-wrap content-default", LayoutOrder = 1, Text = a1.isPlayingText}
                                            ),
                                            ExperienceName = React.createElement(
                                                Foundation.Text,
                                                {tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis", LayoutOrder = 2, Text = a1.experienceName, testId = ("%*--experience-name"):format(a1.testId)}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local createElement_15 = React.createElement
    local Actions = Dialog.Actions
    local v9 = {LayoutOrder = 3, orientation = Orientation.Vertical}
    v9.actions = if not a1.viewProfileText or not a1.onViewProfile then
        {v4}
    else
        {
            v4,
            {
                text = a1.viewProfileText,
                variant = ButtonVariant.Standard,
                onActivated = a1.onViewProfile,
            },
        }
    v8.Actions = createElement_15(Actions, v9)
    v6.Dialog = createElement_5(Root, v7, v8)

    return createElement_4(OverlayProvider, v5, v6)
end