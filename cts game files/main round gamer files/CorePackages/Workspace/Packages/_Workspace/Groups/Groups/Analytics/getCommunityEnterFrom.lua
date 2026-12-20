-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.getCommunityEnterFrom
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("Groups")).Parent
local u12 = {
    communitySidebar = true,
    ItemDetailsPage = true,
    [(require(Parent.SocialLuaAnalytics)).Analytics.Enums.Sources.ProfilePlatform] = true,
}

table.freeze(u12)

return function(a1) -- Line: 18; upvalues: u12 (val); types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        if u12[a1] then
            return a1
        end

        return "unknown"
    end

    return "direct"
end