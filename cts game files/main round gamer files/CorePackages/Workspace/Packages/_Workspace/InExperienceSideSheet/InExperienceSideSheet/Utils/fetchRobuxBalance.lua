-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Utils.fetchRobuxBalance
-- Decompile time: 1.76 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local toEconomyCurrencyUrl = require(InExperienceSideSheet.Utils.toEconomyCurrencyUrl)
local extractRobuxBalance = require(InExperienceSideSheet.Utils.extractRobuxBalance)

return function(a1)
    -- Line: 9
    -- upvalues: HttpService (val), toEconomyCurrencyUrl (val), ContentProvider (val), extractRobuxBalance (val)
    -- types: a1: function
    (HttpService:RequestInternal({Method = "GET", Url = toEconomyCurrencyUrl(ContentProvider.BaseUrl)})):Start(function(a1_2, a2)
        -- Line: 15
        -- upvalues: HttpService (upval), extractRobuxBalance (upval), a1 (val)
        -- types: a1_2: boolean, a2: table
        if not a1_2 then
            return
        end

        local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)

        if not success then
            return
        end

        local v1 = extractRobuxBalance(err)

        if v1 ~= nil then
            a1(v1)
        end
    end)
end