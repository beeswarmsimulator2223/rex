-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.__tests__.starWarsData
-- Decompile time: 2.39 ms

local Parent = script.Parent.Parent.Parent
require(Parent.LuauPolyfill)

local Array = require(Parent.LuauPolyfill).Array
local Promise = require(Parent.Promise)
local u14 = {
    type = "Human",
    id = "1000",
    name = "Luke Skywalker",
    homePlanet = "Tatooine",
    friends = {"1002", "1003", "2000", "2001"},
    appearsIn = {4, 5, 6},
}
local v1 = {
    type = "Human",
    id = "1001",
    name = "Darth Vader",
    homePlanet = "Tatooine",
    friends = {"1004"},
    appearsIn = {4, 5, 6},
}
local v2 = {
    type = "Human",
    id = "1002",
    name = "Han Solo",
    friends = {"1000", "1003", "2001"},
    appearsIn = {4, 5, 6},
}
local v3 = {
    type = "Human",
    id = "1003",
    name = "Leia Organa",
    homePlanet = "Alderaan",
    friends = {"1000", "1002", "2000", "2001"},
    appearsIn = {4, 5, 6},
}
local v4 = {
    type = "Human",
    id = "1004",
    name = "Wilhuff Tarkin",
    friends = {"1001"},
    appearsIn = {4},
}
local u55 = {
    [u14.id] = u14,
    [v1.id] = v1,
    [v2.id] = v2,
    [v3.id] = v3,
    [v4.id] = v4,
}
local v5 = {
    type = "Droid",
    id = "2000",
    name = "C-3PO",
    primaryFunction = "Protocol",
    friends = {"1000", "1002", "1003", "2001"},
    appearsIn = {4, 5, 6},
}
local u71 = {
    type = "Droid",
    id = "2001",
    name = "R2-D2",
    primaryFunction = "Astromech",
    friends = {"1000", "1002", "1003"},
    appearsIn = {4, 5, 6},
}
local u80 = {[v5.id] = v5, [u71.id] = u71}

local function getCharacter(a1) -- Line: 135; upvalues: Promise (val), u55 (val), u80 (val); types: a1: string
    return Promise.resolve(u55[a1] or u80[a1])
end

return {
    getHuman = function(a1) -- Line: 165; upvalues: u55 (val); types: a1: string
        return u55[a1]
    end,
    getCharacter = getCharacter,
    getDroid = function(a1) -- Line: 172; upvalues: u80 (val); types: a1: string
        return u80[a1]
    end,
    getFriends = function(a1) -- Line: 143; upvalues: Array (val), getCharacter (val); types: a1: table
        return Array.map(
            a1.friends,
            function(a1) -- Line: 145; upvalues: getCharacter (upval)
                return getCharacter(a1)
            end
        )
    end,
    getHero = function(a1) -- Line: 153; upvalues: u14 (val), u71 (val); types: a1: number
        if a1 == 5 then
            return u14
        end

        return u71
    end,
}