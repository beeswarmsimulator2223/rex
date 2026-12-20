-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.graphql.directives
-- Decompile time: 6.42 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = require(Parent.LuauPolyfill).Array
local visit = (require(Parent.GraphQL)).visit
local invariant = require(Parent_2.jsutils.invariant).invariant
local getInclusionDirectives = nil

function v1.shouldInclude(a1, a2)
    -- Line: 40
    -- upvalues: Array (val), getInclusionDirectives (ref), invariant (val)
    -- types: a2: table?
    local directives = a1.directives

    if directives and #directives ~= 0 then
        return Array.every(
            getInclusionDirectives(directives),
            function(a1) -- Line: 47; upvalues: a2 (val), invariant (upval)
                local value_2
                local directive = a1.directive
                local ifArgument = a1.ifArgument

                if ifArgument.value.kind ~= "Variable" then
                    value_2 = ifArgument.value.value
                else
                    local v1 = false

                    if a2 ~= nil then
                        v1 = a2[ifArgument.value.name.value]
                    end

                    value_2 = v1
                    v1 = invariant
                    local value = directive.name.value

                    v1(value_2 ~= nil, ("Invalid variable referenced in @%s directive."):format(value))
                end

                if directive.name.value == "skip" then
                    return not value_2
                end

                return value_2
            end
        )
    end

    return true
end

local function getDirectiveNames(a1) -- Line: 68; upvalues: visit (val)
    local u1 = {}
    visit(
        a1,
        {
            Directive = function(a1, a2) -- Line: 72; upvalues: u1 (val)
                table.insert(u1, a2.name.value)
            end,
        }
    )

    return u1
end

v1.getDirectiveNames = getDirectiveNames

function v1.hasDirectives(a1, a2) -- Line: 81; upvalues: Array (val), getDirectiveNames (val)
    return Array.some(
        getDirectiveNames(a2),
        function(a1_2) -- Line: 82; upvalues: Array (upval), a1 (val); types: a1_2: string
            return -1 < (Array.indexOf(a1, a1_2))
        end
    )
end

function v1.hasClientExports(a1) -- Line: 88; upvalues: Array (val), getDirectiveNames (val)
    local v1 = false

    if a1 ~= nil then
        local u2 = {"client"}
        v1 = Array.some(
            getDirectiveNames(a1),
            function(a1) -- Line: 82; upvalues: Array (upval), u2 (val); types: a1: string
                return -1 < (Array.indexOf(u2, a1))
            end
        )

        if v1 then
            local u12 = {"export"}
            v1 = Array.some(
                getDirectiveNames(a1),
                function(a1) -- Line: 82; upvalues: Array (upval), u12 (val); types: a1: string
                    return -1 < (Array.indexOf(u12, a1))
                end
            )
        end
    end

    return v1
end

local function isInclusionDirective(a1) -- Line: 97
    local value = a1.name.value
    local v1 = true

    if value ~= "skip" then
        v1 = value == "include"
    end

    return v1
end

function getInclusionDirectives(a1) -- Line: 102; upvalues: Array (val), invariant (val)
    local u1 = {}

    if a1 and #a1 > 0 then
        Array.forEach(
            a1,
            function(a1) -- Line: 108; upvalues: invariant (upval), u1 (val)
                local value = a1.name.value
                local v1 = true

                if value ~= "skip" then
                    v1 = value == "include"
                end

                if not v1 then
                    return
                end

                local arguments = a1.arguments
                local value_2 = a1.name.value

                if not arguments or #arguments ~= 1 then
                    invariant(false, ("Incorrect number of arguments for the @%s directive."):format(value_2))
                end

                local v2 = arguments[1]

                if not v2.name or v2.name.value ~= "if" then
                    invariant(false, ("Invalid argument for the @%s directive."):format(value_2))
                end

                local value_3 = v2.value

                if not value_3 or value_3.kind ~= "Variable" and value_3.kind ~= "BooleanValue" then
                    invariant(false, ("Argument for the @%s directive must be a variable or a boolean value."):format(value_2))
                end

                table.insert(
                    u1,
                    {directive = a1, ifArgument = v2}
                )
            end
        )
    end

    return u1
end

v1.getInclusionDirectives = getInclusionDirectives

return v1