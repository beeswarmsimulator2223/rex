-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MusicPicker.MusicPicker.Components.MusicPickerRow
-- Decompile time: 4.83 ms

local MusicPicker = script:FindFirstAncestor("MusicPicker")
local Parent = MusicPicker.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Image = Foundation.Image
local IconButton = Foundation.IconButton
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local getRbxThumb = Foundation.Utility.getRbxThumb
local useAssetFetchStatus = RoactUtils.Hooks.useAssetFetchStatus
local MusicPickerContext = require(MusicPicker.Context.MusicPickerContext)

require(MusicPicker.Types.MusicPickerTypes)

local PlayLarge = BuilderIcons.Icon.PlayLarge
local PauseLarge = BuilderIcons.Icon.PauseLarge
local Bookmark = BuilderIcons.Icon.Bookmark

return function(a1)
    -- Line: 43
    -- upvalues: React (val), MusicPickerContext (val), getRbxThumb (val), Foundation (val), useAssetFetchStatus (val)
    -- upvalues: View (val), Image (val), Skeleton (val), Radius (val), Text (val), IconButton (val), PauseLarge (val)
    -- upvalues: PlayLarge (val), Bookmark (val), BuilderIcons (val)
    -- types: a1: table
    local v1
    local item = a1.item
    local u5 = React.useContext(MusicPickerContext)
    local v2 = u5.previewingId == item.id
    local v3 = u5.savedIds[item.id] == true
    local v4 = getRbxThumb(Foundation.Enums.ThumbnailType.Asset, item.thumbnailAssetId)
    local v5 = (useAssetFetchStatus(v4)) == Enum.AssetFetchStatus.Success
    local useCallback = React.useCallback
    local v6 = {a1.onSelect, item.id}
    local v7 = useCallback(
        function() -- Line: 53; upvalues: a1 (val), item (val)
            a1.onSelect(item.id)
        end,
        v6
    )
    local useCallback_2 = React.useCallback
    local v8 = {u5.togglePreview, item.id}
    local v9 = useCallback_2(
        function() -- Line: 57; upvalues: u5 (val), item (val)
            u5.togglePreview(item.id)
        end,
        v8
    )
    local useCallback_3 = React.useCallback
    local v10 = {u5.toggleSaved, item.id}
    v6 = useCallback_3(
        function() -- Line: 61; upvalues: u5 (val), item (val)
            u5.toggleSaved(item.id)
        end,
        v10
    )
    local createElement = React.createElement
    local v11 = {
        tag = "row align-x-left align-y-center gap-medium size-full-0 auto-y padding-x-xsmall padding-y-small radius-medium",
        LayoutOrder = a1.layoutOrder,
        onActivated = v7,
    }
    local v12 = {
        Thumbnail = React.createElement(
            Image,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                tag = "position-center-center anchor-center-center size-1200",
                cornerRadius = UDim.new(0, 8),
                Image = v4,
                ScaleType = Enum.ScaleType.Fit,
            },
            {
                Skeleton = if v5 then
                    nil
                else
                    React.createElement(
                        Skeleton,
                        {radius = Radius.Medium, Size = UDim2.fromScale(1, 1)}
                    ),
            }
        ),
        MusicInfo = React.createElement(
            View,
            {LayoutOrder = 2, tag = "col shrink gap-xxsmall size-full-0 auto-y"},
            {
                Title = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-title-medium text-align-x-left text-align-y-top text-truncate-end content-emphasis",
                        Text = item.title or "",
                    }
                ),
                Artist = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-small text-align-x-left text-align-y-top text-truncate-end content-neutral",
                        Text = item.artist or "",
                    }
                ),
            }
        ),
    }
    local createElement_7 = React.createElement
    local v13 = {}
    local createElement_8 = React.createElement
    local v14 = {
        isCircular = true,
        LayoutOrder = 1,
        icon = if not v2 then PlayLarge else PauseLarge,
        onActivated = v9,
        size = Foundation.Enums.IconSize.Small,
        variant = Foundation.Enums.ButtonVariant.Standard,
    }
    v13.PreviewButton = createElement_8(IconButton, v14)

    if not u5.showSaveButton then
        v1 = nil
    else
        local createElement_9 = React.createElement
        v14 = {isCircular = true, LayoutOrder = 2}
        local v15 = {name = Bookmark}
        local Filled = if not v3 then
            BuilderIcons.IconVariant.Regular
        else
            BuilderIcons.IconVariant.Filled
        v15.variant = Filled
        v14.icon = v15
        v14.onActivated = v6
        v14.size = Foundation.Enums.IconSize.Small
        v14.variant = Foundation.Enums.ButtonVariant.Utility
        v1 = createElement_9(IconButton, v14)
    end

    v13.SaveButton = v1
    v12.Controls = createElement_7(
        View,
        {LayoutOrder = 3, tag = "row align-x-right align-y-center gap-small auto-xy"},
        v13
    )

    return createElement(View, v11, v12)
end