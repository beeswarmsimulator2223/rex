-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.__tests__.starWarsSchema
-- Decompile time: 6.72 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local invariant = require(Parent_2.jsutils.invariant).invariant
local GraphQLSchema = (require(Parent_2.type.schema)).GraphQLSchema
local GraphQLString = require(Parent_2.type.scalars).GraphQLString
local definition = require(Parent_2.type.definition)
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local GraphQLEnumType = definition.GraphQLEnumType
local GraphQLInterfaceType = definition.GraphQLInterfaceType
local GraphQLObjectType = definition.GraphQLObjectType
local starWarsData = require(script.Parent.starWarsData)
local getFriends = starWarsData.getFriends
local getHero = starWarsData.getHero
local getHuman = starWarsData.getHuman
local getDroid = starWarsData.getDroid
local u42 = nil
local u43 = nil
local u44 = nil
local u59 = GraphQLEnumType.new({
    name = "Episode",
    description = "One of the films in the Star Wars Trilogy",
    values = Map.new({
        {"NEW_HOPE", {value = 4, description = "Released in 1977."}},
        {"EMPIRE", {value = 5, description = "Released in 1980."}},
        {"JEDI", {value = 6, description = "Released in 1983."}},
    }),
})
u42 = GraphQLInterfaceType.new({
    name = "Character",
    description = "A character in the Star Wars Trilogy",
    fields = function()
        -- Line: 127
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLList (val), u42 (ref), u59 (val)
        local new = Map.new
        local v1 = {}
        local v2 = {
            "id",
            {
                description = "The id of the character.",
                type = GraphQLNonNull.new(GraphQLString),
            },
        }
        local v3 = {
            "friends",
            {
                description = "The friends of the character, or an empty list if they have none.",
                type = GraphQLList.new(u42),
            },
        }
        local v4 = {
            "appearsIn",
            {description = "Which movies they appear in.", type = GraphQLList.new(u59)},
        }
        v1[1] = v2
        v1[2] = {"name", {description = "The name of the character.", type = GraphQLString}}
        v1[3] = v3
        v1[4] = v4
        v1[5] = {"secretBackstory", {description = "All secrets about their past.", type = GraphQLString}}

        return new(v1)
    end,
    resolveType = function(a1) -- Line: 166; upvalues: u43 (ref), u44 (ref)
        if a1.type == "Human" then
            return u43.name
        end

        if a1.type == "Droid" then
            return u44.name
        end

        assert(false)
    end,
})
u43 = GraphQLObjectType.new({
    name = "Human",
    description = "A humanoid creature in the Star Wars universe.",
    fields = function()
        -- Line: 195
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLList (val), u42 (ref)
        -- upvalues: getFriends (val), u59 (val), Error (val)
        local new = Map.new
        local v1 = {}
        local v2 = {
            "id",
            {description = "The id of the human.", type = GraphQLNonNull.new(GraphQLString)},
        }
        local v3 = {
            "friends",
            {
                description = "The friends of the human, or an empty list if they have none.",
                type = GraphQLList.new(u42),
                resolve = function(a1) -- Line: 216; upvalues: getFriends (upval)
                    return getFriends(a1)
                end,
            },
        }
        local v4 = {
            "appearsIn",
            {description = "Which movies they appear in.", type = GraphQLList.new(u59)},
        }
        local v5 = {
            "secretBackstory",
            {
                description = "Where are they from and how they came to be who they are.",
                type = GraphQLString,
                resolve = function() -- Line: 240; upvalues: Error (upval)
                    error(Error("secretBackstory is secret."))
                end,
            },
        }
        v1[1] = v2
        v1[2] = {"name", {description = "The name of the human.", type = GraphQLString}}
        v1[3] = v3
        v1[4] = v4
        v1[5] = {
            "homePlanet",
            {description = "The home planet of the human, or null if unknown.", type = GraphQLString},
        }
        v1[6] = v5

        return new(v1)
    end,
    interfaces = {u42},
})
u44 = GraphQLObjectType.new({
    name = "Droid",
    description = "A mechanical creature in the Star Wars universe.",
    fields = function()
        -- Line: 266
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLList (val), u42 (ref)
        -- upvalues: getFriends (val), u59 (val), Error (val)
        local new = Map.new
        local v1 = {}
        local v2 = {
            "id",
            {description = "The id of the droid.", type = GraphQLNonNull.new(GraphQLString)},
        }
        local v3 = {
            "friends",
            {
                description = "The friends of the droid, or an empty list if they have none.",
                type = GraphQLList.new(u42),
                resolve = function(a1) -- Line: 287; upvalues: getFriends (upval)
                    return getFriends(a1)
                end,
            },
        }
        local v4 = {
            "appearsIn",
            {description = "Which movies they appear in.", type = GraphQLList.new(u59)},
        }
        local v5 = {
            "secretBackstory",
            {
                description = "Construction date and the name of the designer.",
                type = GraphQLString,
                resolve = function() -- Line: 304; upvalues: Error (upval)
                    error(Error("secretBackstory is secret."))
                end,
            },
        }
        v1[1] = v2
        v1[2] = {"name", {description = "The name of the droid.", type = GraphQLString}}
        v1[3] = v3
        v1[4] = v4
        v1[5] = v5
        v1[6] = {
            "primaryFunction",
            {description = "The primary function of the droid.", type = GraphQLString},
        }

        return new(v1)
    end,
    interfaces = {u42},
})

return {
    StarWarsSchema = GraphQLSchema.new({
        query = GraphQLObjectType.new({
            name = "Query",
            fields = function()
                -- Line: 337
                -- upvalues: Map (val), u42 (ref), u59 (val), getHero (val), u43 (ref), GraphQLNonNull (val)
                -- upvalues: GraphQLString (val), getHuman (val), u44 (ref), getDroid (val)
                return Map.new({
                    {
                        "hero",
                        {
                            type = u42,
                            args = {
                                episode = {
                                    description = "If omitted, returns the hero of the whole saga. If provided, returns the hero of that particular episode.",
                                    type = u59,
                                },
                            },
                            resolve = function(a1, a2) -- Line: 349; upvalues: getHero (upval)
                                return getHero(a2.episode)
                            end,
                        },
                    },
                    {
                        "human",
                        {
                            type = u43,
                            args = {
                                id = {
                                    description = "id of the human",
                                    type = GraphQLNonNull.new(GraphQLString),
                                },
                            },
                            resolve = function(a1, a2) -- Line: 364; upvalues: getHuman (upval)
                                return getHuman(a2.id)
                            end,
                        },
                    },
                    {
                        "droid",
                        {
                            type = u44,
                            args = {
                                id = {
                                    description = "id of the droid",
                                    type = GraphQLNonNull.new(GraphQLString),
                                },
                            },
                            resolve = function(a1, a2) -- Line: 379; upvalues: getDroid (upval)
                                return getDroid(a2.id)
                            end,
                        },
                    },
                })
            end,
        }),
        types = {u43, u44},
    }),
}