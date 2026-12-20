-- Script path: game:GetService("CorePackages").Packages._Index.GraphqlTag.GraphqlTag.gqlTag
-- Decompile time: 6.76 ms

local Parent = script.Parent.Parent
local parse = (require(Parent.GraphQL)).parse
local LuauPolyfill = require(Parent.LuauPolyfill)
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local String = LuauPolyfill.String
local Object = LuauPolyfill.Object
local Array = LuauPolyfill.Array
local console = LuauPolyfill.console
local u18 = Map.new(nil)
local u21 = Map.new(nil)
local u22 = true
local u23 = false

local function normalize(a1) -- Line: 30; upvalues: String (val); types: a1: string
    return String.trim((a1:gsub(",+%s+", " ")))
end

local function cacheKeyFromLoc(a1) -- Line: 35; upvalues: normalize (val); types: a1: table
    return normalize(a1.source.body:sub(a1.start, a1._end))
end

local function processFragments(a1)
    -- Line: 39
    -- upvalues: Set (val), String (val), u21 (val), u22 (ref), console (val), Object (val)
    local loc, v1, v2, v3, value
    local v4 = Set.new(nil)
    local v5 = {}
    local v6 = #a1.definitions

    for i = 1, v6 do
        v1 = a1.definitions[i]

        if v1.kind ~= "FragmentDefinition" then
            table.insert(v5, v1)
        else
            value = v1.name.value
            loc = v1.loc
            v2 = String.trim(((loc.source.body:sub(loc.start, loc._end)):gsub(",+%s+", " ")))
            v3 = u21:get(value)

            if not v3 or v3:has(v2) then
                if not v3 then
                    u21:set(value, (Set.new()))
                end
            elseif u22 then
                console.warn("Warning: fragment with name " .. value .. " already exists.\ngraphql-tag enforces all fragment names across your application to be unique; read more about\nthis in the docs: http://dev.apollodata.com/core/fragments.html#unique-names")
            end

            v3:add(v2)

            if not v4:has(v2) then
                v4:add(v2)
                table.insert(v5, v1)
            end
        end
    end

    return Object.assign(
        {},
        a1,
        {definitions = v5}
    )
end

local function stripLoc(a1) -- Line: 83; upvalues: Set (val), Object (val), Array (val)
    local v1, v2, v3
    local v4 = Set.new(nil)
    local v5 = #v4

    for i = 1, v5 do
        v2 = v4[i]

        if v2.loc then
            v4:delete(v2.loc)
        end

        v3 = #Object.keys(v2)

        for j = 1, v3 do
            v1 = v2[tostring((Object.keys(v2))[j])]

            if v1 and typeof(v1) == "table" and not Array.isArray(v1) then
                v4:add(v1)
            end
        end
    end

    local loc_2 = a1.loc

    if loc_2 then
        loc_2.startToken = nil
        loc_2.endToken = nil
    end

    return a1
end

local function parseDocument(a1)
    -- Line: 107
    -- upvalues: String (val), u18 (val), parse (val), u23 (ref), stripLoc (val), processFragments (val)
    -- types: a1: string
    local v1 = String.trim((a1:gsub(",+%s+", " ")))

    if not u18:has(v1) then
        local v2 = parse(
            a1,
            {experimentalFragmentVariables = u23}
        )

        if not v2 or v2.kind ~= "Document" then
            error("Not a valid GraphQL document.")
        end

        u18:set(v1, (stripLoc((processFragments(v2)))))
    end

    return (u18:get(v1))
end

local function gql(a1) -- Line: 130; upvalues: parseDocument (val)
    if typeof(a1) == "string" then
        return (parseDocument(a1))
    end

    if typeof(a1) == "table" and a1.kind == "Document" then
        return a1
    end

    error("graphql-tag-lua does not currently support non-strings or Fragments. Please file an issue or PR if you need this feature added.")
end

function resetCaches() -- Line: 159; upvalues: u18 (val), u21 (val)
    u18:clear()
    u21:clear()
end

function disableFragmentWarnings() -- Line: 164; upvalues: u22 (ref)
    u22 = false
end

function enableExperimentalFragmentVariables() -- Line: 168; upvalues: u23 (ref)
    u23 = true
end

function disableExperimentalFragmentVariables() -- Line: 172; upvalues: u23 (ref)
    u23 = false
end

local v1 = {
    gql = gql,
    resetCaches = resetCaches,
    disableFragmentWarnings = disableFragmentWarnings,
    enableExperimentalFragmentVariables = enableExperimentalFragmentVariables,
    disableExperimentalFragmentVariables = disableExperimentalFragmentVariables,
}

return {
    default = gql,
    gql = gql,
    resetCaches = v1.resetCaches,
    disableFragmentWarnings = v1.disableFragmentWarnings,
    enableExperimentalFragmentVariables = v1.enableExperimentalFragmentVariables,
    disableExperimentalFragmentVariables = v1.disableExperimentalFragmentVariables,
}