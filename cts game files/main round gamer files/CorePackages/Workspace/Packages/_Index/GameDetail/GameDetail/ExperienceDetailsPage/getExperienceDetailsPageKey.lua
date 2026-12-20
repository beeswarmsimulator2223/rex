-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.getExperienceDetailsPageKey
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("GameDetail")).Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage

return function(a1) -- Line: 6; upvalues: AppPage (val); types: a1: string?
    if a1 == nil then
        return AppPage.ExperienceDetail .. "-Unknown"
    end

    return AppPage.ExperienceDetail .. "-" .. a1
end