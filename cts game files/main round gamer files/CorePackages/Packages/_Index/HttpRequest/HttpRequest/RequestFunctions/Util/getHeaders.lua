-- Script path: game:GetService("CorePackages").Packages._Index.HttpRequest.HttpRequest.RequestFunctions.Util.getHeaders
-- Decompile time: 0.42 ms

return function(a1, a2) -- Line: 1
    local v1 = a1 or {}

    if a2 == "POST" then
        if not v1["Content-Type"] then
            v1["Content-Type"] = "application/json"
        end
    elseif a2 == "PATCH" and not v1["Content-Type"] then
        v1["Content-Type"] = "application/json"
    end

    return v1
end