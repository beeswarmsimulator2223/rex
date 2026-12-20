-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Components.EditProfileImage.AssetGridScrollSection
-- Decompile time: 2.15 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local ScrollSection = require(AvatarExperienceProfilePictureEditor.Components.ScrollSection)

require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionTitle)

local SectionHeader = require(AvatarExperienceProfilePictureEditor.Components.SectionTitle.SectionHeader)
local AssetPickerGrid = require(AvatarExperienceProfilePictureEditor.Components.AssetPicker.AssetPickerGrid)
local getAssetPickerStatus = require(AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus)

return function(a1)
    -- Line: 40
    -- upvalues: React (val), ScrollSection (val), View (val), SectionHeader (val), AssetPickerGrid (val)
    -- upvalues: getAssetPickerStatus (val)
    -- types: a1: table
    return React.createElement(
        ScrollSection,
        {
            pinHeader = true,
            layoutOrder = a1.layoutOrder,
            useInternalScroll = a1.useInternalScroll,
            header = React.createElement(
                View,
                {tag = "auto-xy padding-x-xlarge"},
                {
                    Title = React.createElement(
                        SectionHeader,
                        {
                            title = a1.title,
                            leadingIconName = a1.titleLeadingIconName,
                            onBack = a1.onTitleBack,
                        }
                    ),
                }
            ),
        },
        {
            Grid = React.createElement(
                AssetPickerGrid,
                {
                    status = getAssetPickerStatus(a1.gridProps.isLoading, a1.gridProps.hasError),
                    onRetry = a1.gridProps.onRetry,
                    bannerComponent = a1.gridProps.bannerComponent,
                    items = a1.gridProps.items,
                    selectedId = a1.gridProps.selectedId,
                    onSelect = a1.gridProps.onSelect,
                    onDetailsActivated = a1.gridProps.onDetailsActivated,
                    tileSize = a1.gridProps.tileSize,
                    containerWidth = a1.gridProps.containerWidth,
                    layoutOrder = a1.gridProps.layoutOrder,
                }
            ),
        }
    )
end