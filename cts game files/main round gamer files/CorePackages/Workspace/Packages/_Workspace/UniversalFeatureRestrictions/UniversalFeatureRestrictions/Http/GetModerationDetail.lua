-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Http.GetModerationDetail
-- Decompile time: 4.17 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Promise = require(Parent.Promise)
local buildQueryString = require(UniversalFeatureRestrictions.Utils.buildQueryString)

return function(a1)
    -- Line: 20
    -- upvalues: UrlBuilder (val), buildQueryString (val), Promise (val), HttpRbxApiService (val), HttpService (val)
    -- types: a1: table
    local u9 = UrlBuilder.usermoderation.moderationDetail() .. buildQueryString(a1)
    return Promise.new(function(a1, a2)
        -- Line: 24
        -- upvalues: HttpRbxApiService (upval), u9 (val), HttpService (upval)
        task.defer(function()
            -- Line: 25
            -- upvalues: HttpRbxApiService (upval), u9 (upval), HttpService (upval), a1 (val), a2 (val)
            local success, err = pcall(function() -- Line: 26; upvalues: HttpRbxApiService (upval), u9 (upval)
                return HttpRbxApiService:GetAsyncFullUrl(u9, Enum.ThrottlingPriority.Default)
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