-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.validateWithSchema
-- Decompile time: 8.77 ms

local validateWithSchemaHelper

local function checkName(a1, a2) -- Line: 3
    if type(a1) ~= "table" then
        if type(a1) == "string" then
            return a1 == a2
        end

        return false
    end

    for k, v in pairs(a1) do
        if v == a2 then
            return true
        end
    end

    return false
end

local function getReadableName(a1) -- Line: 16
    if type(a1) == "table" then
        return table.concat(a1, " or ")
    end

    if type(a1) == "string" then
        return a1
    end

    return "*"
end

function validateWithSchemaHelper(a1, a2, a3) -- Line: 25; upvalues: validateWithSchemaHelper (val)
    local ClassName, Name_3, v1, v2, v3, v4

    if a2.ClassName ~= a1.ClassName then
        return {success = false}
    end

    if a1.Name ~= nil then
        local v5
        local Name = a1.Name
        local Name_2 = a2.Name

        if type(Name) ~= "table" then
            v5 = if type(Name) ~= "string" then false else Name == Name_2
        else
            for k, v in pairs(Name) do
                if v == Name_2 then
                    if false then
                        return {success = false}
                    end

                    if a1._ignoreDescendants then
                        assert(not a1._children, "if _ignoreDescendants is true, there should be no descendants in the schema as they would be ignored anyway")

                        for k4, n in a2:GetDescendants() do
                            a3[n] = true
                        end

                        a3[a2] = true

                        return {success = true}
                    end

                    if a1._children then
                        for k2, i in pairs(a1._children) do
                            v3 = false
                            v4 = nil

                            for k3, j in pairs(a2:GetChildren()) do
                                if not a3[j] then
                                    v2 = validateWithSchemaHelper(i, j, a3)

                                    if v2.success then
                                        v3 = true
                                        break
                                    end

                                    if v2.message then
                                        v4 = v2
                                    end
                                end
                            end

                            if not v3 and not i._optional then
                                if v4 then
                                    return v4
                                end

                                v1 = {success = false}
                                ClassName = i.ClassName
                                Name_3 = i.Name
                                v1.message = "Could not find a "
                                    .. ClassName
                                        .. " called "
                                            .. (if type(Name_3) ~= "table" then
                                                if type(Name_3) ~= "string" then "*" else Name_3
                                            else
                                                table.concat(Name_3, " or "))
                                                .. " inside " .. a2.Name

                                return v1
                            end
                        end
                    end

                    a3[a2] = true

                    return {success = true}
                end
            end

            v5 = false
        end

        if not v5 then
            return {success = false}
        end
    end

    if a1._ignoreDescendants then
        assert(not a1._children, "if _ignoreDescendants is true, there should be no descendants in the schema as they would be ignored anyway")

        for i6, i7 in a2:GetDescendants() do
            a3[i7] = true
        end

        a3[a2] = true

        return {success = true}
    end

    if a1._children then
        for k5, m in pairs(a1._children) do
            v3 = false
            v4 = nil

            for k6, i5 in pairs(a2:GetChildren()) do
                if not a3[i5] then
                    v2 = validateWithSchemaHelper(m, i5, a3)

                    if v2.success then
                        v3 = true
                        break
                    end

                    if v2.message then
                        v4 = v2
                    end
                end
            end

            if not v3 and not m._optional then
                if v4 then
                    return v4
                end

                v1 = {success = false}
                ClassName = m.ClassName
                Name_3 = m.Name
                v1.message = "Could not find a "
                    .. ClassName
                        .. " called "
                            .. (if type(Name_3) ~= "table" then
                                if type(Name_3) ~= "string" then "*" else Name_3
                            else
                                table.concat(Name_3, " or "))
                                .. " inside " .. a2.Name

                return v1
            end
        end
    end

    a3[a2] = true

    return {success = true}
end

return function(a1, a2, a3) -- Line: 82; upvalues: validateWithSchemaHelper (val)
    local ClassName, Name_3, v1, v2

    if a2.ClassName ~= a1.ClassName then
        v1 = {success = false}
        ClassName = a1.ClassName
        Name_3 = a1.Name
        v1.message = "Expected top-level instance to be a "
            .. ClassName
                .. " named "
                    .. (if type(Name_3) ~= "table" then
                        if type(Name_3) ~= "string" then "*" else Name_3
                    else
                        table.concat(Name_3, " or "))

        return v1
    end

    if a1.Name ~= nil then
        local Name = a1.Name
        local Name_2 = a2.Name

        if type(Name) ~= "table" then
            v1 = if type(Name) ~= "string" then false else Name == Name_2
        else
            for k, v in pairs(Name) do
                if v == Name_2 then
                    v1 = true

                    if not v1 then
                        v1 = {success = false}
                        ClassName = a1.ClassName
                        Name_3 = a1.Name
                        v1.message = "Expected top-level instance to be a "
                            .. ClassName
                                .. " named "
                                    .. (if type(Name_3) ~= "table" then
                                        if type(Name_3) ~= "string" then "*" else Name_3
                                    else
                                        table.concat(Name_3, " or "))

                        return v1
                    end

                    v1 = {}

                    if not validateWithSchemaHelper(a1, a2, v1).success then
                        return {success = false, message = ""}
                    end

                    v2 = {}

                    for k2, i in pairs(a2:GetDescendants()) do
                        if v1[i] == nil then
                            v2[#v2 + 1] = (i:GetFullName())
                        end
                    end

                    if #v2 > 0 then
                        return {success = false, message = ""}
                    end

                    return {success = true}
                end
            end

            v1 = false
        end

        if not v1 then
            v1 = {success = false}
            ClassName = a1.ClassName
            Name_3 = a1.Name
            v1.message = "Expected top-level instance to be a "
                .. ClassName
                    .. " named "
                        .. (if type(Name_3) ~= "table" then
                            if type(Name_3) ~= "string" then "*" else Name_3
                        else
                            table.concat(Name_3, " or "))

            return v1
        end
    end

    v1 = {}

    if not validateWithSchemaHelper(a1, a2, v1).success then
        return {success = false, message = ""}
    end

    v2 = {}

    for k3, j in pairs(a2:GetDescendants()) do
        if v1[j] == nil then
            v2[#v2 + 1] = (j:GetFullName())
        end
    end

    if #v2 > 0 then
        return {success = false, message = ""}
    end

    return {success = true}
end