-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PioneerInviteFilter.PioneerInviteFilter.PioneerInviteFilter
-- Decompile time: 2.32 ms

local PioneerInviteFilter = script:FindFirstAncestor("PioneerInviteFilter")
local Parent = PioneerInviteFilter.Parent
local HttpRequest = require(Parent.HttpRequest)
local FFlagPioneerHideOtherGameInvites = require(Parent.SharedFlags).FFlagPioneerHideOtherGameInvites
local PioneerUtils = if not FFlagPioneerHideOtherGameInvites then nil else require(Parent.PioneerUtils)
local PostResolveShareLink = require(PioneerInviteFilter.Requests.PostResolveShareLink)
local u26 = if not FFlagPioneerHideOtherGameInvites then false else PioneerUtils.isPioneerLaunch()

local function isForCurrentGame(a1, a2) -- Line: 42; upvalues: PioneerUtils (val); types: a1: table, a2: table?
    local universeId = if not a2 then game.GameId else a2.universeId
    local placeId = if not a2 then game.PlaceId else a2.placeId
    local v1 = tonumber(a1.universeId)

    if v1 ~= nil and v1 > 0 and universeId > 0 then
        return v1 == universeId
    end

    local v2 = tonumber(a1.placeId)

    if v2 ~= nil and not (v2 <= 0) then
        local v3 = true

        if v2 ~= placeId then
            v3 = v2 == PioneerUtils.PioneerInfo.getPioneerRootPlaceId()
        end

        return v3
    end

    return false
end

return {
    isActive = function() -- Line: 37; upvalues: u26 (val)
        return u26
    end,
    isForCurrentGame = isForCurrentGame,
    isShareLinkForCurrentGame = function(a1, a2)
        -- Line: 60
        -- upvalues: HttpRequest (val), PostResolveShareLink (val), isForCurrentGame (val)
        -- types: a1: string, a2: function?
        local u5 = string.match(a1, "[?&]code=([^&#]+)")
        local u9 = string.match(a1, "[?&]type=([^&#]+)")

        if u5 and u9 then
            local success, err, v1 = pcall(function()
                -- Line: 67
                -- upvalues: a2 (val), HttpRequest (upval), PostResolveShareLink (upval), u5 (val), u9 (val)
                local v1 = a2
                    or HttpRequest.config({
                        maxRetryCount = 0,
                        requestFunction = HttpRequest.requestFunctions.HttpRbxApi,
                    })
                return PostResolveShareLink(v1, u5, u9):await()
            end)

            if success and err and v1 and v1.responseBody then
                local experienceInviteData = v1.responseBody.experienceInviteData
                    or v1.responseBody.notificationExperienceInviteData
                local v2 = false

                if experienceInviteData ~= nil then
                    v2 = isForCurrentGame(experienceInviteData)
                end

                return v2
            end

            return false
        end

        return false
    end,
}