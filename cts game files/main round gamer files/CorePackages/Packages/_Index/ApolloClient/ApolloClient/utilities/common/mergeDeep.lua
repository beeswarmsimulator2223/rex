-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.mergeDeep
-- Decompile time: 3.36 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Set = (require(Parent.LuauPolyfill)).Set
local u12 = newproxy(true)
local v2 = getmetatable(u12)

function v2.__tostring() -- Line: 23
    return "Value.None"
end

local isNonNullObject = require(script.Parent.objects).isNonNullObject
local hasOwnProperty = require(Parent_2.luaUtils.hasOwnProperty)
local objectKeysForEach = require(Parent_2.luaUtils.objectKeysForEach)
local mergeDeepArray = nil

function v1.mergeDeep(...) -- Line: 59; upvalues: mergeDeepArray (ref)
    return mergeDeepArray({...})
end

local u33 = {}

function mergeDeepArray(a1) -- Line: 73; upvalues: u33 (val)
    local v1 = a1[1] or {}
    local v2 = #a1

    if v2 > 1 then
        local v3 = u33.new()

        for i = 2, v2 do
            v1 = v3:merge(v1, a1[i])
        end
    end

    return v1
end

v1.mergeDeepArray = mergeDeepArray
u33.__index = u33

function u33.new(a1) -- Line: 107; upvalues: u33 (val), isNonNullObject (val), Set (val); types: a1: function?
    local v1 = setmetatable(
        {},
        u33
    )

    if a1 == nil then
        function a1(a1, a2, a3, a4) -- Line: 110
            return a1:merge(a2[a4], a3[a4])
        end
    end

    v1.reconciler = a1
    v1.isObject = isNonNullObject
    v1.pastCopies = Set.new()

    return v1
end

function u33.merge(a1, a2, a3, ...)
    -- Line: 124
    -- upvalues: isNonNullObject (val), objectKeysForEach (val), hasOwnProperty (val), u12 (val)
    -- types: a1: table
    local u5 = table.pack(...)

    if isNonNullObject(a3) and isNonNullObject(a2) then
        objectKeysForEach(
            a3,
            function(a1_2)
                -- Line: 130
                -- upvalues: hasOwnProperty (upval), a2 (ref), a3 (val), a1 (val), u5 (val), u12 (upval)
                if not hasOwnProperty(a2, a1_2) then
                    a2 = a1:shallowCopyForMerge(a2)
                    a2[a1_2] = a3[a1_2]
                else
                    local v1 = a2[a1_2]

                    if a3[a1_2] ~= v1 then
                        local v2 = a1:reconciler(a2, a3, a1_2, (table.unpack(u5)))

                        if v2 ~= v1 then
                            a2 = a1:shallowCopyForMerge(a2)
                            a2[a1_2] = v2
                        end
                    end
                end

                if a2[a1_2] == u12 then
                    a2[a1_2] = nil
                end
            end
        )
        return a2
    end

    return a3
end

function u33:shallowCopyForMerge(a2) -- Line: 163; upvalues: isNonNullObject (val)
    if isNonNullObject(a2) and not self.pastCopies:has(a2) then
        a2 = table.clone(a2)
        self.pastCopies:add(a2)
    end

    return a2
end

u33.None = u12
v1.DeepMerger = u33

return v1