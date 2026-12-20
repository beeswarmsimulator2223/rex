-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayabilityRodux.PlayabilityRodux.PlayabilityStatus.ApiFetchPlayabilityStatus
-- Decompile time: 4.63 ms

local PlayabilityRodux = script:FindFirstAncestor("PlayabilityRodux")
local Parent = PlayabilityRodux.Parent
local Promise = require(Parent.Promise)
local Result = require(Parent.Result)
local PerformFetch = require(Parent.Http).PerformFetch
local GamesMultigetPlayabilityStatus = require(PlayabilityRodux.PlayabilityStatus.GamesMultigetPlayabilityStatus)
local SetPlayabilityStatus = require(PlayabilityRodux.PlayabilityStatus.SetPlayabilityStatus)
local PlayabilityStatusModel = require(PlayabilityRodux.PlayabilityStatus.PlayabilityStatusModel)
local Logger = require(PlayabilityRodux.Logger)

local function keyMapper(a1) -- Line: 15
    return "luaapp.gamesapi.playabilitystatus." .. a1
end

return {
    KeyMapper = keyMapper,
    Fetch = function(a1, a2)
        -- Line: 23
        -- upvalues: PerformFetch (val), keyMapper (val), GamesMultigetPlayabilityStatus (val), Result (val)
        -- upvalues: PlayabilityStatusModel (val), SetPlayabilityStatus (val), Logger (val), Promise (val)
        assert(type(a2) == "table", "ApiFetchPlayabilityStatus thunk expects universeIds to be a table")
        assert(#a2 > 0, "ApiFetchPlayabilityStatus thunk expects universeIds count to be greater than 0")
        assert(#a2 <= 100, "ApiFetchPlayabilityStatus thunk expects universeIds count to not exceed " .. 100)

        return PerformFetch.Batch(
            a2,
            keyMapper,
            function(a1_2, a2)
                -- Line: 31
                -- upvalues: GamesMultigetPlayabilityStatus (upval), a1 (val), Result (upval)
                -- upvalues: PlayabilityStatusModel (upval), SetPlayabilityStatus (upval), Logger (upval)
                -- upvalues: Promise (upval)
                return (GamesMultigetPlayabilityStatus(a1, a2)):andThen(
                    function(a1)
                        -- Line: 32
                        -- upvalues: a2 (val), Result (upval), PlayabilityStatusModel (upval), a1_2 (val)
                        -- upvalues: SetPlayabilityStatus (upval), Logger (upval), Promise (upval)
                        local v1
                        local u1 = {}

                        for i, v in ipairs(a2) do
                            v1 = "luaapp.gamesapi.playabilitystatus." .. v
                            u1[v1] = (Result.new(false, nil))
                        end

                        local responseBody = a1 and a1.responseBody

                        if responseBody == nil then
                            Logger:warning("Response from GameGetVotes is malformed!")
                        else
                            local u18 = {}

                            for k, i2 in pairs(responseBody) do
                                ((PlayabilityStatusModel.fromJsonData(i2)):match(function(a1)
                                    -- Line: 45
                                    -- upvalues: u18 (val), u1 (val), i2 (val), Result (upval)
                                    u18[a1.universeId] = a1
                                    local v1 = "luaapp.gamesapi.playabilitystatus."
                                        .. (tostring(i2.universeId))
                                    u1[v1] = (Result.new(true, nil))
                                end)):matchError(function(a1) -- Line: 49
                                    warn(a1)
                                end)
                            end

                            if next(u18) then
                                a1_2:dispatch((SetPlayabilityStatus(u18)))
                            end
                        end

                        return Promise.resolve(u1)
                    end,
                    function(a1) -- Line: 62; upvalues: a2 (val), Result (upval), Promise (upval)
                        local v1
                        local v2 = {}

                        for i, v in ipairs(a2) do
                            v1 = "luaapp.gamesapi.playabilitystatus." .. v
                            v2[v1] = (Result.new(false, nil))
                        end

                        return Promise.resolve(v2)
                    end
                )
            end
        )
    end,
    GetFetchingStatus = function(a1, a2) -- Line: 72; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.gamesapi.playabilitystatus." .. a2)
    end,
}