-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryTile
-- Decompile time: 13.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(script.Parent.LibraryTypes)

local ModelViewport = require(BuildExperience.Components.Library.ModelViewport)
local FFlagBuildExperienceLibraryTilePlayback = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)
local FFlagBuildExperienceLibraryFolderIcon = require(BuildExperience.Flags.FFlagBuildExperienceLibraryFolderIcon)
local Image = Foundation.Image
local Icon = Foundation.Icon
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: Foundation (val), FFlagBuildExperienceLibraryFolderIcon (val), IconName (val), React (val), Image (val)
    -- upvalues: ModelViewport (val), Icon (val), IconSize (val), View (val)
    -- upvalues: FFlagBuildExperienceLibraryTilePlayback (val), IconButton (val), InputSize (val), ButtonVariant (val)
    -- upvalues: Text (val)
    local Large, createElement_3, v1, v2, v3
    local v4 = Foundation.Hooks.useTokens()
    local v5 = Foundation.Hooks.useScaledValue(136)
    local v6 = Foundation.Hooks.useScaledValue(168)
    local v7 = a1.onActivated ~= nil
    local tileKey = a1.tileKey or a1.itemId or a1.displayName
    local folderPreview = if not FFlagBuildExperienceLibraryFolderIcon then
        a1.folderPreview
    else
        if not a1.isFolder then a1.folderPreview else nil
    local isFolder = a1.isFolder and folderPreview == nil
    local model = if folderPreview == nil then a1.model else folderPreview.model
    local image = if folderPreview == nil then a1.thumbnail else folderPreview.image
    local Folder = if not isFolder then
        if a1.itemKind ~= "Sound" then
            if a1.itemKind ~= "Image" then IconName.TwoStackedSquares else IconName.Image
        else
            IconName.Speaker
    else
        IconName.Folder

    if a1.itemKind ~= "Image" then
        if model == nil then
            createElement_3 = React.createElement
            v2 = {name = Folder}
            Large = if isFolder then
                v4.Size.Size_900
            else
                if a1.itemKind ~= "Sound" then IconSize.Large else v4.Size.Size_900
            v2.size = Large
            v2.style = v4.Color.Content.Default
            v2.testId = ("Library.Tile.%*.Icon"):format(tileKey)
            v1 = createElement_3(Icon, v2)
        else
            v1 = React.createElement(
                ModelViewport,
                {
                    backgroundTransparency = 1,
                    isInteractive = false,
                    model = model,
                    unavailableText = a1.unavailableText,
                    size = UDim2.fromScale(1, 1),
                    testId = ("Library.Tile.%*.Model"):format(tileKey),
                }
            )
        end
    elseif image ~= nil then
        v1 = React.createElement(
            Image,
            {
                tag = "size-full",
                Image = image,
                ScaleType = Enum.ScaleType.Fit,
                testId = ("Library.Tile.%*.Image"):format(tileKey),
            }
        )
    elseif model == nil then
        createElement_3 = React.createElement
        v2 = {name = Folder}
        Large = if isFolder then
            v4.Size.Size_900
        else
            if a1.itemKind ~= "Sound" then IconSize.Large else v4.Size.Size_900
        v2.size = Large
        v2.style = v4.Color.Content.Default
        v2.testId = ("Library.Tile.%*.Icon"):format(tileKey)
        v1 = createElement_3(Icon, v2)
    else
        v1 = React.createElement(
            ModelViewport,
            {
                backgroundTransparency = 1,
                isInteractive = false,
                model = model,
                unavailableText = a1.unavailableText,
                size = UDim2.fromScale(1, 1),
                testId = ("Library.Tile.%*.Model"):format(tileKey),
            }
        )
    end

    local createElement_4 = React.createElement
    local v8 = {LayoutOrder = 1, tag = "align-x-center align-y-center radius-medium clip bg-shift-200"}
    local mediaSize = a1.mediaSize or UDim2.fromScale(1, 0)
    v8.Size = mediaSize
    v8.aspectRatio = if a1.mediaSize ~= nil then nil else 1
    v8.testId = ("Library.Tile.%*.MediaFrame"):format(tileKey)
    local v9 = createElement_4(
        View,
        v8,
        {Media = v1}
    )
    local onTogglePlayback = a1.onTogglePlayback

    if FFlagBuildExperienceLibraryTilePlayback and onTogglePlayback ~= nil then
        local createElement_5 = React.createElement
        v3 = {LayoutOrder = 1, tag = "radius-medium clip bg-shift-200"}
        local mediaSize_2 = a1.mediaSize or UDim2.fromScale(1, 0)
        v3.Size = mediaSize_2
        v3.aspectRatio = if a1.mediaSize ~= nil then nil else 1
        v3.testId = ("Library.Tile.%*.MediaFrame"):format(tileKey)
        local v10 = {
            Media = React.createElement(
                View,
                {tag = "align-x-center align-y-center size-full"},
                {Media = v1}
            ),
        }
        local createElement_7 = React.createElement
        local v11 = {}
        local createElement_8 = React.createElement
        local v12 = {isCircular = true}
        local PauseLarge = if not a1.isSoundPlaying then
            IconName.PlayLarge
        else
            IconName.PauseLarge
        v12.icon = PauseLarge
        v12.onActivated = onTogglePlayback
        v12.size = InputSize.Small
        v12.testId = ("Library.Tile.%*.Playback"):format(tileKey)
        v12.variant = ButtonVariant.Emphasis
        v11.Button = createElement_8(IconButton, v12)
        v10.Playback = createElement_7(
            View,
            {ZIndex = 2, tag = "position-bottom-right anchor-bottom-right auto-xy padding-small"},
            v11
        )
        v9 = createElement_5(View, v3, v10)
    end

    local createElement_9 = React.createElement
    v3 = {
        LayoutOrder = a1.LayoutOrder,
        onActivated = a1.onActivated,
        selection = {Selectable = v7},
        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
    }
    local Size = a1.Size
        or (if not a1.compact then
            UDim2.fromOffset(v4.Size.Size_3000, v6)
        else
            UDim2.fromOffset(v4.Size.Size_2400, v5))
    v3.Size = Size
    v3.tag = {["radius-medium"] = true, ["col gap-small"] = not a1.compact}
    v3.testId = ("Library.Tile.%*"):format(tileKey)

    return createElement_9(
        View,
        v3,
        {
            Thumbnail = v9,
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = {
                        ["col position-bottom-left anchor-bottom-left size-full-800"] = a1.compact,
                        ["col size-full-0 auto-y"] = not a1.compact,
                    },
                    testId = ("Library.Tile.%*.Content"):format(tileKey),
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "text-title-medium text-align-x-left text-truncate-end content-emphasis",
                            Text = a1.displayName,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            Size = UDim2.new(1, 0, 0, if not a1.compact then v4.Size.Size_1000 else v4.Size.Size_600),
                        }
                    ),
                }
            ),
        }
    )
end)