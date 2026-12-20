-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.HttpResponse
-- Decompile time: 0.85 ms

local u0 = {}
u0.__index = u0

function u0.__tostring(a1) -- Line: 3
    local v1 = {}

    for k, v in pairs(a1) do
        table.insert(v1, (string.format("%s = %s", tostring(k), (tostring(v)))))
    end

    table.sort(v1)

    return "<HttpResponse: " .. (table.concat(v1, ", ")) .. ">"
end

function u0.success(a1, a2) -- Line: 14; upvalues: u0 (val)
    return (setmetatable(
        {responseCode = a1, responseBody = a2},
        u0
    ))
end

function u0.error(a1) -- Line: 21; upvalues: u0 (val)
    return (setmetatable(
        {HttpError = a1},
        u0
    ))
end

return u0