-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.resolveInviteLink
-- Decompile time: 2.56 ms

local Parent = script.Parent
local Parent_2 = Parent:FindFirstAncestor("SocialCards").Parent
local HttpClient = require(Parent_2.HttpClient)
local UrlBase = require(Parent_2.UrlBuilder).UrlBase

require(Parent.InviteTypes)

local toId = require(Parent.toId)
local toNonEmptyString = require(Parent.toNonEmptyString)

local function decode(a1, a2) -- Line: 28; upvalues: toId (val), toNonEmptyString (val); types: a2: table
    local notificationExperienceInviteData = (if typeof(a1) ~= "table" then {} else a1).notificationExperienceInviteData

    if typeof(notificationExperienceInviteData) ~= "table" then
        error("Malformed resolve-link response")
    end

    if (toId(notificationExperienceInviteData.universeId)) ~= a2.universeId then
        return nil
    end

    local v1 = toNonEmptyString(notificationExperienceInviteData.launchData)
    local v2 = toId(notificationExperienceInviteData.placeId)

    if notificationExperienceInviteData.status == "Valid" and v2 ~= nil then
        return {
            placeId = v2,
            gameInstanceId = toNonEmptyString(notificationExperienceInviteData.instanceId),
            launchData = v1,
        }
    end

    return {placeId = a2.rootPlaceId, launchData = v1}
end

return function(a1, a2, a3)
    -- Line: 52
    -- upvalues: HttpClient (val), UrlBase (val), decode (val)
    -- types: a1: string, a2: table
    return (HttpClient.asPromise(
        (HttpClient.fetch({
            method = "POST",
            analyticsKey = "social-cards.resolve-invite-link",
            retry = false,
            url = UrlBase.APIS .. "/sharelinks/v1/resolve-link",
            body = {linkType = "NotificationExperienceInvite", linkId = a1},
            headers = {Accept = "application/json"},
            decode = function(a1) -- Line: 63; upvalues: decode (upval), a2 (val)
                return (decode(a1, a2))
            end,
            network = a3,
        }))
    ):timeout(5)):catch(function() -- Line: 69
        return nil
    end)
end