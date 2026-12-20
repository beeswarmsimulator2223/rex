-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useCatalogSortSeeAllLogging
-- Decompile time: 0.97 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)

require(Parent.AvatarExperienceCommon)

local ImpressionEnums = require(Parent.AvatarExperienceAnalytics).Enums.ImpressionEnums
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)

return function(a1, a2)
    -- Line: 26
    -- upvalues: useCatalogPageMonolithDependencies (val), React (val), ImpressionEnums (val)
    -- types: a1: function?
    local catalogAnalytics = useCatalogPageMonolithDependencies().catalogAnalytics
    local v1 = React.useRef(nil)
    local v2 = {a1, catalogAnalytics, a2}
    local v3 = React.useCallback(
        function() -- Line: 35; upvalues: catalogAnalytics (val), a2 (val), ImpressionEnums (upval), a1 (val)
            catalogAnalytics.widgetInteractionV2(a2, ImpressionEnums.ActionType.SEE_ALL)

            if a1 then
                a1()
            end
        end,
        v2
    )
    local v4 = v1

    if a1 then
        return v4, v3
    end

    return v4, nil
end