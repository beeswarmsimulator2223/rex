-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.renderEmphasisTile
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes
local React = require(Parent.React)
local EmphasisGameTile = (require(Parent.GameTile)).EmphasisGameTile

require(Parent.VideoUtils)

local u23 = React.memo(function(a1) -- Line: 43; upvalues: React (val), EmphasisGameTile (val); types: a1: table
    return React.createElement(
        EmphasisGameTile,
        {
            size = a1.item.sizeOverride,
            index = a1.index,
            layoutOrder = a1.index,
            SelectionOrder = a1.SelectionOrder,
            isDisabled = a1.isDisabled,
            onSelectionGained = a1.onHoldableFocused,
            onSelectionLost = a1.onHoldableUnfocused,
            entry = a1.item,
            topicId = a1.topicId,
            source = a1.source,
            referralSource = a1.referralSource,
            playerCountStyle = a1.playerCountStyle,
            hideGameStats = a1.hideGameStats,
            gameTileLayoutType = a1.gameTileLayoutType,
            useHoverTile = a1.hoverTileEnabled,
            isContained = a1.isContained,
            reportGameDetailOpened = a1.reportGameDetailOpened,
            reportExperienceLaunched = a1.reportExperienceLaunched,
            launchExperienceEventContext = a1.launchExperienceEventContext,
            onPeekViewClosed = a1.onPeekViewClosed,
            navigateToGameDetails = a1.navigateToGameDetails,
            impressionsTag = a1.impressionsTag,
            textSizeOffset = a1.textSizeOffset,
            showDescription = a1.item.showDescription,
            zIndex = a1.zIndex,
            videoPlaybackContext = a1.videoPlaybackContext,
        }
    )
end)

return function(a1) -- Line: 75; upvalues: React (val), u23 (val), GameCollectionItemTypes (val); types: a1: table
    return (React.createElement(u23, a1)), GameCollectionItemTypes.GameCollectionItemType.EmphasisTile
end