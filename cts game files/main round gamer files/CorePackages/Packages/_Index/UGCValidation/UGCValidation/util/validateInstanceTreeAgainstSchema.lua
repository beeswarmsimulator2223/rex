-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.validateInstanceTreeAgainstSchema
-- Decompile time: 8.00 ms

local validateInstancesFromSchema
local Parent = script.Parent.Parent

require(Parent.util.Types)

local ErrorSourceStrings = require(Parent.validationSystem.ErrorSourceStrings)

local function checkName(a1, a2) -- Line: 6; types: a2: string
    if type(a1) == "table" then
        return table.find(a1, a2) ~= nil
    end

    return a1 == a2
end

local function getReadableName(a1) -- Line: 13
    if type(a1) == "table" then
        return table.concat(a1, " or ")
    end

    if type(a1) == "string" then
        return a1
    end

    return "*"
end

function validateInstancesFromSchema(a1, a2, a3, a4, a5, a6)
    -- Line: 22
    -- upvalues: validateInstancesFromSchema (val), ErrorSourceStrings (val)
    -- types: a1: userdata, a3: table, a5: string?, a6: boolean?
    local Name, Name_2, Name_3, Name_4, v1, v2, v3, v4, v5
    a3[a1] = true

    if a2._ignoreDescendants then
        assert(not a2._children, "if _ignoreDescendants is true, there should be no descendants in the schema as they would be ignored anyway")

        for m, i5 in a1:GetDescendants() do
            a3[i5] = true
        end

        return
    end

    local _children = a2._children or {}
    local v6 = nil
    local v7 = nil
    local v8, v9, v10, v11, v12 = a1, a3, a4, a5, a6

    for i, j in _children, v6, v7 do
        v1 = false

        for k, n in v8:GetChildren() do
            if v9[n] == nil and n.ClassName == j.ClassName then
                if j.Name ~= nil then
                    Name = j.Name
                    Name_2 = n.Name

                    if not (if type(Name) ~= "table" then
                        Name == Name_2
                    else
                        table.find(Name, Name_2) ~= nil) then
                        continue
                    end
                end

                validateInstancesFromSchema(n, j, v9, v10, v11, v12)

                v1 = true
                break
            end
        end

        if not v1 and not j._optional then
            v2 = v11 or ErrorSourceStrings.Keys.AssetSchemaMissingItem
            v3 = {ParentPath = v8:GetFullName(), ExpectedClass = j.ClassName}
            Name_3 = j.Name
            v3.ExpectedName = if type(Name_3) ~= "table" then
                if type(Name_3) ~= "string" then "*" else Name_3
            else
                table.concat(Name_3, " or ")
            v4 = ("missing required %*"):format(j.ClassName)

            if not j.Name then
                v5 = ""
            else
                Name_4 = j.Name
                v5 = (" named '%*'"):format(if type(Name_4) ~= "table" then if type(Name_4) ~= "string" then "*" else Name_4 else table.concat(Name_4, " or "))
            end

            v3.detail = v4 .. v5 .. (" inside '%*'"):format(v8.Name)
            v10:fail(v2, v3, if not v12 then v8 else nil)
        end
    end
end

local function validateNoInstancesOutsideSchema(a1, a2, a3, a4, a5)
    -- Line: 79
    -- upvalues: ErrorSourceStrings (val)
    -- types: a1: userdata, a2: table, a4: string?, a5: boolean?
    local v1 = {}

    for i, j in a1:GetDescendants() do
        if a2[j] == nil then
            table.insert(v1, (j:GetFullName()))
        end
    end

    if #v1 > 0 then
        a3:fail(
            a4 or ErrorSourceStrings.Keys.AssetSchemaUnexpectedItems,
            {
                UnexpectedDescendantPaths = table.concat(v1, ", "),
                detail = ("unauthorized instances found: %*"):format((table.concat(v1, ", "))),
            },
            if not a5 then a1 else nil
        )
    end
end

return function(a1, a2, a3, a4)
    -- Line: 103
    -- upvalues: ErrorSourceStrings (val), validateInstancesFromSchema (val), validateNoInstancesOutsideSchema (val)
    -- types: a1: userdata, a4: table?
    local skipRootClassCheck = if not a4 then nil else a4.skipRootClassCheck
    local missingErrorKey = if not a4 then nil else a4.missingErrorKey
    local unauthorizedErrorKey = if not a4 then nil else a4.unauthorizedErrorKey
    local skipInstanceContext = if not a4 then nil else a4.skipInstanceContext
    local v1 = {}

    if not skipRootClassCheck then
        if a2.ClassName ~= a1.ClassName then
            a3:fail(
                ErrorSourceStrings.Keys.AssetSchemaWrongRootClass,
                {RootClass = a1.ClassName, ExpectedClass = a2.ClassName}
            )
            return
        end

        if a2.Name ~= nil then
            local Name = a2.Name
            local Name_2 = a1.Name

            if not (if type(Name) ~= "table" then
                Name == Name_2
            else
                table.find(Name, Name_2) ~= nil) then
                a3:fail(
                    ErrorSourceStrings.Keys.AssetSchemaWrongRootName,
                    {RootName = a1.Name, ExpectedName = a2.Name}
                )
                return
            end
        end
    end

    validateInstancesFromSchema(a1, a2, v1, a3, missingErrorKey, skipInstanceContext)
    validateNoInstancesOutsideSchema(a1, v1, a3, unauthorizedErrorKey, skipInstanceContext)
end