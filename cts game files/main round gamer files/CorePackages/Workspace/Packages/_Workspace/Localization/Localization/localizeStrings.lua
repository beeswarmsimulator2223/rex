-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.localizeStrings
-- Decompile time: 4.85 ms

local Parent = (script:FindFirstAncestor("Localization")).Parent
local ArgCheck = require(Parent.ArgCheck)

return function(a1, a2) -- Line: 6; upvalues: ArgCheck (val)
    local _error, err, err_2, format, success, success_2, v1
    local v2 = {}

    for k, v in pairs(a2) do
        if typeof(v) ~= "table" then
            if typeof(v) ~= "string" then
                error(string.format("%s in stringsToBeLocalized must be a string or table, got %s instead", k, (typeof(v))))
            else
                success_2, err_2 = pcall(function() -- Line: 37; upvalues: a1 (val), v (val)
                    return a1:Format(v)
                end)
                ArgCheck.isEqual(success_2, true, string.format("LocalizationConsumer finding value for translation key[%s]: %s", k, v))

                v2[k] = success_2 and err_2 or ""
            end
        elseif typeof(v[1]) ~= "string" then
            _error = error
            format = string.format
            v1 = v[1]

            _error(format("%s[1] in stringsToBeLocalized must be a string, got %s instead", k, (typeof(v1))))
        else
            success, err = pcall(function() -- Line: 12; upvalues: a1 (val), v (val)
                return a1:Format(v[1], v)
            end)
            ArgCheck.isEqual(success, true, string.format("LocalizationConsumer finding value for translation key[%s]: %s", k, v[1]))

            v2[k] = success and err or ""
        end
    end

    return v2
end