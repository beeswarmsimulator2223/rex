-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiToggleExperienceFollowAction
-- Decompile time: 17.95 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local Game = DataHydration.Game
local Signals = require(Parent.Signals)
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local localizeStrings = require(Parent.Localization).localizeStrings
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local gameFollow = DiscoveryAnalytics.Events.gameFollow
local getSduiPageEntrySnackbarStore = (require(Parent.SduiSharedUtilities)).getSduiPageEntrySnackbarStore

return function(a1, a2, a3, a4)
    -- Line: 26
    -- upvalues: SduiErrorType (val), SduiActionType (val), Game (val), Players (val), gameFollow (val)
    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (val), Signals (val), getSduiPageEntrySnackbarStore (val)
    -- upvalues: Foundation (val), localizeStrings (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.ToggleExperienceFollow},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId
    local u21 = actionParams.gameName or ""

    if universeId ~= nil and typeof(universeId) == "string" then
        local placeId = actionParams.placeId
        local v1 = actionParams.ctx or ""
        local v2 = Game.getFollowingsStore(false)
        local v3 = v2.getAndFetchFollowing(universeId).data(false)
        local v4 = not (v3 and v3.isFollowing or false)

        gameFollow(
            {
                uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                placeId = tostring(placeId),
                state = if not v4 then "off" else "on",
                ctx = v1,
                universeId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
            },
            v1
        )

        local u93 = v2.updateFollowing(universeId, v4)
        local localization = a3.dependencies.localization
        local u101 = {}
        u101.dispose = Signals.createEffect(function(a1)
            -- Line: 73
            -- upvalues: u93 (val), a3 (val), localization (val), getSduiPageEntrySnackbarStore (upval)
            -- upvalues: Foundation (upval), localizeStrings (upval), u21 (val), u101 (val)
            local v1
            local v2 = u93(a1)

            if v2 == nil then
                return
            end

            local configKey = a3.configKey

            if v2.type ~= "error" then
                if v2.type == "success" and configKey then
                    v1 = localizeStrings(
                        localization,
                        {
                            notificationsTurnedOn = {"Feature.GameFollows.TooltipTurnedOnNotifications", experienceName = u21},
                            notificationsTurnedOff = {
                                "Feature.GameFollows.TooltipTurnedOffNotifications",
                                experienceName = u21,
                            },
                        }
                    )
                    local notificationsTurnedOn = if not v2.isFollowing then
                        v1.notificationsTurnedOff
                    else
                        v1.notificationsTurnedOn
                    local show_2 = getSduiPageEntrySnackbarStore().show
                    local v3 = {title = notificationsTurnedOn}
                    local Bell = if not v2.isFollowing then
                        Foundation.Enums.IconName.BellSlash
                    else
                        Foundation.Enums.IconName.Bell
                    v3.icon = Bell

                    show_2(configKey, v3)
                end
            elseif configKey then
                v1 = "Feature.Toast.NetworkingError.SomethingIsWrong"

                if v2.errorType == "LimitReached" then
                    v1 = "Feature.GameFollows.TooltipNotificationsLimitReached"
                end

                local v4 = localization:Format(v1)
                ;(getSduiPageEntrySnackbarStore()).show(
                    configKey,
                    {
                        title = v4,
                        icon = Foundation.Enums.IconName.TriangleExclamation,
                    }
                )
            end

            local dispose = u101.dispose

            if dispose then
                dispose()

                u101.dispose = nil
            end
        end)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {message = "Missing universeId", name = SduiActionType.ToggleExperienceFollow},
        a3.appPage
    )
end