-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Http.PostDismissIntervention
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder

return function(a1)
    -- Line: 18
    -- upvalues: UrlBuilder (val), HttpService (val), Promise (val), HttpRbxApiService (val)
    -- types: a1: string
    local u4 = UrlBuilder.usermoderation.dismissIntervention()
    local u9 = HttpService:JSONEncode({intervention_id = a1})

    return Promise.new(function(a1, a2)
        -- Line: 24
        -- upvalues: HttpRbxApiService (upval), u4 (val), u9 (val), HttpService (upval)
        task.defer(function()
            -- Line: 25
            -- upvalues: HttpRbxApiService (upval), u4 (upval), u9 (upval), HttpService (upval), a1 (val), a2 (val)
            local success, err = pcall(function()
                -- Line: 26
                -- upvalues: HttpRbxApiService (upval), u4 (upval), u9 (upval)
                return HttpRbxApiService:PostAsyncFullUrl(u4, u9, Enum.ThrottlingPriority.Default)
            end)

            if not success then
                a2({error = "HTTP request failed", details = err})
                return
            end

            local success_2, err_2 = pcall(function() -- Line: 31; upvalues: HttpService (upval), err (val)
                return HttpService:JSONDecode(err)
            end)

            if success_2 then
                a1(err_2)
                return
            end

            a2({error = "Failed to parse JSON response", details = err_2})
        end)
    end)
end