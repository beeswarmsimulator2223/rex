-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishSheet.PublishSheetController
-- Decompile time: 6.87 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

require(Parent.DataHydration)

local React = require(Parent.React)
local PublishBottomSheetContainer = require(script.Parent.PublishBottomSheetContainer)
local VersionHistoryContainer = require(BuildExperience.Components.VersionHistory.VersionHistoryContainer)
local BuildOverflowMenuScreens = require(BuildExperience.Components.BuildPillMenu.BuildOverflowMenuScreens)
local GameInfoUtils = require(BuildExperience.utils.GameInfoUtils)
local FFlagBuildExperiencePageImpressions = require(BuildExperience.Flags.FFlagBuildExperiencePageImpressions)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local useBuildPageImpression = require(BuildExperience.Telemetry.useBuildPageImpression)
local Screens = BuildOverflowMenuScreens.Screens

local function resolvePlaceId(a1, a2) -- Line: 49; upvalues: GameInfoUtils (val)
    if a1.placeId ~= nil then
        return a1.placeId
    end

    if GameInfoUtils.isGameInfoReady(a2) then
        return (tonumber(a2.rootPlaceId))
    end

    return nil
end

return function(a1)
    -- Line: 59
    -- upvalues: React (val), GameInfoUtils (val), FFlagBuildExperiencePageImpressions (val)
    -- upvalues: useBuildPageImpression (val), FFlagBuildPublishSheetReturnOnBack (val), Screens (val)
    -- upvalues: PublishBottomSheetContainer (val), VersionHistoryContainer (val)
    -- upvalues: FFlagBuildExperienceClickEventIds (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local navigateToSubPage = a1.navigateToSubPage
    local onClose = a1.onClose
    local target = a1.target
    local v2 = GameInfoUtils.useGameInfo(target.universeId)
    local placeId = if target.placeId ~= nil then
        target.placeId
    else
        if not GameInfoUtils.isGameInfoReady(v2) then nil else tonumber(v2.rootPlaceId)
    local useMemo = React.useMemo
    local v3 = {
        target.universeId,
        placeId,
        target.sessionId,
        target.experienceName,
        target.gameIcon,
        target.isNewGameTarget,
    }
    local u35 = useMemo(
        function() -- Line: 69; upvalues: target (val), placeId (val)
            return {
                universeId = target.universeId,
                placeId = placeId,
                sessionId = target.sessionId,
                experienceName = target.experienceName,
                gameIcon = target.gameIcon,
                isNewGameTarget = target.isNewGameTarget,
            }
        end,
        v3
    )

    if FFlagBuildExperiencePageImpressions then
        useBuildPageImpression("publish", u35, a1.isOpen)
        useBuildPageImpression("version-history", u35, v1 and placeId ~= nil)
    end

    local u61 = GameInfoUtils.isTitleDescriptionReady(v2)
    local v4 = {onClose, navigateToSubPage, u61, u35}
    v3 = React.useCallback(
        function()
            -- Line: 95
            -- upvalues: u61 (val), FFlagBuildPublishSheetReturnOnBack (upval), onClose (val), navigateToSubPage (val)
            -- upvalues: Screens (upval), u35 (val)
            if not u61 then
                return
            end

            if not FFlagBuildPublishSheetReturnOnBack then
                onClose()
            end

            navigateToSubPage(Screens.BuildTitleDescription, u35)
        end,
        v4
    )
    local v5 = {onClose, navigateToSubPage, u35}
    local v6 = React.useCallback(
        function()
            -- Line: 105
            -- upvalues: FFlagBuildPublishSheetReturnOnBack (upval), onClose (val), navigateToSubPage (val)
            -- upvalues: Screens (upval), u35 (val)
            if not FFlagBuildPublishSheetReturnOnBack then
                onClose()
            end

            navigateToSubPage(Screens.BuildMediaSelection, u35)
        end,
        v5
    )
    local v7 = {onClose, navigateToSubPage, placeId, u35}
    v4 = React.useCallback(
        function()
            -- Line: 112
            -- upvalues: placeId (val), FFlagBuildPublishSheetReturnOnBack (upval), onClose (val)
            -- upvalues: navigateToSubPage (val), Screens (upval), u35 (val)
            if placeId == nil then
                return
            end

            if not FFlagBuildPublishSheetReturnOnBack then
                onClose()
            end

            navigateToSubPage(Screens.BuildVersionTitleDescription, u35)
        end,
        v7
    )
    local v8 = {onClose, placeId}
    v5 = React.useCallback(
        function()
            -- Line: 122
            -- upvalues: placeId (val), FFlagBuildPublishSheetReturnOnBack (upval), onClose (val), u5 (val)
            if placeId == nil then
                return
            end

            if not FFlagBuildPublishSheetReturnOnBack then
                onClose()
            end

            u5(true)
        end,
        v8
    )
    v7 = React.useCallback(
        function() -- Line: 132; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )
    local isOpen = if not FFlagBuildPublishSheetReturnOnBack then
        a1.isOpen
    else
        a1.isOpen and not a1.isCovered and not v1
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v9 = {
        PublishSheet = if not isOpen then
            nil
        else
            React.createElement(
                PublishBottomSheetContainer,
                {
                    isOpen = true,
                    target = u35,
                    gameInfo = v2,
                    onClose = onClose,
                    onOpenTitleDescriptionPage = v3,
                    onOpenMediaSelectionPage = v6,
                    onOpenVersionTitleDescriptionPage = v4,
                    onOpenVersionHistory = v5,
                    showPreviewButton = a1.showPreviewButton,
                }
            ),
    }
    v9.VersionHistory = if not v1 or placeId == nil then
        nil
    else
        React.createElement(
            VersionHistoryContainer,
            {
                isOpen = true,
                testId = "build-publish-version-history",
                universeId = if not FFlagBuildExperienceClickEventIds then nil else target.universeId,
                placeId = placeId,
                sessionId = if not FFlagBuildExperienceClickEventIds then nil else target.sessionId,
                onClose = v7,
                onOpenPublish = if not FFlagBuildPublishSheetReturnOnBack then nil else v7,
            }
        )

    return createElement(Fragment, nil, v9)
end