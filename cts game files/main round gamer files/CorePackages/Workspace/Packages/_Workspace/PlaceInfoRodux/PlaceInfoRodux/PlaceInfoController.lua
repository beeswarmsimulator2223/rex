-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlaceInfoRodux.PlaceInfoRodux.PlaceInfoController
-- Decompile time: 6.27 ms

local Parent = script:FindFirstAncestor("PlaceInfoRodux").Parent
local Promise = require(Parent.Promise)
local Http = require(Parent.Http)
local HttpRequest = require(Parent.HttpRequest)

require(Parent.LuauPolyfill)

local Url = Http.Url
local u19 = {}
u19.__index = u19

function u19.new(a1) -- Line: 59; upvalues: HttpRequest (val), u19 (val); types: a1: function?
    local v1 = {}
    local v2 = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 63; upvalues: HttpRequest (upval); types: a1: string, a2: string, a3: table?
            return HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
        end,
    })
    v1._placeInfo = {}
    v1._requestImpl = a1 or v2

    return (setmetatable(v1, u19))
end

function u19.name(a1, a2) -- Line: 74; types: a1: table, a2: number
    return a1:_getInfo(a2, "name")
end

function u19.description(a1, a2) -- Line: 78; types: a1: table, a2: number
    return a1:_getInfo(a2, "description")
end

function u19.universeId(a1, a2) -- Line: 82; types: a1: table, a2: number
    return a1:_getInfo(a2, "universeId")
end

function u19:_fetchPlacesInfo(a2) -- Line: 88; upvalues: Url (val); types: self: table, a2: table
    return self._requestImpl(
        string.format(
            "%sv1/games/multiget-place-details?%s",
            Url.GAME_URL,
            (Url:makeQueryString({placeIds = a2}))
        ),
        "GET"
    )
end

function u19:getPlacesInfo(a2) -- Line: 101; upvalues: Promise (val); types: self: table, a2: table
    local v1 = Promise.new(function(a1, a2_2) -- Line: 102; upvalues: self (val), a2 (val)
        ((self:_fetchPlacesInfo(a2)):andThen(function(a1_2)
            -- Line: 104
            -- upvalues: a1 (val), self (upval)
            -- types: a1_2: table
            if a1_2 and a1_2.responseBody then
                local v1
                local v2 = {}

                for i, j in a1_2.responseBody do
                    v1 = {
                        universeId = j.universeId,
                        name = j.name,
                        description = j.description,
                    }
                    v2[j.placeId] = v1
                    self._placeInfo[j.placeId] = v1
                end

                a1(v2)

                return
            end

            a1(nil)
        end)):catch(function(a1) -- Line: 124; upvalues: a2_2 (val)
            a2_2(a1)
        end)
    end)
    local v2 = {}

    for i, j in a2 do
        if not self._placeInfo[j] then
            self._placeInfo[j] = (v1:andThen(function(a1) -- Line: 135; upvalues: j (val); types: a1: table
                return a1[j]
            end))
            v2[j] = self._placeInfo[j]
        else
            v2[j] = (Promise.resolve(self._placeInfo[j]))
        end
    end

    return v2
end

function u19:_getInfo(a2, a3) -- Line: 144; upvalues: Promise (val); types: self: table, a2: number, a3: string
    if self._placeInfo[a2] and self._placeInfo[a2][a3] then
        return Promise.resolve(self._placeInfo[a2][a3])
    end

    if self._placeInfo[a2] then
        return self._placeInfo[a2]:andThen(function(a1)
            -- Line: 151
            -- upvalues: self (val), a2 (val), a3 (val)
            -- types: a1: table
            return self._placeInfo[a2][a3]
        end)
    end

    return ((self:getPlacesInfo({a2}))[a2]:andThen(function(a1) -- Line: 156; upvalues: a3 (val); types: a1: table
        return a1[a3]
    end))
end

u19.default = u19.new()

return u19