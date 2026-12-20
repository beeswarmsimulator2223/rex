-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.parseApiError
-- Decompile time: 0.41 ms

require(script.Parent.types)
return function(a1) -- Line: 6
    if typeof(a1) ~= "table" then
        return nil
    end

    local code = a1.code
    local message = a1.message

    if typeof(code) == "number" and typeof(message) == "string" then
        return {code = code, message = message, details = a1.details}
    end

    return nil
end