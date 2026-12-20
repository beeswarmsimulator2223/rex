-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.EventReceivers.PreAuthDeepLinkHandler
-- Decompile time: 2.48 ms

local v1, v2
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local User = require(AuthCommon.Thunks.User)
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local PreAuthDeepLinkMap = require(script.Parent.PreAuthDeepLinkMap)
local FFlagEnablePreAuthDeepLinkHandler = require(AuthCommon.Flags.FFlagEnablePreAuthDeepLinkHandler)

local function parseQueryParams(a1) -- Line: 50; types: a1: string
    local v1, v2, v3
    local v4 = {}
    _, v3 = string.find(a1, "?")

    if not v3 then
        return v4
    end

    for i in string.gmatch(string.sub(a1, v3 + 1), "[^&]+") do
        v1, v2 = string.match(i, "([^=]+)=?(.*)")

        if v1 then
            v4[(string.lower(v1))] = v2 or ""
        end
    end

    return v4
end

local function matchesPattern(a1, a2) -- Line: 70; types: a1: string, a2: string
    return string.match(a2, a1) ~= nil
end

local function userIsAuthenticated() -- Line: 74; upvalues: User (val)
    return User.fromLocalStorage().userId ~= -1
end

local function registerPatterns() -- Line: 117; upvalues: PreAuthDeepLinkMap (val), default (val)
    for i, v in ipairs(PreAuthDeepLinkMap) do
        default:registerURL((v.regexPattern:gsub("%%", "\\")))
    end
end

if FFlagEnablePreAuthDeepLinkHandler then
    registerPatterns()
end

return {
    isPreauthDeeplink = function(a1) -- Line: 78; upvalues: PreAuthDeepLinkMap (val); types: a1: string
        if a1 and a1 ~= "" then
            local v1 = string.lower(a1)

            for i, v in ipairs(PreAuthDeepLinkMap) do
                if string.match(v1, v.regexPattern) ~= nil then
                    return true
                end
            end

            return false
        end

        return false
    end,
    firePreauthDeeplink = function(a1, a2)
        -- Line: 94
        -- upvalues: User (val), PreAuthDeepLinkMap (val), parseQueryParams (val)
        -- types: a1: string, a2: table
        if a1 and a1 ~= "" then
            local v1 = string.lower(a1)
            local v2 = User.fromLocalStorage().userId ~= -1

            for i, v in ipairs(PreAuthDeepLinkMap) do
                if string.match(v1, v.regexPattern) ~= nil then
                    if v.preauthOnly and v2 then
                        return nil
                    end

                    return v.handler(parseQueryParams(v3), v4)
                end
            end

            return nil
        end

        return nil
    end,
}