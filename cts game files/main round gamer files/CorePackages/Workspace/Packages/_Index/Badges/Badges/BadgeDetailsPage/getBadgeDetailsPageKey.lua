-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgeDetailsPage.getBadgeDetailsPageKey
-- Decompile time: 0.21 ms

return function(a1) -- Line: 1; types: a1: string?
    if a1 == nil then
        return "BadgeDetails-Unknown"
    end

    return (("BadgeDetails-%*"):format(a1))
end