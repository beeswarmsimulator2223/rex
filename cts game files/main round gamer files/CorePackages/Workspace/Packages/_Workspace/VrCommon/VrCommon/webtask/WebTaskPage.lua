-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VrCommon.VrCommon.webtask.WebTaskPage
-- Decompile time: 2.06 ms

local Parent = script:FindFirstAncestor("VrCommon").Parent
local Url = require(Parent.Http).Url
local u14 = {}
u14.AccountInfo = require(Parent.UrlBuilder).UrlBuilder.static.settings.account

return {
    AccountInfo = "AccountInfo",
    getReturnPath = function(a1) -- Line: 24; upvalues: u14 (val), Url (val); types: a1: string
        local v1 = u14[a1]

        if not v1 then
            return nil
        end

        local v2 = v1()
        local WWW_URL = Url.WWW_URL

        if string.sub(v2, 1, #WWW_URL) ~= WWW_URL then
            return nil
        end

        return "/" .. string.sub(v2, #WWW_URL + 1)
    end,
    PAGES = u14,
    toReturnPath = function(a1, a2) -- Line: 17; types: a1: string, a2: string
        if string.sub(a1, 1, #a2) ~= a2 then
            return nil
        end

        return "/" .. string.sub(a1, #a2 + 1)
    end,
}