-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["validate-documents"]
-- Decompile time: 7.73 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Promise = require(Parent.Promise)
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local Kind = GraphQL.Kind
local validate = GraphQL.validate
local specifiedRules = GraphQL.specifiedRules
local concatAST = GraphQL.concatAST
local versionInfo = GraphQL.versionInfo

require(script.Parent.loaders)

local AggregateError = (require(script.Parent.AggregateError)).AggregateError
local createDefaultRules = nil

function v1.validateGraphQlDocuments(a1, a2, a3)
    -- Line: 66
    -- upvalues: createDefaultRules (ref), Promise (val), Map (val), Kind (val), Array (val), concatAST (val)
    -- upvalues: validate (val)
    local u5 = if a3 == nil then createDefaultRules() else a3
    return (Promise.resolve()):andThen(function()
        -- Line: 74
        -- upvalues: Map (upval), a2 (val), Kind (upval), Array (upval), Promise (upval), concatAST (upval)
        -- upvalues: validate (upval), a1 (val), u5 (val)
        local v1
        local v2 = Map.new()
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a2, v4, v5 do
            if j.document then
                v1 = {}

                for k, n in j.document.definitions do
                    if n.kind ~= Kind.FRAGMENT_DEFINITION then
                        table.insert(v1, n)
                    else
                        v2:set(n.name.value, n)
                    end
                end

                table.insert(
                    v3,
                    {
                        location = j.location,
                        document = {kind = Kind.DOCUMENT, definitions = v1},
                    }
                )
            end
        end

        local u14 = {}
        local u15 = {}
        u15.kind = Kind.DOCUMENT
        u15.definitions = Array.concat(
            {},
            v2:values()
        )

        Promise.all(
            Array.map(
                v3,
                function(a1_2)
                    -- Line: 104
                    -- upvalues: Promise (upval), concatAST (upval), u15 (val), validate (upval), a1 (upval), u5 (upval)
                    -- upvalues: u14 (val)
                    return (Promise.resolve()):andThen(function()
                        -- Line: 105
                        -- upvalues: concatAST (upval), u15 (upval), a1_2 (val), validate (upval), a1 (upval)
                        -- upvalues: u5 (upval), u14 (upval)
                        local v1 = concatAST({u15, a1_2.document})
                        local v2 = validate(a1, v1, u5)

                        if #v2 > 0 then
                            table.insert(
                                u14,
                                {filePath = a1_2.location, errors = v2}
                            )
                        end
                    end)
                end
            )
        ):expect()

        return u14
    end)
end

function v1.checkValidationErrors(a1) -- Line: 123; upvalues: Error (val), AggregateError (val), Array (val)
    if #a1 > 0 then
        local v1, v2, v3
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            v2 = nil
            v3 = nil

            for k, n in j.errors, v2, v3 do
                v1 = Error.new()
                v1.name = "GraphQLDocumentError"
                v1.message = ("%s: %s"):format(tostring(v1.name), (tostring(n.message)))
                v1.stack = v1.message

                if n.locations then
                    for m, i5 in n.locations do
                        v1.stack = (tostring(v1.stack))
                            .. ("\n    at %s:%s:%s"):format(tostring(j.filePath), tostring(i5.line), (tostring(i5.column)))
                    end
                end

                table.insert(v4, v1)
            end
        end

        error(
            AggregateError.new(
                v4,
                ("GraphQL Document Validation failed with %s errors;\n  %s"):format(
                    tostring(#v4),
                    (tostring(
                        (Array.join(
                            Array.map(
                                v4,
                                function(a1, a2) -- Line: 170
                                    return ("Error %s: %s"):format(tostring(a2), (tostring(a1.stack)))
                                end
                            ),
                            "\n\n"
                        ))
                    ))
                )
            )
        )
    end
end

function createDefaultRules() -- Line: 185; upvalues: versionInfo (val), Array (val), specifiedRules (val)
    local u12 = {"NoUnusedFragmentsRule", "NoUnusedVariablesRule", "KnownDirectivesRule"}

    if versionInfo.major < 15 then
        u12 = Array.map(
            u12,
            function(a1) -- Line: 192
                return (a1:gsub("Rule$", "", 1))
            end
        )
    end

    return (Array.filter(
        specifiedRules,
        function(a1) -- Line: 200; upvalues: Array (upval), u12 (ref); types: a1: function
            local v1 = debug.info(a1, "n")
            return not Array.includes(u12, v1)
        end
    ))
end

v1.createDefaultRules = createDefaultRules

return v1