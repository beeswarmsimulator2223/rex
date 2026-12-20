-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiToggleExperienceFavoriteAction
-- Decompile time: 7.36 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local DataHydration = require(Parent.DataHydration)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local Game = DataHydration.Game
local Signals = require(Parent.Signals)
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local gameFavorite = DiscoveryAnalytics.Events.gameFavorite
local getSduiPageEntrySnackbarStore = (require(Parent.SduiSharedUtilities)).getSduiPageEntrySnackbarStore

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: SduiErrorType (val), SduiActionType (val), Game (val), Players (val), gameFavorite (val)
    -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (val), Signals (val), getSduiPageEntrySnackbarStore (val)
    -- upvalues: Foundation (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing action params", name = SduiActionType.ToggleExperienceFavorite},
            a3.appPage
        )
        return
    end

    local universeId = actionParams.universeId

    if universeId ~= nil and typeof(universeId) == "string" then
        local placeId = actionParams.placeId
        local v1 = actionParams.ctx or ""
        local v2 = Game.getFavoritesStore(false)
        local v3 = v2.getAndFetchFavorite(universeId).data(false)
        local isFavorited = false

        if v3 ~= nil then
            isFavorited = v3.isFavorited
        end

        local v4 = not isFavorited
        gameFavorite(
            {
                uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                ctx = v1,
                placeId = tostring(placeId),
                state = if not v4 then "off" else "on",
                targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
            },
            v1
        )

        local u87 = v2.updateFavorite(universeId, v4)
        local u88 = {}
        u88.dispose = Signals.createEffect(function(a1)
            -- Line: 69
            -- upvalues: u87 (val), a3 (val), getSduiPageEntrySnackbarStore (upval), Foundation (upval), u88 (val)
            local v1 = u87(a1)

            if v1 == nil then
                return
            end

            if v1.type == "error" then
                local configKey = a3.configKey

                if configKey then
                    local v2 = a3.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong")
                    ;(getSduiPageEntrySnackbarStore()).show(
                        configKey,
                        {
                            title = v2,
                            icon = Foundation.Enums.IconName.TriangleExclamation,
                        }
                    )
                end
            end

            local dispose = u88.dispose

            if dispose then
                dispose()

                u88.dispose = nil
            end
        end)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {message = "Missing universeId", name = SduiActionType.ToggleExperienceFavorite},
        a3.appPage
    )
end