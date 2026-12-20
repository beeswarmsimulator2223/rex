-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.validate
-- Decompile time: 6.67 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local devAssert = require(Parent.jsutils.devAssert).devAssert
local GraphQLError = (require(Parent.error.GraphQLError)).GraphQLError

require(Parent.language.ast)
require(Parent.type.schema)

local visitor = require(Parent.language.visitor)
local visit = visitor.visit
local visitInParallel = visitor.visitInParallel
local assertValidSchema = require(Parent.type.validate).assertValidSchema
local TypeInfo_2 = require(Parent.utilities.TypeInfo)
local TypeInfo = TypeInfo_2.TypeInfo
local visitWithTypeInfo = TypeInfo_2.visitWithTypeInfo
local specifiedRules_2 = require(Parent_3.specifiedRules)
local specifiedRules = specifiedRules_2.specifiedRules
local specifiedSDLRules = specifiedRules_2.specifiedSDLRules
local ValidationContext_2 = require(Parent_3.ValidationContext)
local SDLValidationContext = ValidationContext_2.SDLValidationContext
local ValidationContext = ValidationContext_2.ValidationContext
local u54 = {}

function u54.validate(a1, a2, a3, a4, a5)
    -- Line: 64
    -- upvalues: specifiedRules (val), TypeInfo (val), devAssert (val), assertValidSchema (val), ValidationContext (val)
    -- upvalues: GraphQLError (val), visitInParallel (val), Array (val), visit (val), visitWithTypeInfo (val)
    -- types: a4: table?
    local u9 = if not a4 then {} else a4
    local u18 = if not a5 then TypeInfo.new(a1) else a5

    devAssert(a2, "Must provide document.")
    assertValidSchema(a1)

    local u30 = {}
    local u31 = {}
    local u41 = ValidationContext.new(
        a1,
        a2,
        u18,
        function(a1) -- Line: 82; upvalues: u9 (val), u31 (val), GraphQLError (upval), u30 (val)
            if u9.maxErrors ~= nil and u9.maxErrors <= #u31 then
                table.insert(u31, (GraphQLError.new("Too many validation errors, error limit reached. Validation aborted.")))
                error(u30)
            end

            table.insert(u31, a1)
        end
    )
    local u51 = visitInParallel(
        (Array.map(
            if not a3 then specifiedRules else a3,
            function(a1) -- Line: 98; upvalues: u41 (val)
                return a1(u41)
            end
        ))
    )
    local success, err = pcall(function()
        -- Line: 103
        -- upvalues: visit (upval), a2 (val), visitWithTypeInfo (upval), u18 (val), u51 (val)
        visit(a2, visitWithTypeInfo(u18, u51))
    end)

    if not success and err ~= u30 then
        error(err)
    end

    return u31
end

function u54.validateSDL(a1, a2, a3)
    -- Line: 118
    -- upvalues: specifiedSDLRules (val), SDLValidationContext (val), Array (val), visit (val), visitInParallel (val)
    local u5 = {}
    local u13 = SDLValidationContext.new(
        a1,
        a2,
        function(a1) -- Line: 126; upvalues: u5 (val)
            table.insert(u5, a1)
        end
    )

    visit(
        a1,
        visitInParallel(
            (Array.map(
                if not a3 then specifiedSDLRules else a3,
                function(a1) -- Line: 129; upvalues: u13 (val)
                    return a1(u13)
                end
            ))
        )
    )

    return u5
end

function u54.assertValidSDL(a1) -- Line: 142; upvalues: u54 (val), Error (val), Array (val)
    local v1 = u54.validateSDL(a1)

    if #v1 ~= 0 then
        error(
            Error.new(
                table.concat(
                    Array.map(
                        v1,
                        function(a1) -- Line: 146
                            return a1.message
                        end
                    ),
                    "\n\n"
                )
            )
        )
    end
end

function u54.assertValidSDLExtension(a1, a2) -- Line: 160; upvalues: u54 (val), Error (val), Array (val)
    local v1 = u54.validateSDL(a1, a2)

    if #v1 ~= 0 then
        error(
            Error.new(
                table.concat(
                    Array.map(
                        v1,
                        function(a1) -- Line: 164
                            if typeof(a1) == "string" then
                                return a1
                            end

                            return a1.message
                        end
                    ),
                    "\n\n"
                )
            )
        )
    end
end

return u54