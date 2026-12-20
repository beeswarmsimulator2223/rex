-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GamePass.fetchGamePasses
-- Decompile time: 1.40 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)

require(script.Parent.GamePassStoreTypes)

local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)
local u22 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 15; upvalues: HttpRequest (val); types: a1: string, a2: string
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
})

return function(a1) -- Line: 20; upvalues: GamePassUrlBuilder (val), u22 (val); types: a1: string
    return (u22(
        GamePassUrlBuilder.buildGamePassesUrl({universeId = a1}),
        "GET"
    )):andThen(function(a1_2) -- Line: 22; upvalues: a1 (val)
        return {
            universeId = a1,
            gamePasses = a1_2.responseBody and a1_2.responseBody.gamePasses or {},
        }
    end)
end