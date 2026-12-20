-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useGetFullRatingIcon
-- Decompile time: 1.18 ms

local useGetRatingDisplayByUniverseId = require(script.Parent.useGetRatingDisplayByUniverseId)
return function(a1) -- Line: 4; upvalues: useGetRatingDisplayByUniverseId (val)
    local v1 = useGetRatingDisplayByUniverseId(if a1 == "" then nil else a1)
    local fullIconVariant = if type(v1) ~= "table" then nil else v1.fullIconVariant
    local contentId = if type(fullIconVariant) ~= "table" then nil else fullIconVariant.contentId
    local aspectRatio = if type(fullIconVariant) ~= "table" then nil else fullIconVariant.aspectRatio

    if type(contentId) == "string"
        and contentId ~= ""
        and type(aspectRatio) == "number"
        and aspectRatio > 0 then
        return contentId, aspectRatio
    end

    return nil, nil
end