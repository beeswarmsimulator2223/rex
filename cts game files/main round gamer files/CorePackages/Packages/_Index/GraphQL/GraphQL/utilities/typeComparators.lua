-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.typeComparators
-- Decompile time: 2.58 ms

local isEqualType, isTypeSubTypeOf
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local definition = require(Parent_2.type.definition)
local isInterfaceType = definition.isInterfaceType
local isObjectType = definition.isObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local isAbstractType = definition.isAbstractType

function isEqualType(a1, a2) -- Line: 24; upvalues: isNonNullType (val), isEqualType (val), isListType (val)
    if a1 == a2 then
        return true
    end

    if isNonNullType(a1) and isNonNullType(a2) then
        return isEqualType(a1.ofType, a2.ofType)
    end

    if isListType(a1) and isListType(a2) then
        return isEqualType(a1.ofType, a2.ofType)
    end

    return false
end

function isTypeSubTypeOf(a1, a2, a3)
    -- Line: 48
    -- upvalues: isNonNullType (val), isTypeSubTypeOf (val), isListType (val), isAbstractType (val)
    -- upvalues: isInterfaceType (val), isObjectType (val)
    if a2 == a3 then
        return true
    end

    if isNonNullType(a3) then
        if isNonNullType(a2) then
            return isTypeSubTypeOf(a1, a2.ofType, a3.ofType)
        end

        return false
    end

    if isNonNullType(a2) then
        return isTypeSubTypeOf(a1, a2.ofType, a3)
    end

    if isListType(a3) then
        if isListType(a2) then
            return isTypeSubTypeOf(a1, a2.ofType, a3.ofType)
        end

        return false
    end

    if isListType(a2) then
        return false
    end

    return isAbstractType(a3)
        and (if isInterfaceType(a2) then
            a1:isSubType(a3, a2)
        else
            isObjectType(a2) and a1:isSubType(a3, a2))
end

return {
    isEqualType = isEqualType,
    isTypeSubTypeOf = isTypeSubTypeOf,
    doTypesOverlap = function(a1, a2, a3) -- Line: 97; upvalues: isAbstractType (val), Array (val)
        if a2 == a3 then
            return true
        end

        if isAbstractType(a2) then
            if isAbstractType(a3) then
                return Array.some(
                    a1:getPossibleTypes(a2),
                    function(a1_2) -- Line: 106; upvalues: a1 (val), a3 (val)
                        return a1:isSubType(a3, a1_2)
                    end
                )
            end

            return a1:isSubType(a2, a3)
        end

        if isAbstractType(a3) then
            return a1:isSubType(a3, a2)
        end

        return false
    end,
}