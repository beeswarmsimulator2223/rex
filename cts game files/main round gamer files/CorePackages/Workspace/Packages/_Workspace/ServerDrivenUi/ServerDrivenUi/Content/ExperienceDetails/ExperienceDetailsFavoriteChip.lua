-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsFavoriteChip
-- Decompile time: 8.61 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local Game = (require(Parent.DataHydration)).Game
local RoactUtils = require(Parent.RoactUtils)
local Localization = require(Parent.Localization)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local ToastRodux = require(Parent.ToastRodux)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local gameFavorite = require(Parent.DiscoveryAnalytics).Events.gameFavorite
local FFlagLuaAppAddUniverseIdToEngagementEvents = require(Parent.SharedFlags).FFlagLuaAppAddUniverseIdToEngagementEvents
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useOptimisticUpdateStatus = require(ServerDrivenUi.Content.ExperienceDetails.Hooks.useOptimisticUpdateStatus)

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: useDispatch (val), Game (val), SignalsReact (val), useLocalization (val), React (val), Players (val)
    -- upvalues: gameFavorite (val), FFlagLuaAppAddUniverseIdToEngagementEvents (val), SetCurrentToastMessage (val)
    -- upvalues: ToastType (val), useOptimisticUpdateStatus (val), SduiChip (val), Foundation (val)
    -- types: a1: table
    local rootPlaceId
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u4 = useDispatch()
    local u11 = Game.getFavoritesStore(false).getAndFetchFavorite(universeId)
    local u15 = SignalsReact.useSignalState(function(a1) -- Line: 42; upvalues: u11 (val)
        local v1 = u11.data(a1)
        local isFavorited = false

        if v1 ~= nil then
            isFavorited = v1.isFavorited
        end

        return isFavorited
    end)
    local v1 = SignalsReact.useSignalState(Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)

    if not v1 then
        rootPlaceId = nil
    else
        rootPlaceId = v1.rootPlaceId

        if not rootPlaceId then
            rootPlaceId = nil
        end
    end

    return React.createElement(
        SduiChip,
        {
            text = (useLocalization({favorite = "Feature.Favorites.Label.Favorite"})).favorite,
            leadingIconName = Foundation.Enums.IconName.Star,
            leadingIconVariant = if not u15 then nil else Foundation.Enums.IconVariant.Filled,
            onActivated = useOptimisticUpdateStatus(
                React.useCallback(
                    function()
                        -- Line: 54
                        -- upvalues: u15 (val), rootPlaceId (val), Players (upval), gameFavorite (upval)
                        -- upvalues: FFlagLuaAppAddUniverseIdToEngagementEvents (upval), universeId (val), Game (upval)
                        local v1 = not u15

                        if rootPlaceId then
                            gameFavorite(
                                {
                                    ctx = "ExperienceDetailsFavoriteChip",
                                    uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                                    placeId = rootPlaceId,
                                    state = if not v1 then "off" else "on",
                                    targetId = if not FFlagLuaAppAddUniverseIdToEngagementEvents then nil else universeId,
                                },
                                "ExperienceDetailsFavoriteChip"
                            )
                        end

                        return Game.getFavoritesStore(false).updateFavorite(universeId, v1)
                    end,
                    {universeId, rootPlaceId, u15}
                ),
                (React.useCallback(
                    function(a1) -- Line: 71; upvalues: u4 (val), SetCurrentToastMessage (upval), ToastType (upval)
                        if a1 and a1.type == "error" then
                            u4(
                                SetCurrentToastMessage({
                                    toastMessage = "Feature.Toast.NetworkingError.SomethingIsWrong",
                                    toastType = ToastType.NetworkingError,
                                })
                            )
                        end
                    end,
                    {u4}
                ))
            ),
            layoutOrder = layoutOrder,
        }
    )
end)