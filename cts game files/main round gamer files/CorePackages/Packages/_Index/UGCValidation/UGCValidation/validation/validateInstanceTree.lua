-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateInstanceTree
-- Decompile time: 2.48 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateWithSchema = require(Parent.util.validateWithSchema)

require(Parent.util.Types)

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: validateWithSchema (val), Analytics (val), Constants (val)
    -- types: a2: userdata
    local v1 = validateWithSchema(a1, a2, a3)

    if v1.success == false then
        Analytics.reportFailure(Analytics.ErrorType.validateInstanceTree, nil, a3)
        return false, {"Detected the following error(s): " .. v1.message}
    end

    local v2 = {}

    if Constants.BANNED_NAMES[a2.Name] then
        table.insert(v2, (string.format("%s has an invalid name", (a2:GetFullName()))))
    end

    for k, v in pairs(a2:GetDescendants()) do
        for k2, i in pairs(Constants.BANNED_CLASS_NAMES) do
            if v:IsA(i) then
                table.insert(v2, (string.format("%s is of type %s which is not allowed", v:GetFullName(), i)))
            end
        end

        if Constants.BANNED_NAMES[v.Name] then
            table.insert(v2, (string.format("%s has an invalid name", (v:GetFullName()))))
        end
    end

    if not (#v2 > 0) then
        return true
    end

    Analytics.reportFailure(Analytics.ErrorType.validateInstanceTree_InvalidDescendants, nil, a3)

    return false, v2
end