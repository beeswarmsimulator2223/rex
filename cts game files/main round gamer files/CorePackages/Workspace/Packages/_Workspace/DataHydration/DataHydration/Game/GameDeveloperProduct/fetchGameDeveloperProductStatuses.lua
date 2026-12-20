-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.GameDeveloperProduct.fetchGameDeveloperProductStatuses
-- Decompile time: 3.78 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local HttpRequest = require(Parent.HttpRequest)
local GameDeveloperProductUrlBuilder = require(script.Parent.GameDeveloperProductUrlBuilder)
local u17 = HttpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 18; upvalues: HttpRequest (val); types: a1: string, a2: string
        return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
})

local function parseStatusCounts(a1) -- Line: 23
    local v1
    local v2 = {}

    if typeof(a1) ~= "table" then
        return v2
    end

    for i, v in ipairs(a1) do
        if typeof(v) == "table" and v.actionArgs and v.receipt then
            for i2, i3 in ipairs(v.actionArgs) do
                if i3.Key == "productId" and i3.Value then
                    v1 = tostring(i3.Value)
                    v2[v1] = (v2[tostring(i3.Value)] or 0) + 1
                end
            end
        end
    end

    return v2
end

return {
    fetch = function(a1, a2)
        -- Line: 40
        -- upvalues: GameDeveloperProductUrlBuilder (val), u17 (val), parseStatusCounts (val)
        -- types: a1: string, a2: string
        return (u17(
            GameDeveloperProductUrlBuilder.buildStatusesUrl({playerId = a1, placeId = a2}),
            "GET"
        )):andThen(function(a1_2) -- Line: 42; upvalues: a1 (val), a2 (val), parseStatusCounts (upval)
            return {
                playerId = a1,
                placeId = a2,
                counts = parseStatusCounts(a1_2 and a1_2.responseBody),
            }
        end)
    end,
    _parseStatusCounts = parseStatusCounts,
}