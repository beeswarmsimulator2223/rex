-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.parseCommentsError
-- Decompile time: 1.44 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("DataHydration")).Parent

require(Parent.MomentsTypes)

return function(a1) -- Line: 14; upvalues: HttpService (val); types: a1: string?
    if type(a1) == "string" and a1 ~= "" then
        local v1 = string.find(a1, "{", 1, true)
        local success, err = pcall(HttpService.JSONDecode, HttpService, if v1 == nil then a1 else string.sub(a1, v1))

        if success and type(err) == "table" then
            if type(err.errorCode) == "string" and type(err.message) == "string" then
                return {errorCode = err.errorCode, message = err.message}
            end

            return nil
        end

        return nil
    end

    return nil
end