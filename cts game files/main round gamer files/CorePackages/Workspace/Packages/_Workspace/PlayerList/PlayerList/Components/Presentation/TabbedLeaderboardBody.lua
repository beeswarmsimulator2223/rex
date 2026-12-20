-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.TabbedLeaderboardBody
-- Decompile time: 11.59 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Cryo = require(Parent_2.Cryo)
local Signals = require(Parent_2.Signals)
local View = (require(Parent_2.Foundation)).View
local LeaderboardTabsBody = require(Parent.Components.Presentation.LeaderboardTabsBody)
local usePlatformLeaderboard = require(Parent.Hooks.usePlatformLeaderboard)
local FallbackSignals = require(Parent.Common.FallbackSignals)
local FFlagPlayerListReskin = require(Parent.Flags.FFlagPlayerListReskin)
local u35 = nil

local function getLeaderboardViewChangeTelemetry() -- Line: 20; upvalues: u35 (ref), Parent (val)
    if u35 == nil then
        u35 = require(Parent.Common.LeaderboardViewChangeTelemetry)
    end

    return u35
end

return (React.memo(function(a1)
    -- Line: 35
    -- upvalues: React (val), FFlagPlayerListReskin (val), usePlatformLeaderboard (val), FallbackSignals (val)
    -- upvalues: Signals (val), u35 (ref), Parent (val), LeaderboardTabsBody (val), Cryo (val), View (val)
    -- types: a1: table
    local v1
    local server, server_2 = React.useState("server")
    local v2 = server_2

    if FFlagPlayerListReskin then
        v1 = usePlatformLeaderboard()
        local getHasActiveLeaderboard = if v1 == nil then
            FallbackSignals.getHasActiveLeaderboard
        else
            v1.getHasActiveLeaderboard
        local v3 = {server, getHasActiveLeaderboard}

        React.useEffect(
            function()
                -- Line: 46
                -- upvalues: Signals (upval), getHasActiveLeaderboard (val), u35 (upval), Parent (upval), server (val)
                return Signals.createEffect(function(a1)
                    -- Line: 47
                    -- upvalues: getHasActiveLeaderboard (upval), u35 (upval), Parent (upval), server (upval)
                    local v1 = getHasActiveLeaderboard(a1)

                    if u35 == nil then
                        u35 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                    end

                    local v2 = if not v1 then nil else server
                    u35.setCurrentTab(v2)
                end)
            end,
            v3
        )

        React.useEffect(
            function() -- Line: 53; upvalues: u35 (upval), Parent (upval)
                return function() -- Line: 54; upvalues: u35 (upval), Parent (upval)
                    if u35 == nil then
                        u35 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                    end

                    u35.clearCurrentTab()
                end
            end,
            {}
        )

        v3 = {server}
        v2 = React.useCallback(
            function(a1)
                -- Line: 59
                -- upvalues: server (val), u35 (upval), Parent (upval), server_2 (val)
                -- types: a1: string
                if a1 ~= server then
                    if u35 == nil then
                        u35 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                    end

                    u35.logSwitchTab(a1)
                end

                server_2(a1)
            end,
            v3
        )
    end

    v1 = React.useCallback(
        function() -- Line: 67; upvalues: server_2 (val)
            server_2("server")
        end,
        {}
    )
    local v4 = {Header = a1.panelHeader, HeaderDivider = a1.panelDivider}
    v4.LeaderboardTabsBody = React.createElement(
        LeaderboardTabsBody,
        {
            activeTabId = server,
            onActivated = v2,
            onPlatformTabsUnavailable = v1,
            serverBody = a1.serverBody,
        }
    )

    if a1.children then
        v4 = Cryo.Dictionary.join(v4, a1.children)
    end

    return React.createElement(View, a1.panelProps, v4)
end))