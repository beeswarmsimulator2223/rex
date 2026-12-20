-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HttpClient.HttpClient.httpStatus
-- Decompile time: 0.58 ms

return {
    isSuccess = function(a1) -- Line: 4; types: a1: number
        if a1 == 304 then
            return true
        end

        local v1 = false

        if a1 >= 200 then
            v1 = a1 < 300
        end

        return v1
    end,
}