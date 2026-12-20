-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.getSingleSignOnUrls
-- Decompile time: 2.18 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies

return function(a1) -- Line: 26; upvalues: getAppFeaturePolicies (val), UrlBuilder (val)
    local v1
    local v2 = (if not a1 then getAppFeaturePolicies() else a1).getUrlAuthRoutes()
    local v3 = {}
    local v4 = v1.getLinkedAuthEndpointsEnabled()

    if v2.account then
        v3.account = UrlBuilder.fromString("auth" .. ":" .. v2.account)
    end

    if not v4 then
        if v2.connect then
            v3.connect = UrlBuilder.fromString("auth" .. ":" .. v2.connect)
        end
    elseif v2.linkedLogin then
        v3.connect = UrlBuilder.fromString("auth" .. ":" .. v2.linkedLogin)
    elseif v2.connect then
        v3.connect = UrlBuilder.fromString("auth" .. ":" .. v2.connect)
    end

    if v2.disconnect then
        v3.disconnect = UrlBuilder.fromString("auth" .. ":" .. v2.disconnect)
    end

    if not v4 then
        if v2.login then
            v3.login = UrlBuilder.fromString("auth" .. ":" .. v2.login)
        end
    elseif v2.externalLogin then
        v3.login = UrlBuilder.fromString("auth" .. ":" .. v2.externalLogin)
    elseif v2.login then
        v3.login = UrlBuilder.fromString("auth" .. ":" .. v2.login)
    end

    if not v4 then
        if v2.signup then
            v3.signup = UrlBuilder.fromString("auth" .. ":" .. v2.signup)
        end
    elseif v2.linkedSignup then
        v3.signup = UrlBuilder.fromString("auth" .. ":" .. v2.linkedSignup)
    elseif v2.signup then
        v3.signup = UrlBuilder.fromString("auth" .. ":" .. v2.signup)
    end

    if v4 then
        v3.linkingPlatform = v1.getLinkingPlatform()
    end

    return v3
end