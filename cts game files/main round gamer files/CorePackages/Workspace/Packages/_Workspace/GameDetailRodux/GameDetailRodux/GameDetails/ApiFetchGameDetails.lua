-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.GameDetails.ApiFetchGameDetails
-- Decompile time: 6.08 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Promise = require(Parent.Promise)
local ArgCheck = require(Parent.ArgCheck)
local Result = require(Parent.Result)
local PerformFetch = require(Parent.Http).PerformFetch
local GamesMultigetDetails = require(script.Parent.GamesMultigetDetails)
local AddGameDetails = require(GameDetailRodux.GameDetails.AddGameDetails)
local SetGameDetailError = require(GameDetailRodux.GameDetails.SetGameDetailError)
local GameDetailModel = require(GameDetailRodux.GameDetails.GameDetailModel)
local EnumGameDetailErrorTypes = require(Parent.DiscoveryTypes).EnumGameDetailErrorTypes
local Logger = require(GameDetailRodux.Logger)
local v1 = {}

local function u44(a1) -- Line: 20
    return "luaapp.gamesapi.games." .. a1
end

v1.KeyMapper = u44

function v1.GetFetchingStatus(a1, a2) -- Line: 26; upvalues: PerformFetch (val)
    return PerformFetch.GetStatus(a1, "luaapp.gamesapi.games." .. a2)
end

function v1.Fetch(a1, a2)
    -- Line: 30
    -- upvalues: ArgCheck (val), PerformFetch (val), u44 (val), GamesMultigetDetails (val), GameDetailModel (val)
    -- upvalues: Result (val), SetGameDetailError (val), EnumGameDetailErrorTypes (val), AddGameDetails (val)
    -- upvalues: Logger (val), Promise (val)
    ArgCheck.isType(a2, "table", "ApiFetchGameDetails: universeIds")
    return PerformFetch.Batch(
        a2,
        u44,
        function(a1_2, a2)
            -- Line: 33
            -- upvalues: GamesMultigetDetails (upval), a1 (val), GameDetailModel (upval), Result (upval)
            -- upvalues: SetGameDetailError (upval), EnumGameDetailErrorTypes (upval), AddGameDetails (upval)
            -- upvalues: Logger (upval), Promise (upval)
            return (GamesMultigetDetails(a1, a2)):andThen(
                function(a1)
                    -- Line: 34
                    -- upvalues: GameDetailModel (upval), Result (upval), a2 (val), a1_2 (val)
                    -- upvalues: SetGameDetailError (upval), EnumGameDetailErrorTypes (upval), AddGameDetails (upval)
                    -- upvalues: Logger (upval), Promise (upval)
                    local v1 = {}
                    local responseBody = a1 and a1.responseBody and a1.responseBody.data

                    if responseBody == nil then
                        Logger:warning("Response from GamesMultigetDetails is malformed!")
                    else
                        local ExperienceUnavailable, v2, v3, v4
                        local v5 = {}

                        for i, v in ipairs(responseBody) do
                            v4 = GameDetailModel.fromJsonData(v)
                            v5[v4.id] = v4
                            v2 = "luaapp.gamesapi.games." .. v4.id
                            v1[v2] = (Result.new(true, v4))
                        end

                        for k, i2 in pairs(a2) do
                            if not v5[i2] then
                                v3 = SetGameDetailError
                                ExperienceUnavailable = EnumGameDetailErrorTypes.ExperienceUnavailable
                                v3 = v3(i2, ExperienceUnavailable)

                                a1_2:dispatch(v3)
                            end
                        end

                        if next(v5) then
                            a1_2:dispatch((AddGameDetails(v5)))
                        end
                    end

                    return Promise.resolve(v1)
                end,
                function(a1) -- Line: 61; upvalues: Promise (upval)
                    return Promise.resolve({})
                end
            )
        end
    )
end

return v1