-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.UniverseVotesController
-- Decompile time: 7.78 ms

local Parent = script:FindFirstAncestor("PlaceInfoRodux").Parent
local Promise = require(Parent.Promise)
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)

require(Parent.LuauPolyfill)

local Url = Http.Url
local u19 = {}
u19.__index = u19

function u19.new(a1) -- Line: 66; upvalues: HttpRequest (val), u19 (val); types: a1: function?
    local v1 = {}
    local v2 = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 70; upvalues: HttpRequest (upval); types: a1: string, a2: string, a3: table?
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })
    v1._universeVotes = {}
    v1._requestImpl = a1 or v2

    return (setmetatable(v1, u19))
end

function u19.upVotes(a1, a2) -- Line: 81; types: a1: table, a2: number
    return a1:_getVotes(a2, "upVotes")
end

function u19.downVotes(a1, a2) -- Line: 85; types: a1: table, a2: number
    return a1:_getVotes(a2, "downVotes")
end

function u19.rating(a1, a2) -- Line: 89; types: a1: table, a2: number
    return a1:_getVotes(a2, "rating")
end

function u19:_fetchUniversesVotes(a2) -- Line: 95; upvalues: Url (val); types: self: table, a2: table
    return self._requestImpl(
        string.format(
            "%sv1/games/votes?%s",
            Url.GAME_URL,
            (Url:makeQueryString({universeIds = a2}))
        ),
        "GET"
    )
end

function u19:getUniversesVotes(a2) -- Line: 108; upvalues: Promise (val); types: self: table, a2: table
    local v1 = Promise.new(function(a1, a2_2) -- Line: 111; upvalues: self (val), a2 (val)
        ((self:_fetchUniversesVotes(a2)):andThen(function(a1_2)
            -- Line: 113
            -- upvalues: a1 (val), self (upval)
            -- types: a1_2: table
            if a1_2 and a1_2.responseBody then
                local v1, v2
                local v3 = {}
                local v4 = nil
                local v5 = nil

                for i, j in a1_2.responseBody.data, v4, v5 do
                    v1 = if j.upVotes + j.downVotes ~= 0 then
                        j.upVotes / (j.upVotes + j.downVotes)
                    else
                        0
                    v2 = {
                        universeId = j.id,
                        upVotes = j.upVotes,
                        downVotes = j.downVotes,
                        rating = v1,
                    }
                    v3[j.id] = v2
                    self._universeVotes[j.id] = v2
                end

                a1(v3)

                return
            end

            a1(nil)
        end)):catch(function(a1) -- Line: 140; upvalues: a2_2 (val)
            a2_2(a1)
        end)
    end)
    local v2 = {}

    for i, j in a2 do
        if not self._universeVotes[j] then
            self._universeVotes[j] = (v1:andThen(function(a1) -- Line: 152; upvalues: j (val); types: a1: table
                return a1[j]
            end))
            v2[j] = self._universeVotes[j]
        else
            v2[j] = (Promise.resolve(self._universeVotes[j]))
        end
    end

    return v2
end

function u19:_getVotes(a2, a3) -- Line: 162; upvalues: Promise (val); types: self: table, a2: number, a3: string
    if self._universeVotes[a2] and self._universeVotes[a2][a3] then
        return Promise.resolve(self._universeVotes[a2][a3])
    end

    if self._universeVotes[a2] then
        return self._universeVotes[a2]:andThen(function(a1)
            -- Line: 169
            -- upvalues: self (val), a2 (val), a3 (val)
            -- types: a1: table
            return self._universeVotes[a2][a3]
        end)
    end

    return ((self:getUniversesVotes({a2}))[a2]:andThen(function(a1)
        -- Line: 174
        -- upvalues: a3 (val)
        -- types: a1: table
        return a1[a3]
    end))
end

u19.default = u19.new()

return u19