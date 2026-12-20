-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildOverflowMenuStore.createBuildOverflowMenuStore
-- Decompile time: 24.73 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local PublishStatus = require(BuildExperience.Chat.PublishStatus)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local launchPlaytestWithLoadingState = require(Parent.BuildExperiencePlaytestLaunch.launchPlaytestWithLoadingState)
local getPrivatePlaytestersStore = require(Parent.DataHydration.PrivatePlaytesters).getPrivatePlaytestersStore
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperiencePrivateInvites = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildExperienceMenuImprovements = require(BuildExperience.Flags.FFlagBuildExperienceMenuImprovements)
local FFlagBuildExperienceAnalytics = require(Parent.SharedFlags).FFlagBuildExperienceAnalytics
local FFlagBuildExperienceDisableNonPublicStats = require(BuildExperience.Flags.FFlagBuildExperienceDisableNonPublicStats)
local PrivacyType = UniverseConfiguration.PrivacyType

local function isInApp() -- Line: 98
    return game.GameId == 0
end

local function isInGame() -- Line: 102
    return not (game.GameId == 0)
end

local function isAssistantDisabled(a1) -- Line: 106; types: a1: table
    return not not (game.GameId == 0)
end

local function isPlaytestDisabled(a1) -- Line: 110; types: a1: table
    local isNewGameTarget = not (game.GameId == 0)

    if not isNewGameTarget then
        isNewGameTarget = true

        if a1.placeId ~= nil then
            isNewGameTarget = a1.isNewGameTarget and not a1.hasPublishedTurn
        end
    end

    return isNewGameTarget
end

local function isStatsDisabled(a1) -- Line: 114; upvalues: PrivacyType (val); types: a1: table
    return a1.shareAudience ~= PrivacyType.Public
end

local function isVersionHistoryDisabled(a1) -- Line: 118; types: a1: table
    return a1.placeId == nil
end

local function hasExistingRoster(a1) -- Line: 123; upvalues: getPrivatePlaytestersStore (val); types: a1: table
    local v1 = getPrivatePlaytestersStore(false).getAndFetchInvitedPlayers(a1.universeId)
    local v2 = false

    if v1.status(false) == "Ready" then
        v2 = #v1.players(false) > 0
    end

    return v2
end

local function isInviteToPlaytestDisabled(a1)
    -- Line: 128
    -- upvalues: getPrivatePlaytestersStore (val)
    -- types: a1: table
    local v1 = getPrivatePlaytestersStore(false).getAndFetchInvitedPlayers(a1.universeId)
    local v2 = false

    if v1.status(false) == "Ready" then
        v2 = #v1.players(false) > 0
    end

    if v2 then
        return false
    end

    v2 = getPrivatePlaytestersStore(false)

    return v2.MAX_INVITES
        <= #v2.getAndFetchInvitedPlayers(a1.universeId).players(false)
end

local function omitInviteToPlaytest(a1) -- Line: 141; types: a1: table
    local v1, v2
    local v3 = table.clone(a1)
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = {}
        v2 = false

        for k, n in j.items do
            if n.id ~= "invite-to-playtest" then
                table.insert(v1, n)
            else
                v2 = true
            end
        end

        if v2 then
            v3[i] = {items = v1}
        end
    end

    return v3
end

local function getPublishText(a1)
    -- Line: 160
    -- upvalues: PublishStatus (val), LocalizationStrings (val)
    -- types: a1: table
    if PublishStatus.isPublishLatest(a1.hasPublishedVersion, a1.hasPublishedTurn) then
        return LocalizationStrings.BUILD_MENU_PUBLISH_LATEST
    end

    return LocalizationStrings.BUILD_MENU_PUBLISH
end

local function getShareAudience(a1)
    -- Line: 166
    -- upvalues: UniverseConfiguration (val), GameConfigurationLabels (val)
    -- types: a1: table
    return GameConfigurationLabels.getAudience((((UniverseConfiguration.getUniverseConfigurationStore()).getAndFetchSummary(a1.universeId)).data()))
