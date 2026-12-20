-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Utility.isCallable
-- Decompile time: 0.42 ms

return function(a1) -- Line: 9
    local v1 = true

    if type(a1) ~= "function" then
        if type(a1) ~= "table" or not getmetatable(a1) then
            v1 = false
        else
            v1 = true

            if getmetatable(a1).__call == nil then
                v1 = false
            end
        end
    end

    return v1
end