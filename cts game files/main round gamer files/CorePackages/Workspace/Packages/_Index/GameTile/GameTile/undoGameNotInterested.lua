-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.undoGameNotInterested
-- Decompile time: 4.03 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local Loggers = require(Parent.Loggers)
local LoggingProtocol = require(Parent.LoggingProtocol)
local RobloxAppToastsRodux = require(Parent.RobloxAppToastsRodux)
local SharedFlags = require(Parent.SharedFlags)
local UserSignals = require(Parent.UserSignals)
local default = LoggingProtocol.default
local PostSendUserSignal = UserSignals.PostSendUserSignal
local SetNetworkingErrorToast = RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
local UserSignalTypes = UserSignals.UserSignalTypes
local mutedError = Loggers.mutedError
local getGameTileHiddenStore = require(GameTile.HiddenGameTile.getGameTileHiddenStore)
local NotInterestedUserSignalTelemetryEventConfigs = require(GameTile.NotInterestedUserSignalTelemetryEventConfigs)
local FFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton

return function(a1)
    -- Line: 32
    -- upvalues: default (val), NotInterestedUserSignalTelemetryEventConfigs (val), SetNetworkingErrorToast (val)
    -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (val), getGameTileHiddenStore (val)
    -- upvalues: PostSendUserSignal (val), UserSignalTypes (val), mutedError (val)
    -- types: a1: table
    if not a1.appPage then
        default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedMissingAppPage, 1)
        a1.dispatch(SetNetworkingErrorToast())

        return false
    end

    a1.setGameHidden(a1.universeId, false)

    local u28 = nil

    if FFlagLuaAppNotInterestedTileFeedbackButton then
        local v1 = getGameTileHiddenStore(a1.collectionId or "")
        u28 = (v1.getFeedbackOpeners(false))[a1.universeId]

        v1.setGameFeedbackOpener(a1.universeId, nil)
    end

    if a1.onOptimisticUnhide then
        a1.onOptimisticUnhide()
    end

    local success, err = pcall(function()
        -- Line: 54
        -- upvalues: PostSendUserSignal (upval), a1 (val), UserSignalTypes (upval)
        -- upvalues: FFlagLuaAppNotInterestedTileFeedbackButton (upval), u28 (ref), getGameTileHiddenStore (upval)
        -- upvalues: SetNetworkingErrorToast (upval), default (upval)
        -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
        local v1 = PostSendUserSignal
        local networking = a1.networking
        local v2 = {id = a1.universeId}
        local SponsoredGame = if not a1.isSponsored then
            UserSignalTypes.AssetType.Game
        else
            UserSignalTypes.AssetType.SponsoredGame
        v2.assetType = SponsoredGame
        v2.signalOrigin = {
            productSurface = a1.appPage,
            topicId = a1.collectionId or "",
            subIds = {a1.collectionId or ""},
        }
        v1 = v1(
            networking,
            {boolValue = false},
            v2,
            UserSignalTypes.SignalValueType.Bool,
            UserSignalTypes.SignalType.NotInterested
        )

        v1:catch(function(a1_2)
            -- Line: 68
            -- upvalues: a1 (upval), FFlagLuaAppNotInterestedTileFeedbackButton (upval), u28 (upval)
            -- upvalues: getGameTileHiddenStore (upval), SetNetworkingErrorToast (upval), default (upval)
            -- upvalues: NotInterestedUserSignalTelemetryEventConfigs (upval)
            a1.setGameHidden(a1.universeId, true)

            if FFlagLuaAppNotInterestedTileFeedbackButton and u28 then
                local v1 = getGameTileHiddenStore(a1.collectionId or "")

                if (v1.getFeedbackOpeners(false))[a1.universeId] == nil then
                    v1.setGameFeedbackOpener(a1.universeId, u28)
                end
            end

            a1.dispatch(SetNetworkingErrorToast(a1_2))
            default:logRobloxTelemetryCounter(NotInterestedUserSignalTelemetryEventConfigs.NotInterestedUserSignalFailed, 1)
        end)
    end)

    if not success then
        a1.setGameHidden(a1.universeId, true)

        if FFlagLuaAppNotInterestedTileFeedbackButton and u28 then
            getGameTileHiddenStore(a1.collectionId or "").setGameFeedbackOpener(a1.universeId, u28)
        end

        mutedError(err)
    end

    return true
end