-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.SetupFunctions.requestGameNameAndDescription
-- Decompile time: 1.21 ms

local HttpRbxApiService = game:GetService("HttpRbxApiService")
local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local SetGameNameAndDescription = require(Parent.Actions.SetGameNameAndDescription)
local u22 = require(Parent.Network.httpRequest)(HttpRbxApiService)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription

return function(a1) -- Line: 13; upvalues: GetGameNameAndDescription (val), u22 (val), SetGameNameAndDescription (val)
    if game.GameId == 0 then
        return
    end

    ;((GetGameNameAndDescription(u22, game.GameId)):andThen(function(a1_2)
        -- Line: 18
        -- upvalues: a1 (val), SetGameNameAndDescription (upval)
        a1:dispatch((SetGameNameAndDescription(a1_2.Name, a1_2.Description)))
    end)):catch(function() -- Line: 20
        warn("Unable to retrieve game name for in game menu")
    end)
end