end

local function isShareUnavailable(a1) -- Line: 172; upvalues: PrivacyType (val); types: a1: table
    local v1 = true

    if a1.shareAudience ~= nil then
        v1 = a1.shareAudience == PrivacyType.Private
    end

    return v1
end

local function onShareActivated(a1)
    -- Line: 177
    -- upvalues: PrivacyType (val), UniverseConfiguration (val), GameConfigurationLabels (val)
    -- types: a1: table
    if a1.placeId == nil then
        return nil
    end

    local v1 = true

    if a1.shareAudience ~= nil then
        v1 = a1.shareAudience == PrivacyType.Private
    end

    if v1 then
        return nil
    end

    v1 = GameConfigurationLabels.getAudience((((UniverseConfiguration.getUniverseConfigurationStore()).getAndFetchSummary(a1.universeId)).data()))

    if v1 == PrivacyType.FriendsOnly then
        return {type = "confirmFriendsShare", placeId = a1.placeId}
    end

    if v1 == PrivacyType.Public then
        return {type = "share", placeId = a1.placeId}
    end

    return nil
end

local function onAssistantActivated(a1) -- Line: 193; types: a1: table
    if game.GameId == 0 then
        return nil
    end

    return {type = "leaveExperience"}
end

local function onPlaytestActivated(a1)
    -- Line: 201
    -- upvalues: sendBuildExperienceEvent (val), launchPlaytestWithLoadingState (val)
    -- types: a1: table
    local isNewGameTarget = not (game.GameId == 0)

    if not isNewGameTarget then
        isNewGameTarget = true

        if a1.placeId ~= nil then
            isNewGameTarget = a1.isNewGameTarget and not a1.hasPublishedTurn
        end
    end

    if not isNewGameTarget and a1.placeId ~= nil then
        sendBuildExperienceEvent(
            "PLAYTEST_CLICK",
            {
                universeId = a1.universeId,
                placeId = a1.placeId,
                conversationId = a1.sessionId,
            },
            {context = "overflow_menu"}
        )

        launchPlaytestWithLoadingState(a1.placeId, "BuildOverflowMenu", true)

        return nil
    end

    return nil
end

local function onVersionHistoryActivated(a1) -- Line: 215; types: a1: table
    if a1.placeId == nil then
        return nil
    end

    return {type = "openVersionHistory"}
end

local u84 = {
    id = "get-users",
    requiredPermission = "canAdvertise",
    text = LocalizationStrings.BUILD_MENU_GET_USERS,
}

function u84.isDisabled(a1) -- Line: 233; types: a1: table
    return a1.getUsersUniverseEligible ~= true
end

function u84.getTrailingText(a1) -- Line: 237; upvalues: LocalizationStrings (val); types: a1: table
    if 0 < (a1.getUsersFreeCreditsRemaining or 0) then
        return LocalizationStrings.BUILD_MENU_GET_USERS_FREE_TAG
    end

    return nil
end

function u84.onActivated() -- Line: 242
    return {type = "openGetUsers"}
end

