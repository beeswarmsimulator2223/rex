-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getDefaultTemplatePlaceId
-- Decompile time: 1.21 ms

local ContentProvider = game:GetService("ContentProvider")
local v1 = game:DefineFastFlag("BuildExperienceConfigurableProductionTemplatePlaceId", false)
local v2 = game:DefineFastString("BuildExperienceProductionTemplatePlaceId", "95206881")
local u17 = {sitetest3 = 70389767, sitetest1 = 75308808508742}
u17.production = v1 and tonumber(v2) or 95206881

return function() -- Line: 21; upvalues: ContentProvider (val), u17 (val)
    local v1
    local success, err = pcall(function() -- Line: 22; upvalues: ContentProvider (upval)
        return ContentProvider.BaseUrl
    end)

    if string.find(if not success then "" else if typeof(err) ~= "string" then "" else err, "sitetest3", 1, true) then
        return u17.sitetest3
    end

    if string.find(v1, "sitetest1", 1, true) then
        return u17.sitetest1
    end

    return u17.production
end