-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ProfileTemplateSection.Sections.Badges
-- Decompile time: 12.15 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local DataHydration = require(Parent.DataHydration)
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)

require(ProfilePlatform.Components.ProfileTemplateSection.Types)

local function toBadgeInfo(a1) -- Line: 19
    return {
        id = a1.id,
        displayName = a1.displayName,
        displayDescription = a1.displayDescription,
        displayIconImageId = a1.displayIconImageId,
    }
end

local function fetchBadgeInfo(a1)
    -- Line: 28
    -- upvalues: HttpClient (val), Http (val), toBadgeInfo (val)
    -- types: a1: string
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "GET",
            analyticsKey = "badges.get",
            url = ("%*v1/badges/%*"):format(Http.Url.BADGES_URL, a1),
            decode = toBadgeInfo,
        })
    )
end

local function fetchOwnerBadges(a1) -- Line: 37; upvalues: HttpClient (val), Http (val); types: a1: string
    return HttpClient.asPromise(
        HttpClient.fetch({
            method = "GET",
            analyticsKey = "badges.users.get",
            url = ("%*v1/users/%*/badges?sortOrder=Desc&limit=10"):format(Http.Url.BADGES_URL, a1),
            decode = function(a1) -- Line: 42
                local v1
                local v2 = {}

                for i, j in a1.data do
                    v1 = tostring(j.id)
                    v2[v1] = {
                        id = j.id,
                        displayName = j.displayName,
                        displayDescription = j.displayDescription,
                        displayIconImageId = j.displayIconImageId,
                    }
                end

                return v2
            end,
        })
    )
end

return {
    robloxComponentType = "ProfileBadgesCarousel",
    getInputData = function(a1) -- Line: 52
        local badges = if typeof(a1) ~= "table" then nil else a1.badges

        if typeof(badges) == "table" and #badges ~= 0 then
            local v1 = {}

            for i, j in badges do
                table.insert(
                    v1,
                    {badge_id = tostring(j)}
                )
            end

            return {badges = v1}
        end

        return nil
    end,
    loadData = function(a1, a2)
        -- Line: 70
        -- upvalues: DataHydration (val), fetchOwnerBadges (val), HttpClient (val), Http (val), toBadgeInfo (val)
        -- types: a2: string
        local u6 = DataHydration.Badges.getBadgeInfoStore(false)
        local u7 = {}

        for i, j in a1.badges do
            if not u6.getBadgeInfo(j.badge_id).data(false) then
                table.insert(u7, j.badge_id)
            end
        end

        if #u7 == 0 then
            return
        end

        ;(fetchOwnerBadges(a2):catch(function() -- Line: 83
            return {}
        end)):andThen(function(a1)
            -- Line: 86
            -- upvalues: u7 (val), HttpClient (upval), Http (upval), toBadgeInfo (upval), u6 (val)
            -- types: a1: table
            local v1 = {}

            for i, j in u7 do
                if not a1[j] then
                    ((HttpClient.asPromise(
                        (HttpClient.fetch({
                            method = "GET",
                            analyticsKey = "badges.get",
                            url = ("%*v1/badges/%*"):format(Http.Url.BADGES_URL, j),
                            decode = toBadgeInfo,
                        }))
                    )):andThen(function(a1) -- Line: 93; upvalues: u6 (upval), j (val)
                        u6.updateBadges({[j] = a1})
                    end)):catch(function() -- Line: 96
                    end)
                else
                    v1[j] = a1[j]
                end
            end

            if next(v1) then
                u6.updateBadges(v1)
            end
        end)
    end,
}