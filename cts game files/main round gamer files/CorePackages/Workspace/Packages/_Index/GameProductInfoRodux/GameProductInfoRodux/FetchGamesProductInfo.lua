-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux.FetchGamesProductInfo
-- Decompile time: 4.04 ms

local GameProductInfoRodux = script:FindFirstAncestor("GameProductInfoRodux")
local Parent = GameProductInfoRodux.Parent
local Promise = require(Parent.Promise)
local Result = require(Parent.Result)
local PerformFetch = require(Parent.Http).PerformFetch
local Logging = require(Parent.AppCommonLib).Logging
local SetGamesProductInfo = require(GameProductInfoRodux.SetGamesProductInfo)
local GamesGetProductInfo = require(GameProductInfoRodux.GamesGetProductInfo)
local GameProductInfo = require(GameProductInfoRodux.GameProductInfo)
local v1 = {}

local function u30(a1) -- Line: 16
    return "luaapp.gamesapi.games-product-info." .. a1
end

v1.KeyMapper = u30

function v1.Fetch(a1, a2)
    -- Line: 22
    -- upvalues: PerformFetch (val), u30 (val), GamesGetProductInfo (val), Result (val), GameProductInfo (val)
    -- upvalues: Logging (val), SetGamesProductInfo (val), Promise (val)
    assert(type(a2) == "table", "FetchGamesProductInfo thunk expects universeIds to be a table")
    assert(#a2 > 0, "FetchGamesProductInfo thunk expects universeIds count to be greater than 0")
    assert(#a2 <= 100, "FetchGamesProductInfo thunk expects universeIds count to not exceed " .. 100)

    return PerformFetch.Batch(
        a2,
        u30,
        function(a1_2, a2)
            -- Line: 30
            -- upvalues: GamesGetProductInfo (upval), a1 (val), Result (upval), GameProductInfo (upval), Logging (upval)
            -- upvalues: SetGamesProductInfo (upval), Promise (upval)
            return (GamesGetProductInfo(a1, a2)):andThen(
                function(a1)
                    -- Line: 31
                    -- upvalues: a2 (val), Result (upval), GameProductInfo (upval), Logging (upval), a1_2 (val)
                    -- upvalues: SetGamesProductInfo (upval), Promise (upval)
                    local v1
                    local u1 = {}

                    for i, v in ipairs(a2) do
                        v1 = "luaapp.gamesapi.games-product-info." .. v
                        u1[v1] = (Result.new(false, nil))
                    end

                    local responseBody = a1 and a1.responseBody and a1.responseBody.data

                    if responseBody == nil then
                        Logging.warn("Response from GamesGetProductInfo is malformed!")
                    else
                        local u20 = {}

                        for i2, i3 in ipairs(responseBody) do
                            ((GameProductInfo.fromJsonData(i3)):match(function(a1)
                                -- Line: 42
                                -- upvalues: u20 (val), u1 (val), Result (upval)
                                u20[a1.universeId] = a1
                                local v1 = "luaapp.gamesapi.games-product-info." .. a1.universeId
                                u1[v1] = (Result.new(true, nil))
                            end)):matchError(function(a1) -- Line: 46; upvalues: Logging (upval)
                                Logging.warn(a1)
                            end)
                        end

                        if next(u20) then
                            a1_2:dispatch((SetGamesProductInfo(u20)))
                        end
                    end

                    return Promise.resolve(u1)
                end,
                function(a1) -- Line: 59; upvalues: a2 (val), Result (upval), Promise (upval)
                    local v1
                    local v2 = {}

                    for i, v in ipairs(a2) do
                        v1 = "luaapp.gamesapi.games-product-info." .. v
                        v2[v1] = (Result.new(false, nil))
                    end

                    return Promise.resolve(v2)
                end
            )
        end
    )
end

function v1.GetFetchingStatus(a1, a2) -- Line: 69; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.gamesapi.games-product-info." .. a2)
end

return v1