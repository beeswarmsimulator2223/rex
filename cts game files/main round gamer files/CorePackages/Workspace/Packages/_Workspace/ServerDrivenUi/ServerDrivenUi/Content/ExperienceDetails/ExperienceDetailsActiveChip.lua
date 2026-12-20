-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.ExperienceDetails.ExperienceDetailsActiveChip
-- Decompile time: 3.92 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local GameTile = require(Parent.GameTile)
local Localization = require(Parent.Localization)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local SduiChip = require(Parent.SduiFoundation).SduiChip
local usePlayerCountText = GameTile.usePlayerCountText
local useLocalization = Localization.Hooks.useLocalization
local gameDetailsSubpage = DiscoveryAnalytics.Events.gameDetailsSubpage
local useNavigateToServers = require(ServerDrivenUi.Content.ExperienceDetails.Hooks.useNavigateToServers)

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: SignalsReact (val), DataHydration (val), usePlayerCountText (val), useLocalization (val)
    -- upvalues: useNavigateToServers (val), React (val), Players (val), gameDetailsSubpage (val), SduiChip (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    local layoutOrder = a1.layoutOrder
    local universeId = a1.universeId
    local u14 = SignalsReact.useSignalState(DataHydration.Game.getGameInfoStore(false).getAndFetchGameInfo(universeId).data)
    local v1 = useLocalization({
        numActivePlayers = {
            "Feature.GameDetails.Label.LowercaseNumberPlaying",
            numActivePlayers = usePlayerCountText(u14 and u14.playerCount or 0),
        },
    })
    local u31 = useNavigateToServers(universeId)

    return React.createElement(
        SduiChip,
        {
            text = v1.numActivePlayers,
            layoutOrder = layoutOrder,
            leadingIconName = Foundation.Enums.IconName.TwoPeople,
            onActivated = React.useCallback(
                function()
                    -- Line: 40
                    -- upvalues: u14 (val), Players (upval), gameDetailsSubpage (upval), universeId (val), u31 (val)
                    local rootPlaceId = u14 and u14.rootPlaceId

                    if rootPlaceId then
                        gameDetailsSubpage(
                            {
                                subpage = "Servers",
                                action = "open",
                                ctx = "ExperienceDetailsActiveCountChip",
                                uid = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId),
                                universeId = universeId,
                                placeId = tostring(rootPlaceId),
                            },
                            "ExperienceDetailsActiveCountChip"
                        )
                    end

                    u31()
                end,
                {universeId, u14, u31}
            ),
        }
    )
end)