-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Playability.fetchPlayability
-- Decompile time: 0.80 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)
local Url = Http.Url

return function(a1) -- Line: 11; upvalues: Url (val), HttpRequest (val); types: a1: table
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 17; upvalues: HttpRequest (upval); types: a1: string, a2: string
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })(string.format("%sv1/games/multiget-playability-status?universeIds=%s", Url.GAME_URL, (table.concat(a1, ","))), "GET")
end