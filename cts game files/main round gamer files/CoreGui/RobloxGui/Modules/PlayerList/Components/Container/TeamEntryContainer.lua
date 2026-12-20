-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.TeamEntryContainer
-- Decompile time: 1.53 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Parent_3 = script.Parent.Parent.Parent
local React = require(CorePackages.Packages.React)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local GameTranslator = require(RobloxGui.Modules.GameTranslator)
local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local TeamEntryView = require(Parent_3.Components.PresentationCommon.TeamEntryView)

return React.memo(function(a1)
    -- Line: 41
    -- upvalues: useLeaderboardStore (val), SignalsReact (val), GameTranslator (val), CoreGui (val), React (val)
    -- upvalues: TeamEntryView (val)
    -- types: a1: table
    return React.createElement(
        TeamEntryView,
        {
            teamName = SignalsReact.useSignalBinding(function(a1_2)
                -- Line: 47
                -- upvalues: GameTranslator (upval), CoreGui (upval), a1 (val)
                return GameTranslator:TranslateGameText(CoreGui, (a1.teamData.name(a1_2)))
            end),
            teamColor = SignalsReact.useSignalState(a1.teamData.color),
            gameStats = (useLeaderboardStore()).getGameStatsList(),
            teamStats = a1.teamData.stats,
            size = a1.size,
            entrySizeX = a1.entrySizeX,
            layoutOrder = a1.layoutOrder,
            isSmallTouchDevice = a1.isSmallTouchDevice,
            isDirectionalPreferred = a1.isDirectionalPreferred,
        }
    )
end)