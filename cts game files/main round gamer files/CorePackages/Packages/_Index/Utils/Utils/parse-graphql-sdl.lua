-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["parse-graphql-sdl"]
-- Decompile time: 4.24 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local Kind = GraphQL.Kind
local parse = GraphQL.parse
local Source = GraphQL.Source
local visit = GraphQL.visit
local isTypeSystemDefinitionNode = GraphQL.isTypeSystemDefinitionNode
local print = GraphQL.print
local comments = require(script.Parent.comments)
local dedentBlockStringValue = comments.dedentBlockStringValue
local getLeadingCommentBlock = comments.getLeadingCommentBlock

require(script.Parent.Interfaces)

local String = LuauPolyfill.String
local transformCommentsToDescriptions = nil
local isDescribable = nil

local function removeCommentsAndTrim(a1) -- Line: 51; upvalues: String (val); types: a1: string
    return String.trim((string.gsub(a1, "(#[^*]*)", "")))
end

function v1.parseGraphQLSDL(a1, a2, a3)
    -- Line: 56
    -- upvalues: Boolean (val), String (val), transformCommentsToDescriptions (ref), parse (val), print (val)
    -- upvalues: Source (val), Kind (val)
    -- types: a1: string?, a2: string
    local u4 = if a3 == nil then {} else a3
    local u32 = nil
    local success, err = pcall(function()
        -- Line: 62
        -- upvalues: Boolean (upval), u4 (val), String (upval), a2 (val), u32 (ref)
        -- upvalues: transformCommentsToDescriptions (upval), parse (upval), print (upval), Source (upval), a1 (val)
        if Boolean.toJSBoolean(u4.commentDescriptions) and String.includes(a2, "#") then
            u32 = transformCommentsToDescriptions(a2, u4)

            if not Boolean.toJSBoolean(u4.noLocation) then
                return
            end

            u32 = parse(print(u32), u4)

            return
        end

        u32 = parse(Source.new(a2, a1), u4)
    end)

    if not success then
        if not String.includes(err.message, "EOF") then
            error(err)
        else
            local v1 = string.gsub(a2, "(#[^*]*)", "")

            if String.trim(v1) ~= "" then
                error(err)
            else
                u32 = {kind = Kind.DOCUMENT, definitions = {}}
            end
        end
    end

    return {location = a1, document = u32}
end

function transformCommentsToDescriptions(a1, a2)
    -- Line: 122
    -- upvalues: parse (val), Object (val), visit (val), Boolean (val), isDescribable (ref)
    -- upvalues: getLeadingCommentBlock (val), dedentBlockStringValue (val), String (val), Kind (val)
    -- types: a1: string
    return (visit(
        parse(
            a1,
            Object.assign(
                {},
                if a2 == nil then {} else a2,
                {noLocation = false}
            )
        ),
        {
            leave = function(a1, a2)
                -- Line: 129
                -- upvalues: Boolean (upval), isDescribable (upval), getLeadingCommentBlock (upval)
                -- upvalues: dedentBlockStringValue (upval), String (upval), Object (upval), Kind (upval)
                if Boolean.toJSBoolean(isDescribable(a2)) then
                    local v1 = getLeadingCommentBlock(a2)

                    if v1 ~= nil then
                        local v2 = dedentBlockStringValue("\n" .. tostring(v1))
                        local v3 = String.includes(v2, "\n")

                        if not Boolean.toJSBoolean(a2.description) then
                            return Object.assign(
                                {},
                                a2,
                                {description = {kind = Kind.STRING, value = v2, block = v3}}
                            )
                        end

                        return Object.assign(
                            {},
                            a2,
                            {
                                description = Object.assign(
                                    {},
                                    a2.description,
                                    {
                                        block = true,
                                        value = a2.description.value .. "\n" .. v2,
                                    }
                                ),
                            }
                        )
                    end
                end
            end,
        }
    ))
end

v1.transformCommentsToDescriptions = transformCommentsToDescriptions

function isDescribable(a1) -- Line: 176; upvalues: isTypeSystemDefinitionNode (val), Kind (val)
    local v1 = isTypeSystemDefinitionNode(a1)

    if not v1 then
        v1 = true

        if a1.kind ~= Kind.FIELD_DEFINITION then
            v1 = true

            if a1.kind ~= Kind.INPUT_VALUE_DEFINITION then
                v1 = a1.kind == Kind.ENUM_VALUE_DEFINITION
            end
        end
    end

    return v1
end

v1.isDescribable = isDescribable

return v1