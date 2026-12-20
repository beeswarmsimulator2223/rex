-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["merge-nodes"]
-- Decompile time: 12.62 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local Map = LuauPolyfill.Map
local v1 = {}

require(script.Parent["merge-typedefs_types"])

local Kind = (require(Parent.GraphQL)).Kind
local mergeType = require(script.Parent.type).mergeType
local mergeEnum = require(script.Parent.enum).mergeEnum
local mergeScalar = require(script.Parent.scalar).mergeScalar
local mergeUnion = require(script.Parent.union).mergeUnion
local mergeInputType = require(script.Parent["input-type"]).mergeInputType
local mergeInterface = require(script.Parent.interface).mergeInterface
local mergeDirective = require(script.Parent.directives).mergeDirective
local mergeSchemaDefs = require(script.Parent["schema-def"]).mergeSchemaDefs
local collectComment = (require(Parent.Utils)).collectComment
v1.schemaDefSymbol = "SCHEMA_DEF_SYMBOL"

function v1.isNamedDefinitionNode(a1) -- Line: 71; upvalues: Array (val), Object (val)
    return Array.indexOf(Object.keys(a1), "name") ~= -1
end

function v1.mergeGraphQLNodes(a1, a2)
    -- Line: 77
    -- upvalues: Map (val), Boolean (val), Array (val), Object (val), collectComment (val), Kind (val), mergeType (val)
    -- upvalues: mergeEnum (val), mergeUnion (val), mergeScalar (val), mergeInputType (val), mergeInterface (val)
    -- upvalues: mergeDirective (val), mergeSchemaDefs (val)
    local kind, toJSBoolean, v1, v2, v3, v4, v5, v6, v7, v8, value
    local dispatch = 0

    while true do
        if not (dispatch < 43) then
            return v4
        end

        v4 = Map.new()
        v5 = a1
        v6 = nil
        v7 = nil
        local dispatchExit = nil

        for k, n in v5, v6, v7 do
            local dispatch2 = 1

            while true do
                if dispatch2 < 21 then
                    if dispatch2 < 11 then
                        if dispatch2 < 6 then
                            if dispatch2 < 3 then
                                if dispatch2 < 2 then
                                    toJSBoolean = Boolean.toJSBoolean
                                    dispatch2 = if Array.indexOf(Object.keys(n), "name")
                                        ~= -1 then
                                        3
                                    else
                                        2
                                else
                                    v8 = false
                                    dispatch2 = 4
                                end
                            elseif dispatch2 < 4 then
                                v8 = true
                                dispatch2 = 4
                            else
                                dispatch2 = if dispatch2 < 5 then
                                    if not toJSBoolean(v8) then 39 else 5
                                else
                                    if typeof(n.name) ~= "table" then 7 else 6
                            end
                        elseif dispatch2 < 8 then
                            value = if dispatch2 < 7 then n.name.value else nil
                            dispatch2 = 8
                        elseif dispatch2 < 9 then
                            dispatch2 = if not v1 then 11 else 9
                        elseif dispatch2 < 10 then
                            dispatch2 = if not Boolean.toJSBoolean(v1.commentDescriptions) then
                                11
                            else
                                10
                        else
                            collectComment(n)

                            dispatch2 = 11
                        end
                    elseif dispatch2 < 16 then
                        if dispatch2 < 13 then
                            if not (dispatch2 < 12) then
                                dispatch2 = if not v1 then 15 else 13
                            elseif value == nil then
                                break
                            else
                                dispatch2 = 12
                            end
                        else
                            dispatch2 = if dispatch2 < 14 then
                                if typeof(v1.exclusions) ~= "table" then 15 else 14
                            else
                                if dispatch2 < 15 then
                                    if Array.includes(v1.exclusions, value .. ".*") then 18 else 15
                                else
                                    if not v1 then 19 else 16
                        end
                    elseif dispatch2 < 18 then
                        dispatch2 = if dispatch2 < 17 then
                            if typeof(v1.exclusions) ~= "table" then 19 else 17
                        else
                            if not Array.includes(v1.exclusions, value) then 19 else 18
                    elseif dispatch2 < 19 then
                        v4:delete(value)
                        break
                    elseif dispatch2 < 20 then
                        kind = n.kind
                        dispatch2 = if kind == Kind.OBJECT_TYPE_DEFINITION then 21 else 20
                    else
                        dispatch2 = if kind ~= Kind.OBJECT_TYPE_EXTENSION then 22 else 21
                    end
                elseif dispatch2 < 31 then
                    if dispatch2 < 26 then
                        if dispatch2 < 23 then
                            if dispatch2 < 22 then
                                v3 = v4:get(value)
                                v4:set(value, (mergeType(n, v3, v1)))
                                break
                            else
                                dispatch2 = if kind == Kind.ENUM_TYPE_DEFINITION then 24 else 23
                            end
                        elseif dispatch2 < 24 then
                            dispatch2 = if kind ~= Kind.ENUM_TYPE_EXTENSION then 25 else 24
                        elseif dispatch2 < 25 then
                            v3 = v4:get(value)
                            v4:set(value, (mergeEnum(n, v3, v1)))
                            break
                        else
                            dispatch2 = if kind == Kind.UNION_TYPE_DEFINITION then 27 else 26
                        end
                    elseif dispatch2 < 28 then
                        if not (dispatch2 < 27) then
                            v3 = v4:get(value)
                            v4:set(value, (mergeUnion(n, v3, v1)))
                            break
                        end

                        dispatch2 = if kind ~= Kind.UNION_TYPE_EXTENSION then 28 else 27
                    elseif dispatch2 < 29 then
                        dispatch2 = if kind == Kind.SCALAR_TYPE_DEFINITION then 30 else 29
                    else
                        if not (dispatch2 < 30) then
                            v3 = v4:get(value)
                            v4:set(value, (mergeScalar(n, v3, v1)))
                            break
                        end

                        dispatch2 = if kind ~= Kind.SCALAR_TYPE_EXTENSION then 31 else 30
                    end
                elseif dispatch2 < 36 then
                    if dispatch2 < 33 then
                        dispatch2 = if dispatch2 < 32 then
                            if kind == Kind.INPUT_OBJECT_TYPE_DEFINITION then 33 else 32
                        else
                            if kind ~= Kind.INPUT_OBJECT_TYPE_EXTENSION then 34 else 33
                    elseif dispatch2 < 34 then
                        v3 = v4:get(value)
                        v4:set(value, (mergeInputType(n, v3, v1)))
                        break
                    else
                        dispatch2 = if dispatch2 < 35 then
                            if kind == Kind.INTERFACE_TYPE_DEFINITION then 36 else 35
                        else
                            if kind ~= Kind.INTERFACE_TYPE_EXTENSION then 37 else 36
                    end
                elseif dispatch2 < 39 then
                    if dispatch2 < 37 then
                        v3 = v4:get(value)
                        v4:set(value, (mergeInterface(n, v3, v1)))
                        break
                    else
                        if not (dispatch2 < 38) then
                            v3 = v4:get(value)
                            v4:set(value, (mergeDirective(n, v3)))
                            break
                        end

                        if kind ~= Kind.DIRECTIVE_DEFINITION then
                            break
                        else
                            dispatch2 = 38
                        end
                    end
                elseif dispatch2 < 40 then
                    dispatch2 = if n.kind == Kind.SCHEMA_DEFINITION then 41 else 40
                else
                    if not (dispatch2 < 41) then
                        v2 = v4:get("SCHEMA_DEF_SYMBOL")
                        v4:set("SCHEMA_DEF_SYMBOL", (mergeSchemaDefs(n, v2, v1)))
                        break
                    end

                    if n.kind ~= Kind.SCHEMA_EXTENSION then
                        break
                    else
                        dispatch2 = 41
                    end
                end
            end

            if dispatchExit then
                break
            end
        end

        dispatch = 43
    end
end

return v1