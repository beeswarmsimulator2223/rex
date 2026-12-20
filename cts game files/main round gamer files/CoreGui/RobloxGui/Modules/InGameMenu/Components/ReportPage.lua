-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.ReportPage
-- Decompile time: 3.18 ms

local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent = script.Parent.Parent
local PageNavigationWatcher = require(Parent.Components.PageNavigationWatcher)
local Page = require(Parent.Components.Page)
local ReportList = require(script.ReportList)

local function getReportablePlayers() -- Line: 14; upvalues: Players (val)
    local v1 = {}

    for i, v in ipairs(Players:GetPlayers()) do
        if v ~= Players.LocalPlayer then
            table.insert(v1, v)
        end
    end

    return v1
end

local v1 = Roact.PureComponent:extend("ReportPage")
v1.validateProps = t.strictInterface({pageTitle = t.string})

function v1.init(a1) -- Line: 31; upvalues: getReportablePlayers (val)
    a1:setState({players = getReportablePlayers()})
end

function v1.render(a1)
    -- Line: 37
    -- upvalues: Roact (val), Page (val), ReportList (val), PageNavigationWatcher (val), getReportablePlayers (val)
    return Roact.createElement(
        Page,
        {pageTitle = a1.props.pageTitle},
        {
            PlayerList = Roact.createElement(
                ReportList,
                {players = a1.state.players}
            ),
            Watcher = Roact.createElement(
                PageNavigationWatcher,
                {
                    desiredPage = "Report",
                    onNavigateTo = function() -- Line: 46; upvalues: a1 (val), getReportablePlayers (upval)
                        a1:setState({players = getReportablePlayers()})
                    end,
                }
            ),
        }
    )
end

return v1