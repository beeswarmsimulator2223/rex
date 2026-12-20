-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationFolders.PropertyRequirementsValid.PropertyRequirementsValid
-- Decompile time: 13.68 ms

local doesPropertyMatchExpectations, getAllActiveTestsOnProperty
local Parent = script.Parent.Parent.Parent
local Cryo = require(Parent.Parent.Cryo)
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)
local valueToString = require(Parent.util.valueToString)
local v1 = {
    categories = {
        ValidationEnums.UploadCategory.TORSO_AND_LIMBS,
        ValidationEnums.UploadCategory.DYNAMIC_HEAD,
        ValidationEnums.UploadCategory.LAYERED_CLOTHING,
        ValidationEnums.UploadCategory.EYEBROW_EYELASH,
        ValidationEnums.UploadCategory.RIGID_ACCESSORY,
        ValidationEnums.UploadCategory.MAKEUP,
    },
    requiredData = {
        ValidationEnums.SharedDataMember.rootInstance,
        ValidationEnums.SharedDataMember.uploadEnum,
    },
    expectedFailures = {},
}

local function comparitorMethodImpl(a1, a2, a3)
    -- Line: 28
    -- upvalues: Constants (val)
    -- types: a1: number, a2: number, a3: string
    if a3 == Constants.COMPARISON_METHODS.SMALLER then
        return a1 < a2
    end

    if a3 == Constants.COMPARISON_METHODS.SMALLER_EQ then
        return a1 <= a2
    end

    if a3 == Constants.COMPARISON_METHODS.FUZZY_EQ then
        return (math.abs(a1 - a2)) <= 1e-05
    end

    if a3 == Constants.COMPARISON_METHODS.EXACT_EQ then
        return a1 == a2
    end

    if a3 == Constants.COMPARISON_METHODS.GREATER_EQ then
        return a2 <= a1
    end

    if a3 == Constants.COMPARISON_METHODS.GREATER then
        return a2 < a1
    end

    error("Invalid comparitor method: " .. a3)
end

function doesPropertyMatchExpectations(a1, a2, a3)
    -- Line: 46
    -- upvalues: Cryo (val), Constants (val), doesPropertyMatchExpectations (val), comparitorMethodImpl (val)
    -- types: a3: string
    if a2 == Cryo.None then
        return a1 == nil
    end

    if typeof(a2) == "table" and a3 == Constants.COMPARISON_METHODS.FOUND_IN then
        local v1 = false
        local v2 = nil
        local v3 = nil

        for i, j in a2, v2, v3 do
            v1 = v1
                or doesPropertyMatchExpectations(a1, j, Constants.COMPARISON_METHODS.EXACT_EQ)
        end

        return v1
    end

    if (typeof(a1)) ~= typeof(a2) then
        return false
    end

    if typeof(a2) == "number" then
        return comparitorMethodImpl(a1, a2, a3)
    end

    if typeof(a2) == "Vector3" then
        return comparitorMethodImpl(a1.X, a2.X, a3)
            and comparitorMethodImpl(a1.Y, a2.Y, a3)
                and comparitorMethodImpl(a1.Z, a2.Z, a3)
    end

    if typeof(a2) == "Color3" then
        return comparitorMethodImpl(a1.R, a2.R, a3)
            and comparitorMethodImpl(a1.G, a2.G, a3)
                and comparitorMethodImpl(a1.B, a2.B, a3)
    end

    return a1 == a2
end

local function extractSubProperty(a1, a2) -- Line: 78; types: a1: string
    if typeof(a2) == "CFrame" and a1 == "PositionMagnitude" then
        return true, a2.Position.Magnitude
    end

    if typeof(a2) == "CFrame" and a1 == "Orientation" then
        return true, (Vector3.new((a2:ToOrientation())))
    end

    if typeof(a2) == "CFrame" and a1 == "Position" then
        return true, a2.Position
    end

    return false
end

