-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.splitOnFirst
-- Decompile time: 0.91 ms

local function TypeError(a1) -- Line: 14
    return a1
end

return function(a1, a2) -- Line: 18
    if type(a1) ~= "string" or type(a2) ~= "string" then
        error("Expected the arguments to be of type `string`")
    end

    if a2 == "" then
        return {a1}
    end

    local v1 = a1:find(a2, 1, true)

    if v1 == nil then
        return {a1}
    end

    return {a1:sub(1, v1 - 1), (a1:sub(v1 + (a2:len())))}
end