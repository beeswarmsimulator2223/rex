-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.MoreMenu
-- Decompile time: 2.93 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent_2 = script.Parent.Parent

if require(Parent_2.Flags.FFlagTopBarDeprecateMoreMenuRodux) then
    return nil
end

local Actions = script.Parent.Parent.Actions
local SetMoreMenuOpen = require(Actions.SetMoreMenuOpen)
local SetBackpackOpen = require(Actions.SetBackpackOpen)
local SetEmotesOpen = require(Actions.SetEmotesOpen)
local SetLeaderboardOpen = require(Actions.SetLeaderboardOpen)
local SetEmotesEnabled = require(Actions.SetEmotesEnabled)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetMoreMenuOpen.name] = function(a1, a2) -- Line: 30; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {open = a2.open}
    )
end

v1[SetBackpackOpen.name] = function(a1, a2) -- Line: 36; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {open = false, backpackOpen = a2.open}
    )
end

v1[SetEmotesOpen.name] = function(a1, a2) -- Line: 43; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {open = false, emotesOpen = a2.open}
    )
end

v1[SetEmotesEnabled.name] = function(a1, a2) -- Line: 50; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {emotesEnabled = a2.enabled}
    )
end

v1[SetLeaderboardOpen.name] = function(a1, a2) -- Line: 56; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {open = false, leaderboardOpen = a2.open}
    )
end

return (createReducer(
    {
        open = false,
        backpackOpen = false,
        leaderboardOpen = false,
        emotesOpen = false,
        emotesEnabled = true,
    },
    v1
))