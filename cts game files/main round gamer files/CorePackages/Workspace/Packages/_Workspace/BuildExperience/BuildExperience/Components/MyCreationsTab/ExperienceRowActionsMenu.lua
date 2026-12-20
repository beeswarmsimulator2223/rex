-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MyCreationsTab.ExperienceRowActionsMenu
-- Decompile time: 11.43 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ArchiveGameDialog = require(BuildExperience.Components.GameConfigurations.ArchiveGameDialog)

require(BuildExperience.Chat.chatTypes)

local ExperienceShareOverlays = require(BuildExperience.Components.ShareAudience.ExperienceShareOverlays)
require(BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore)

local useArchiveGameFlow = require(BuildExperience.utils.useArchiveGameFlow)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)
local useExperienceShareFlow = require(BuildExperience.utils.useExperienceShareFlow)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildExperiencePrivateInvites = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Menu = Foundation.Menu
local useScaledValue = Foundation.Hooks.useScaledValue
local InputSize = Foundation.Enums.InputSize
local StatusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local PrivacyType = UniverseConfiguration.PrivacyType

local function getTelemetryGranularity(a1) -- Line: 41
    return {
        universeId = a1.universeId,
        placeId = a1.placeId,
        conversationId = a1.sessionId,
    }
end

return function(a1)
    -- Line: 65
    -- upvalues: useLocalization (val), LocalizationStrings (val), useScaledValue (val), useExperienceShareFlow (val)
    -- upvalues: useArchiveGameFlow (val), FFlagBuildCheckGamePermissions (val), useGamePermissions (val)
    -- upvalues: PrivacyType (val), FFlagBuildExperiencePrivateInvites (val), React (val)
    -- upvalues: FFlagBuildExperienceSuggestedContentRating (val), StatusIndicatorVariant (val)
    -- upvalues: FFlagBuildExperienceHomeTelemetry (val), sendBuildExperienceEvent (val), useClosableFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), Menu (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: InputSize (val), ExperienceShareOverlays (val), ArchiveGameDialog (val)
    -- types: a1: table
    local v1 = useLocalization({
        archiveGame = LocalizationStrings.GAME_CONFIGURATION_ARCHIVE_GAME,
        publish = LocalizationStrings.BUILD_MENU_PUBLISH,
        settings = LocalizationStrings.BUILD_MENU_SETTINGS,
        share = LocalizationStrings.BUILD_MENU_SHARE,
    })
    local archiveGame = v1.archiveGame
    local publish = v1.publish
    local settings = v1.settings
    local share = v1.share
    local v2 = useScaledValue(216)
    local target = a1.target
    local v3 = useExperienceShareFlow(if target == nil then nil else target.universeId, if target == nil then nil else target.placeId)
    local v4 = useArchiveGameFlow({context = "games_list"})
    local canPublish = true
    local canEdit = true

    if FFlagBuildCheckGamePermissions then
        local v5 = useGamePermissions({universeId = if target == nil then nil else target.universeId})
        canPublish = v5.canPublish
        canEdit = v5.canEdit
    end

    local u58 = true

    if v3.audience ~= nil then
        u58 = false

        if v3.audience == PrivacyType.Private then
            u58 = not FFlagBuildExperiencePrivateInvites
        end
    end

    local useMemo = React.useMemo
    local v6 = {a1.anchor}
    local v7 = useMemo(
        function() -- Line: 98; upvalues: a1 (val)
            return {current = a1.anchor}
        end,
        v6
    )
    local u78 = FFlagBuildExperienceSuggestedContentRating

    if u78 then
        u78 = false

        if a1.hasPublishAttention == true then
            u78 = canPublish

            if u78 then
                u78 = canEdit
            end
        end
    end

    local v8 = {archiveGame, canEdit, canPublish, u78, u58, publish, settings, share}
    v6 = React.useMemo(
        function()
            -- Line: 109
            -- upvalues: publish (val), canPublish (ref), u78 (val), StatusIndicatorVariant (upval), share (val)
            -- upvalues: u58 (val), settings (val), canEdit (ref), archiveGame (val)
            return {
                {
                    id = "publish",
                    text = publish,
                    isDisabled = not canPublish,
                    trailing = if not u78 then
                        nil
                    else
                        {type = "StatusIndicator", variant = StatusIndicatorVariant.Emphasis},
                },
                {id = "share", text = share, isDisabled = u58},
                {id = "settings", text = settings, isDisabled = not canEdit},
                {id = "archive-game", text = archiveGame, isDisabled = not canEdit},
            }
        end,
        v8
    )
    local onClose = a1.onClose
    local onOpenConfigurationPage = a1.onOpenConfigurationPage
    local onShare = v3.onShare
    local requestArchive = v4.requestArchive
    local v9 = {onClose, onOpenConfigurationPage, onShare, requestArchive, target}
    local v10 = React.useCallback(
        function(a1)
            -- Line: 143
            -- upvalues: onClose (val), target (val), FFlagBuildExperienceHomeTelemetry (upval)
            -- upvalues: sendBuildExperienceEvent (upval), onOpenConfigurationPage (val), onShare (val)
            -- upvalues: requestArchive (val)
            onClose()

            if target == nil then
                return
            end

            if FFlagBuildExperienceHomeTelemetry then
                sendBuildExperienceEvent(
                    "MY_CREATIONS_MENU_ITEM_CLICK",
                    {
                        universeId = target.universeId,
                        placeId = target.placeId,
                        conversationId = target.sessionId,
                    },
                    {item = tostring(a1)}
                )
            end

            if a1 == "publish" then
                onOpenConfigurationPage("publish", target)
                return
            end

            if a1 == "share" then
                onShare()
                return
            end

            if a1 == "settings" then
                onOpenConfigurationPage("settings", target)
                return
            end

            if a1 == "archive-game" and target.universeId ~= nil then
                requestArchive(target.universeId)
            end
        end,
        v9
    )
    local isOpen = a1.isOpen

    if isOpen then
        isOpen = false

        if target ~= nil then
            isOpen = a1.anchor ~= nil
        end
    end

    if FFlagBuildExperienceHomeTelemetry then
        local v11 = {isOpen, target}
        React.useEffect(
            function() -- Line: 168; upvalues: isOpen (val), target (val), sendBuildExperienceEvent (upval)
                if isOpen and target ~= nil then
                    sendBuildExperienceEvent(
                        "MY_CREATIONS_MENU_OPEN",
                        {
                            universeId = target.universeId,
                            placeId = target.placeId,
                            conversationId = target.sessionId,
                        }
                    )
                end
            end,
            v11
        )
    end

    v9 = useClosableFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isOpen = isOpen,
        onClose = onClose,
    })
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        testId = "ExperienceRowActionsMenu",
        ref = v9,
        isOpen = isOpen,
        items = v6,
        anchorRef = v7,
        side = PopoverSide.Bottom,
    }
    local Start = if not a1.isAtPointer then PopoverAlign.End else PopoverAlign.Start
    v13.align = Start
    v13.size = InputSize.Large
    v13.width = UDim.new(0, v2)
    v13.onActivated = v10
    v13.onPressedOutside = onClose
    v12.Menu = createElement_2(Menu, v13)
    v12.ShareOverlays = React.createElement(
        ExperienceShareOverlays,
        {
            activeDialog = v3.activeDialog,
            hasShareError = v3.hasShareError,
            onCancel = v3.onCancelDialog,
            onConfirmFriends = v3.onConfirmFriends,
            onConfirmPlaytesters = v3.onConfirmPlaytesters,
        }
    )
    v12.ArchiveDialog = React.createElement(
        ArchiveGameDialog,
        {isOpen = v4.isOpen, onArchive = v4.confirm, onCancel = v4.cancel}
    )

    return (createElement(Fragment, nil, v12))
end