function getAllActiveTestsOnProperty(a1, a2, a3, a4)
    -- Line: 90
    -- upvalues: Constants (val), getAllActiveTestsOnProperty (val)
    -- types: a2: string
    local Magnitude, v1

    if typeof(a4) ~= "table" then
        return {{a2, a3, a4, Constants.COMPARISON_METHODS.FUZZY_EQ}}
    end

    local v2 = nil
    local v3 = nil
    local v4, v5, v6, v7 = a1, a2, a3, a4

    for i, j in a4, v2, v3 do
        if i ~= Constants.INCLUSION_METHODS.INCLUSION_LIST then
            if i == Constants.INCLUSION_METHODS.EXCLUSION_LIST
                and table.find(j, v4) ~= nil then
                return {}
            end
        elseif table.find(j, v4) == nil then
            return {}
        end
    end

    local v8 = {}
    v3 = nil

    for k, n in Constants.COMPARISON_METHODS, v3 do
        if v7[n] ~= nil then
            table.insert(
                v8,
                {v5, v6, v7[n], n}
            )
        end
    end

    v2 = 1

    while v7[v2] ~= nil do
        v3 = getAllActiveTestsOnProperty(v4, v5, v6, v7[v2])
        table.move(v3, 1, #v3, #v8 + 1, v8)

        v2 = v2 + 1
    end

    local v9 = nil
    local v10 = nil

    for m, i5 in v7, v9, v10 do
        if typeof(v6) ~= "CFrame" then
            if typeof(v6) ~= "CFrame" then
                if typeof(v6) ~= "CFrame" or m ~= "Position" then
                    v1 = false
                    Magnitude = nil
                else
                    v1 = true
                    Magnitude = v6.Position
                end
            elseif m == "Orientation" then
                v1 = true
                Magnitude = Vector3.new((v6:ToOrientation()))
            elseif typeof(v6) ~= "CFrame" or m ~= "Position" then
                v1 = false
                Magnitude = nil
            else
                v1 = true
                Magnitude = v6.Position
            end
        elseif m == "PositionMagnitude" then
            v1 = true
            Magnitude = v6.Position.Magnitude
        elseif typeof(v6) ~= "CFrame" then
            if typeof(v6) ~= "CFrame" or m ~= "Position" then
                v1 = false
                Magnitude = nil
            else
                v1 = true
                Magnitude = v6.Position
            end
        elseif m == "Orientation" then
            v1 = true
            Magnitude = Vector3.new((v6:ToOrientation()))
        elseif typeof(v6) ~= "CFrame" or m ~= "Position" then
            v1 = false
            Magnitude = nil
        else
            v1 = true
            Magnitude = v6.Position
        end

        if v1 then
            for i6, i7 in (getAllActiveTestsOnProperty(v4, m, Magnitude, i5)) do
                i7[1] = v5 .. "." .. i7[1]
                table.insert(v8, i7)
            end
        end
    end

    return v8
end

function v1.run(a1, a2)
    -- Line: 143
    -- upvalues: Constants (val), ErrorSourceStrings (val), getAllActiveTestsOnProperty (val)
    -- upvalues: doesPropertyMatchExpectations (val), valueToString (val)
    local err, success, v1, v2, v3, v4, v5, v6, v7, v8
    local rootInstance = a2.rootInstance
    local assetType = a2.uploadEnum.assetType
    local Descendants = rootInstance:GetDescendants()

    table.insert(Descendants, rootInstance)

    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in Descendants, v9, v10 do
        v1 = nil
        v2 = nil

        for k, n in Constants.PROPERTIES, v1, v2 do
            if j:IsA(k) then
                v3 = nil
                v4 = nil

                for m, i5 in n, v3, v4 do
                    success, err = pcall(function() -- Line: 154; upvalues: j (val), m (val)
                        return j[m]
                    end)

                    if success then
                        for i6, i7 in (getAllActiveTestsOnProperty(assetType, m, err, i5)) do
                            v5, v6, v7, v8 = table.unpack(i7)

                            if not doesPropertyMatchExpectations(v6, v7, v8) then
                                v11:fail(
                                    ErrorSourceStrings.Keys.PropertyValueInvalid,
                                    {
                                        PropertyName = v5,
                                        InstancePath = j:GetFullName(),
                                        ComparisonMethod = v8,
                                        ExpectedValue = valueToString(v7),
                                    }
                                )
                            end
                        end
                    else
                        v11:fail(
                            ErrorSourceStrings.Keys.PropertyNotFound,
                            {PropertyName = m, InstancePath = j:GetFullName()}
                        )
                    end
                end
            end
        end
    end
end

return v1