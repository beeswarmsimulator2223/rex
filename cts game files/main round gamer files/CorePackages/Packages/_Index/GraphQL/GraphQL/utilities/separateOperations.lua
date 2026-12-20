-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.separateOperations
-- Decompile time: 3.97 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Set = LuauPolyfill.Set

require(Parent_2.jsutils.ObjMap)
require(Parent_2.language.ast)

local Kind = require(Parent_2.language.kinds).Kind
local visit = (require(Parent_2.language.visitor)).visit
local collectDependencies = nil
local collectTransitiveDependencies = nil

function collectTransitiveDependencies(a1, a2, a3)
    -- Line: 95
    -- upvalues: collectTransitiveDependencies (ref)
    -- types: a3: string
    if not a1:has(a3) then
        a1:add(a3)

        local v1 = a2[a3]

        if v1 ~= nil then
            for k, v in pairs(v1) do
                collectTransitiveDependencies(a1, a2, v)
            end
        end
    end
end

function collectDependencies(a1) -- Line: 112; upvalues: visit (val)
    local u1 = {}
    visit(
        a1,
        {
            FragmentSpread = function(a1, a2) -- Line: 116; upvalues: u1 (val)
                table.insert(u1, a2.name.value)
            end,
        }
    )

    return u1
end

return {
    separateOperations = function(a1)
        -- Line: 38
        -- upvalues: Kind (val), collectDependencies (ref), Set (val), collectTransitiveDependencies (ref), Array (val)
        local kind, v1
        local v2 = {}
        local v3 = {}

        for k, v in pairs(a1.definitions) do
            kind = v.kind

            if kind == Kind.OPERATION_DEFINITION then
                table.insert(v2, v)
            elseif kind == Kind.FRAGMENT_DEFINITION then
                v3[v.name.value] = (collectDependencies(v.selectionSet))
            end
        end

        local v4 = {}

        for k2, i in pairs(v2) do
            local u32 = Set.new()

            for k3, j in pairs(collectDependencies(i.selectionSet)) do
                collectTransitiveDependencies(u32, v3, j)
            end

            v4[i.name and i.name.value or ""] = {
                kind = Kind.DOCUMENT,
                definitions = Array.filter(
                    v1.definitions,
                    function(a1) -- Line: 81; upvalues: i (val), Kind (upval), u32 (val)
                        local v1 = true

                        if a1 ~= i then
                            v1 = false

                            if a1.kind == Kind.FRAGMENT_DEFINITION then
                                v1 = u32:has(a1.name.value)
                            end
                        end

                        return v1
                    end
                ),
            }
        end

        return v4
    end,
}