-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.RobloxUrlUtils.RobloxUrlMap
-- Decompile time: 3.40 ms

local v1
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Regex = require(Parent.UrlMatching).Regex
local FFlagAppChatResolveShareLinkV2 = require(AppChat.Flags.FFlagAppChatResolveShareLinkV2)
local FFlagAppChatPlusReferralAssetCard = require(AppChat.Flags.FFlagAppChatPlusReferralAssetCard)
local FFlagAppChatEarlyTestingLinks = require(AppChat.Flags.FFlagAppChatEarlyTestingLinks)
local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)
local v2 = {"ExperienceDetails"}
local v3 = if not FFlagAppChatGenericShareLinkCard then "[a-fA-F0-9-]+" else "[a-zA-Z0-9-]+"

local function isHexCode(a1) -- Line: 18; types: a1: string
    return string.match(a1, "^[a-fA-F0-9-]+$") ~= nil
end

if not FFlagAppChatResolveShareLinkV2 then
    v1 = {{name = "code", pattern = "[a-fA-F0-9]+"}, {name = "type", pattern = Regex.oneOf(v2)}}
else
    v1 = {}
    local v4 = {name = "type", optional = true, pattern = Regex.oneOf(v2)}
    local v5 = {name = "v", optional = true, pattern = Regex.oneOf({"v2"})}
    v1[1] = {name = "code", pattern = v3}
    v1[2] = v4
    v1[3] = v5
end

return {
    ["/games"] = {
        pathParams = {
            {name = "path", pattern = "games"},
            {name = "id", pattern = "[0-9]+"},
            {name = "name", pattern = "[a-zA-Z0-9_-]+", optional = true},
        },
        queryParams = if not FFlagAppChatEarlyTestingLinks then
            nil
        else
            {{name = "isEarlyTesting", pattern = "true", optional = true}},
        paramCallback = function(a1) -- Line: 26; upvalues: FFlagAppChatEarlyTestingLinks (val); types: a1: table
            local v1 = {placeId = a1.id}
            v1.isEarlyTesting = if not FFlagAppChatEarlyTestingLinks then
                nil
            else
                if a1.isEarlyTesting ~= "true" then nil else true

            return v1
        end,
    },
    ["/share"] = {
        queryParams = v1,
        paramCallback = function(a1)
            -- Line: 33
            -- upvalues: FFlagAppChatResolveShareLinkV2 (val), FFlagAppChatGenericShareLinkCard (val)
            -- types: a1: table
            if not FFlagAppChatResolveShareLinkV2 then
                return {shareLink = {linkId = a1.code, linkType = a1.type}}
            end

            if a1.v == "v2" then
                return {shareLink = {version = 2, linkId = a1.code}}
            end

            if not a1.type then
                return nil
            end

            if FFlagAppChatGenericShareLinkCard
                and not (string.match(a1.code, "^[a-fA-F0-9-]+$") ~= nil) then
                return nil
            end

            return {shareLink = {version = 1, linkId = a1.code, linkType = a1.type}}
        end,
    },
    ["/plus-referral"] = if not FFlagAppChatPlusReferralAssetCard then
        nil
    else
        {
            queryParams = v1,
            paramCallback = function(a1) -- Line: 88; upvalues: FFlagAppChatGenericShareLinkCard (val); types: a1: table
                if a1.code and a1.code ~= "" then
                    if FFlagAppChatGenericShareLinkCard
                        and not (string.match(a1.code, "^[a-fA-F0-9-]+$") ~= nil) then
                        return nil
                    end

                    return {shareLink = {linkType = "PlusReferral", version = 2, linkId = a1.code}}
                end

                return nil
            end,
        },
}