return function()
    -- Line: 247
    -- upvalues: LocalizationStrings (val), FFlagBuildExperiencePrivateInvites (val), isShareUnavailable (val)
    -- upvalues: onShareActivated (val), isVersionHistoryDisabled (val), onVersionHistoryActivated (val)
    -- upvalues: isInviteToPlaytestDisabled (val), sendBuildExperienceEvent (val), getPrivatePlaytestersStore (val)
    -- upvalues: FFlagBuildExperienceDisableNonPublicStats (val), isStatsDisabled (val), PrivacyType (val)
    -- upvalues: FFlagBuildExperienceMenuImprovements (val), isAssistantDisabled (val), onAssistantActivated (val)
    -- upvalues: isPlaytestDisabled (val), onPlaytestActivated (val), getPublishText (val)
    -- upvalues: FFlagBuildExperienceAnalytics (val), FFlagBuildExperienceManageDevProduct (val), Signals (val)
    -- upvalues: React (val), UniverseConfiguration (val), SignalsReact (val), GameConfigurationLabels (val)
    -- upvalues: FFlagEnableBuildAdPromotion (val), u84 (val), omitInviteToPlaytest (val)
    local v1
    local v2 = {
        id = "settings",
        requiredPermission = "canEdit",
        text = LocalizationStrings.BUILD_MENU_SETTINGS,
        onActivated = function() -- Line: 253
            return {type = "openPage", page = "settings"}
        end,
    }
    local v3 = {
        id = "share",
        text = LocalizationStrings.BUILD_MENU_SHARE,
        isDisabled = if FFlagBuildExperiencePrivateInvites then nil else isShareUnavailable,
        onActivated = function(a1)
            -- Line: 265
            -- upvalues: FFlagBuildExperiencePrivateInvites (upval), onShareActivated (upval)
            -- types: a1: table
            if FFlagBuildExperiencePrivateInvites then
                return {type = "share"}
            end

            return (onShareActivated(a1))
        end,
    }
    local v4 = {
        id = "version-history",
        requiredPermission = "canEdit",
        text = LocalizationStrings.BUILD_MENU_VERSIONS,
        isDisabled = isVersionHistoryDisabled,
        onActivated = onVersionHistoryActivated,
    }
    local v5 = {
        id = "invite-to-playtest",
        requiredPermission = "canEdit",
        text = LocalizationStrings.BUILD_MENU_INVITE_TO_PLAYTEST,
        isDisabled = isInviteToPlaytestDisabled,
        onActivated = function(a1)
            -- Line: 286
            -- upvalues: sendBuildExperienceEvent (upval), getPrivatePlaytestersStore (upval)
            -- types: a1: table
            sendBuildExperienceEvent(
                "ADD_TO_PLAYTEST_CLICK",
                {
                    universeId = a1.universeId,
                    placeId = a1.placeId,
                    conversationId = a1.sessionId,
                },
                {source = "overflow_menu"}
            )

            local v1 = getPrivatePlaytestersStore(false).getAndFetchInvitedPlayers(a1.universeId)
            local v2 = false

            if v1.status(false) == "Ready" then
                v2 = #v1.players(false) > 0
            end

            if v2 then
                return {type = "openInviteManagement"}
            end

            return {type = "openInvitePicker"}
        end,
    }
    local u23 = {
        id = "stats",
        requiredPermission = "canViewAnalytics",
        text = LocalizationStrings.BUILD_MENU_STATS,
    }
    u23.isDisabled = if not FFlagBuildExperienceDisableNonPublicStats then nil else isStatsDisabled

    function u23.onActivated(a1)
        -- Line: 304
        -- upvalues: FFlagBuildExperienceDisableNonPublicStats (upval), PrivacyType (upval)
        -- types: a1: table
        if FFlagBuildExperienceDisableNonPublicStats and a1.shareAudience ~= PrivacyType.Public then
            return nil
        end

        return {type = "openPage", page = "stats"}
    end

    local u32 = {
        id = "monetization",
        requiredPermission = "canMonetize",
        text = LocalizationStrings.BUILD_MENU_MONETIZATION,
    }

    function u32.onActivated() -- Line: 318
        return {type = "openPage", page = "monetization"}
    end

    local u98 = nil

    if not FFlagBuildExperienceMenuImprovements then
        local v6 = {}
        local v7 = {
            items = {
                {
                    id = "assistant",
                    text = LocalizationStrings.BUILD_MENU_BACK_TO_BUILD,
                    isDisabled = isAssistantDisabled,
                    onActivated = onAssistantActivated,
                },
                {
                    id = "playtest",
                    requiredPermission = "canEdit",
                    text = LocalizationStrings.BUILD_MENU_PLAYTEST,
                    isDisabled = isPlaytestDisabled,
                    onActivated = onPlaytestActivated,
                },
            },
        }
        local v8 = {
            items = {
                v2,
                {
                    id = "publish",
                    requiredPermission = "canPublish",
                    text = LocalizationStrings.BUILD_MENU_PUBLISH,
                    getText = getPublishText,
                    onActivated = function() -- Line: 389
                        return {type = "openPage", page = "publish"}
                    end,
                },
                v3,
                v4,
            },
        }
        v6[1] = v7
        v6[2] = v8
        v1 = v6

        if FFlagBuildExperiencePrivateInvites then
            table.insert(v1[2].items, 2, v5)
        end

        if FFlagBuildExperienceAnalytics then
            u98 = {items = {u23}}
            table.insert(v1, u98)
        end
    else
        v1 = {
            {
                items = {
                    {
                        id = "publish",
                        requiredPermission = "canPublish",
                        text = LocalizationStrings.BUILD_MENU_PUBLISH,
                        onActivated = function() -- Line: 345
                            return {type = "openPage", page = "publish"}
                        end,
                    },
                    v3,
                    v4,
                    v2,
                },
            },
        }

        if FFlagBuildExperiencePrivateInvites then
            table.insert(v1[1].items, 3, v5)
        end
    end

    if FFlagBuildExperienceManageDevProduct and not FFlagBuildExperienceMenuImprovements then
        table.insert(
            v1,
            1,
            {items = {u32}}
        )
    end

    local u120 = Signals.createSignal(v1)

    return {
        getItems = u120,
        useItems = function(a1)
            -- Line: 420
            -- upvalues: React (upval), Signals (upval), FFlagBuildExperiencePrivateInvites (upval)
            -- upvalues: UniverseConfiguration (upval), SignalsReact (upval), getPrivatePlaytestersStore (upval)
            -- upvalues: FFlagBuildExperienceAnalytics (upval), GameConfigurationLabels (upval), u120 (val)
            -- upvalues: FFlagEnableBuildAdPromotion (upval), FFlagBuildExperienceMenuImprovements (upval)
            -- upvalues: FFlagBuildExperienceDisableNonPublicStats (upval), PrivacyType (upval), u23 (val)
            -- upvalues: FFlagBuildExperienceManageDevProduct (upval), u32 (val), u84 (upval)
            -- upvalues: omitInviteToPlaytest (upval), u98 (ref)
            -- types: a1: table?
            local universeId = if a1 == nil then nil else a1.universeId
            local v1 = {universeId}
            local v2 = React.useMemo(
                function()
                    -- Line: 427
                    -- upvalues: Signals (upval), FFlagBuildExperiencePrivateInvites (upval), universeId (val)
                    -- upvalues: UniverseConfiguration (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 428
                        -- upvalues: FFlagBuildExperiencePrivateInvites (upval), universeId (upval)
                        -- upvalues: UniverseConfiguration (upval)
                        if FFlagBuildExperiencePrivateInvites and universeId ~= nil then
                            local v1 = UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(universeId).data(a1)

                            if v1 ~= nil then
                                return v1.creatorType
                            end

                            return nil
                        end

                        return nil
                    end)
                end,
                v1
            )
            v1 = SignalsReact.useSignalState(v2) == "Group"
            local v3 = {universeId}
            local v4 = React.useMemo(
                function()
                    -- Line: 440
                    -- upvalues: Signals (upval), FFlagBuildExperiencePrivateInvites (upval), universeId (val)
                    -- upvalues: UniverseConfiguration (upval), getPrivatePlaytestersStore (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 441
                        -- upvalues: FFlagBuildExperiencePrivateInvites (upval), universeId (upval)
                        -- upvalues: UniverseConfiguration (upval), getPrivatePlaytestersStore (upval)
                        if FFlagBuildExperiencePrivateInvites and universeId ~= nil then
                            local v1 = UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(universeId).data(a1)

                            if v1 ~= nil and v1.creatorType == "Group" then
                                return 0
                            end

                            return #getPrivatePlaytestersStore(false).getAndFetchInvitedPlayers(universeId).players(a1)
                        end

                        return 0
                    end)
                end,
                v3
            )
            local v5 = SignalsReact.useSignalState(v4)
            local u39 = nil

            if FFlagBuildExperienceAnalytics then
                local v6 = {universeId}
                local v7 = React.useMemo(
                    function()
                        -- Line: 464
                        -- upvalues: Signals (upval), universeId (val), UniverseConfiguration (upval)
                        -- upvalues: GameConfigurationLabels (upval)
                        return Signals.createComputed(function(a1)
                            -- Line: 465
                            -- upvalues: universeId (upval), UniverseConfiguration (upval)
                            -- upvalues: GameConfigurationLabels (upval)
                            if universeId == nil then
                                return nil
                            end

                            return GameConfigurationLabels.getAudience((UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(universeId).data(a1)))
                        end)
                    end,
                    v6
                )
                u39 = SignalsReact.useSignalState(v7)
            end

            local u43 = SignalsReact.useSignalState(u120)
            local u53 = FFlagEnableBuildAdPromotion

            if u53 then
                u53 = false

                if a1 ~= nil then
                    u53 = false

                    if a1.canOpenGetUsers == true then
                        u53 = a1.getUsersUserEligible == true
                    end
                end
            end

            local u58 = FFlagBuildExperiencePrivateInvites and v1
            local v8 = {u43, v5, u39, u53, u58}
            local v9 = React.useMemo(
                function()
                    -- Line: 488
                    -- upvalues: FFlagBuildExperienceMenuImprovements (upval), FFlagBuildExperienceAnalytics (upval)
                    -- upvalues: FFlagBuildExperienceDisableNonPublicStats (upval), u39 (ref), PrivacyType (upval)
                    -- upvalues: u23 (upval), FFlagBuildExperienceManageDevProduct (upval), u32 (upval), u53 (val)
                    -- upvalues: u84 (upval), FFlagBuildExperiencePrivateInvites (upval), u43 (val), u58 (val)
                    -- upvalues: omitInviteToPlaytest (upval), u98 (upval)
                    local v1, v2, v3

                    if FFlagBuildExperienceMenuImprovements then
                        v1 = {}

                        if FFlagBuildExperienceAnalytics then
                            if FFlagBuildExperienceDisableNonPublicStats or u39 == PrivacyType.Public then
                                table.insert(v1, u23)
                            end
                        end

                        if FFlagBuildExperienceManageDevProduct then
                            table.insert(v1, u32)
                        end

                        if u53 then
                            table.insert(v1, u84)
                        end

                        if #v1 == 0 and not FFlagBuildExperiencePrivateInvites then
                            return u43
                        end

                        v2 = table.clone(u43)

                        if #v1 > 0 then
                            table.insert(
                                v2,
                                1,
                                {items = v1}
                            )
                        end

                        if u58 then
                            v2 = omitInviteToPlaytest(v2)
                        end

                        return v2
                    end

                    v1 = FFlagBuildExperienceAnalytics
                        and not FFlagBuildExperienceDisableNonPublicStats and u39 ~= PrivacyType.Public

                    if not FFlagBuildExperiencePrivateInvites and not v1 and not u53 then
                        return u43
                    end

                    v2 = table.clone(u43)

                    if v1 then
                        v3 = table.find(v2, u98)

                        if v3 ~= nil then
                            table.remove(v2, v3)
                        end
                    end

                    if u53 then
                        v3 = v2[1]

                        if v3 ~= nil then
                            local v4 = table.clone(v3.items)
                            table.insert(v4, u84)

                            v2[1] = {items = v4}
                        end
                    end

                    if u58 then
                        v2 = omitInviteToPlaytest(v2)
                    end

                    return v2
                end,
                v8
            )

            if a1 == nil then
                return {}
            end

            return v9
        end,
    }
end