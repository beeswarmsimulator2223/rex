-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Container.StatEntryContainer
-- Decompile time: 2.08 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GameTranslator = require(RobloxGui.Modules.GameTranslator)
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)

require(CorePackages.Workspace.Packages.LeaderboardStore)

local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore
local StatEntryView = PlayerList.Presentation.StatEntryView

return React.memo(function(a1)
    -- Line: 43
    -- upvalues: useLeaderboardStore (val), React (val), GameTranslator (val), CoreGui (val), SignalsReact (val)
    -- upvalues: Signals (val), Cryo (val), StatEntryView (val)
    -- types: a1: table
    local u8 = useLeaderboardStore().getGameStatsList().getData(a1.statName, false)
    return React.createElement(
        StatEntryView,
        (Cryo.Dictionary.join(
            {
                statName = React.useMemo(
                    function() -- Line: 48; upvalues: GameTranslator (upval), CoreGui (upval), a1 (val)
                        return GameTranslator:TranslateGameText(CoreGui, a1.statName)
                    end,
                    {a1.statName}
                ),
                statValue = SignalsReact.useSignalBinding(
                    Signals.createComputed(function(a1_2) -- Line: 52; upvalues: a1 (val)
                        if a1.stat then
                            return (a1.stat(a1_2))
                        end

                        return "-"
                    end)
                ),
                layoutOrder = SignalsReact.useSignalBinding(
                    Signals.createComputed(function(a1) -- Line: 55; upvalues: u8 (val)
                        if u8 then
                            return (u8.order(a1))
                        end

                        return (1 / 0)
                    end)
                ),
            },
            a1
        ))
    )
end)