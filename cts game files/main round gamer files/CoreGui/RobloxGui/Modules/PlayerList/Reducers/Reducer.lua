-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.Reducer
-- Decompile time: 2.50 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local DisplayOptions = require(script.Parent.DisplayOptions)
local ScreenSize = require(script.Parent.ScreenSize)
local Settings = require(script.Parent.Settings)
local GameStats = require(script.Parent.GameStats)
local Teams = require(script.Parent.Teams)
local TeamNames = require(script.Parent.TeamNames)
local TeamColors = require(script.Parent.TeamColors)
local Players = require(script.Parent.Players)
local PlayerStats = require(script.Parent.PlayerStats)
local PlayerTeam = require(script.Parent.PlayerTeam)
local PlayerIconInfo = require(script.Parent.PlayerIconInfo)
local PlayerRelationship = require(script.Parent.PlayerRelationship)
local PlayerDropDown = require(script.Parent.PlayerDropDown)
local PlayerKeys = require(script.Parent.PlayerKeys)
local FFlagPlayerListDropDownGuardMissingRelationship = require(script.Parent.Parent.Flags.FFlagPlayerListDropDownGuardMissingRelationship)
local u88 = Rodux.combineReducers({
    displayOptions = DisplayOptions,
    screenSize = ScreenSize,
    settings = Settings,
    gameStats = GameStats,
    teams = Teams,
    teamNames = TeamNames,
    teamColors = TeamColors,
    players = Players,
    playerStats = PlayerStats,
    playerTeam = PlayerTeam,
    playerIconInfo = PlayerIconInfo,
    playerRelationship = PlayerRelationship,
    playerDropDown = PlayerDropDown,
})

return function(a1, a2)
    -- Line: 45
    -- upvalues: u88 (val), PlayerKeys (val), FFlagPlayerListDropDownGuardMissingRelationship (val)
    local v1 = u88(a1, a2)
    v1.playerKeys = PlayerKeys(a1 and a1.playerKeys or nil, a2, v1)

    if FFlagPlayerListDropDownGuardMissingRelationship then
        local selectedPlayer = v1.playerDropDown.selectedPlayer

        if selectedPlayer and v1.playerRelationship[selectedPlayer.UserId] == nil then
            v1.playerDropDown = {isVisible = false}
        end
    end

    return v1
end