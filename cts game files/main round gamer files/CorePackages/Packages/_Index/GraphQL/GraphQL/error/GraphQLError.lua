-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.error.GraphQLError
-- Decompile time: 7.96 ms

local Parent_2 = script.Parent.Parent
local language = Parent_2.language
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local HttpService = game:GetService("HttpService")
local isObjectLike = require(Parent_2.jsutils.isObjectLike).isObjectLike

require(language.ast)
require(language.source)

local getLocation = (require(language.location)).getLocation
local printLocation_2 = require(language.printLocation)
local printLocation = printLocation_2.printLocation
local printSourceLocation = printLocation_2.printSourceLocation
local printError = nil
local undefinedIfEmpty = nil
local v1 = {__index = Error}
local u41 = setmetatable(
    {},
    v1
)
u41.__index = u41

function u41.__tostring(a1) -- Line: 45; upvalues: printError (ref)
    return printError(a1)
end

function u41.new(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 124
    -- upvalues: Error (val), undefinedIfEmpty (ref), Array (val), getLocation (val), isObjectLike (val), Object (val)
    -- upvalues: u41 (val)
    -- types: a1: string, a7: table?
    local v1 = Error.new(a1)
    v1.name = "GraphQLError"
    v1.originalError = a6
    v1.nodes = undefinedIfEmpty(
        if Array.isArray(a2) then a2 else if not a2 then nil else {a2}
    )
    local v2 = {}

    if v1.nodes then
        local loc

        for i, v in ipairs(v1.nodes) do
            loc = v.loc

            if loc ~= nil then
                table.insert(v2, loc)
            end
        end
    end

    v2 = undefinedIfEmpty(v2)
    v1.source = if not a3 then if v2 ~= nil then v2[1].source else nil else a3
    v1.positions = if not a4 then
        if v2 then
            Array.map(
                v2,
                function(a1) -- Line: 165
                    return a1.start
                end
            )
        else
            nil
    else
        a4
    v1.locations = if not a4 then
        if not v2 then
            nil
        else
            Array.map(
                v2,
                function(a1) -- Line: 174; upvalues: getLocation (upval)
                    return getLocation(a1.source, a1.start)
                end
            )
    else
        if a3 then
            Array.map(
                a4,
                function(a1) -- Line: 170; upvalues: getLocation (upval), a3 (val)
                    return getLocation(a3, a1)
                end
            )
        else
            if not v2 then
                nil
            else
                Array.map(
                    v2,
                    function(a1) -- Line: 174; upvalues: getLocation (upval)
                        return getLocation(a1.source, a1.start)
                    end
                )
    v1.path = a5 or nil
    local extensions = if a6 then a6.extensions else nil

    if a7 ~= nil or not isObjectLike(extensions) then
        v1.extensions = a7 or nil
    else
        v1.extensions = Object.assign(
            {},
            extensions
        )
    end

    if a6 and a6.stack then
        v1.stack = a6.stack
    end

    return (setmetatable(v1, u41))
end

function u41.toString(a1) -- Line: 209; upvalues: printError (ref)
    return printError(a1)
end

function u41.toJSON(a1) -- Line: 214; upvalues: Array (val), HttpService (val)
    local v1 = {"message"}

    if a1.locations ~= nil then
        table.insert(v1, "locations")
    end

    if a1.path ~= nil then
        table.insert(v1, "path")
    end

    if a1.extensions ~= nil then
        table.insert(v1, "extensions")
    end

    return "{"
        .. (Array.join(
            Array.map(
                v1,
                function(a1_2) -- Line: 231; upvalues: HttpService (upval), a1 (val)
                    return (HttpService:JSONEncode(a1_2)) .. ":" .. HttpService:JSONEncode(a1[a1_2])
                end
            ),
            ","
        ))
            .. "}"
end

function undefinedIfEmpty(a1) -- Line: 239
    if a1 ~= nil and #a1 ~= 0 then
        return a1
    end

    return nil
end

function printError(a1) -- Line: 243; upvalues: printLocation (val), printSourceLocation (val); types: a1: table
    local v1
    local message = a1.message

    if a1.nodes == nil then
        if a1.source ~= nil and a1.locations ~= nil then
            for i = 1, #a1.locations do
                message = message
                    .. "\n\n" .. printSourceLocation(a1.source, a1.locations[i])
            end
        end

        return message
    end

    local v2 = #a1.nodes

    for j = 1, v2 do
        v1 = a1.nodes[j]

        if v1.loc ~= nil then
            message = message .. "\n\n" .. printLocation(v1.loc)
        end
    end

    return message
end

return {printError = printError, GraphQLError = u41}