-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Thunks.GetGameName
-- Decompile time: 2.25 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Promise = require(CorePackages.Packages.Promise)
local u30 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local Parent = script.Parent.Parent
local SetGameName = require(Parent.Actions.SetGameName)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local Parent_4 = script.Parent.Parent

if require(Parent_4.Flags.FFlagTopBarDeprecateGameInfoRodux) then
    return nil
end

return function(a1)
    -- Line: 28
    -- upvalues: Promise (val), GetGameNameAndDescription (val), u30 (val), SetGameName (val)
    if game.GameId == 0 then
        return Promise.resolve()
    end

    return (GetGameNameAndDescription(u30, game.GameId)):andThen(
        function(a1_2) -- Line: 33; upvalues: a1 (val), SetGameName (upval)
            a1:dispatch((SetGameName(a1_2.Name)))
            return a1_2.Name
        end,
        function() -- Line: 37; upvalues: Promise (upval)
            warn("Unable to get game name for Gamepad Menu")
            return Promise.reject()
        end
    )
end