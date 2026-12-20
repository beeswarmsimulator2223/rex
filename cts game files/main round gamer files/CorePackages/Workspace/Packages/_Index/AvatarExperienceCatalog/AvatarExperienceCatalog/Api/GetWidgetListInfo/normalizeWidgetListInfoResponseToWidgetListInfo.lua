-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetWidgetListInfo.normalizeWidgetListInfoResponseToWidgetListInfo
-- Decompile time: 7.94 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local normalize = AvatarExperienceCommon.Utils.normalize
local normalizeBoolean = normalize.normalizeBoolean
local normalizeString = normalize.normalizeString
local normalizeNotEmptyString = normalize.normalizeNotEmptyString
local normalizeNumber = normalize.normalizeNumber
local normalizeStringToBoolean = normalize.normalizeStringToBoolean
local makeNormalizeTableFn = normalize.makeNormalizeTableFn
local makeNormalizeListFn = normalize.makeNormalizeListFn
local makeNormalizeUnionFn = normalize.makeNormalizeUnionFn
local makeNormalizeValueFn = normalize.makeNormalizeValueFn
local makeRequired = normalize.makeRequired
local FFlagAXHeroUnitActionButton = AvatarExperienceFlags.FFlagAXHeroUnitActionButton

require(AvatarExperienceCatalog.Models.WidgetListInfo)

local function makeNormalizeResponsiveValueFn(a1) -- Line: 31; upvalues: makeNormalizeTableFn (val)
    return makeNormalizeTableFn({
        default = a1,
        xSmall = a1,
        small = a1,
        medium = a1,
        large = a1,
        xLarge = a1,
        x2Large = a1,
        landscape = a1,
        portrait = a1,
    })
end

local function makeNormalizedThemeValueFn(a1) -- Line: 45; upvalues: makeNormalizeTableFn (val)
    return makeNormalizeTableFn({default = a1, light = a1, dark = a1})
end

local v1 = makeNormalizeTableFn({
    default = normalizeNumber,
    xSmall = normalizeNumber,
    small = normalizeNumber,
    medium = normalizeNumber,
    large = normalizeNumber,
    xLarge = normalizeNumber,
    x2Large = normalizeNumber,
    landscape = normalizeNumber,
    portrait = normalizeNumber,
})
local v2 = makeNormalizeTableFn({
    r = makeRequired(normalizeNumber),
    g = makeRequired(normalizeNumber),
    b = makeRequired(normalizeNumber),
})
local v3 = makeNormalizeTableFn({x = makeRequired(normalizeNumber), y = makeRequired(normalizeNumber)})
local v4 = makeNormalizeTableFn({
    default = v3,
    xSmall = v3,
    small = v3,
    medium = v3,
    large = v3,
    xLarge = v3,
    x2Large = v3,
    landscape = v3,
    portrait = v3,
})
local v5 = makeNormalizeTableFn({
    type = makeRequired(
        makeNormalizeValueFn({"ImageBackground"})
    ),
    color = v2,
    resourceIdentifier = makeNormalizeTableFn({
        default = normalizeString,
        xSmall = normalizeString,
        small = normalizeString,
        medium = normalizeString,
        large = normalizeString,
        xLarge = normalizeString,
        x2Large = normalizeString,
        landscape = normalizeString,
        portrait = normalizeString,
    }),
    anchorPoint = v4,
    position = v4,
    transparency = v1,
})
local v6 = makeNormalizeTableFn({time = makeRequired(normalizeNumber), color = makeRequired(v2)})
local v7 = makeNormalizeTableFn({time = makeRequired(normalizeNumber), number = makeRequired(normalizeNumber)})
local v8 = makeNormalizeListFn(
    (makeNormalizeUnionFn({
        v5,
        (makeNormalizeTableFn({
            type = makeRequired(
                makeNormalizeValueFn({"GradientBackground"})
            ),
            colorSequence = makeRequired(makeNormalizeListFn(v6)),
            rotation = normalizeNumber,
            transparency = makeNormalizeUnionFn({normalizeNumber, makeNormalizeListFn(v7)}),
            offset = v3,
        })),
    }))
)
local v9 = makeNormalizeTableFn({default = v8, light = v8, dark = v8})
v8 = makeNormalizeTableFn({backgroundLayers = v9})
local v10 = makeNormalizeTableFn({
    backgroundLayers = v9,
    thumbnailAspectRatio = makeNormalizeUnionFn({
        makeNormalizeValueFn({"Wide", "Tall", "Square"}),
        function(a1) -- Line: 106
            if a1 then
                return (tonumber(a1))
            end

            return nil
        end,
    }),
})
local v11 = makeNormalizeListFn(
    (makeNormalizeTableFn({contentType = makeNormalizeValueFn({"ItemName", "AgentName", "Price", "PriceRange"})}))
)
local v12 = makeNormalizeTableFn({
    continueBrowsingTitle = normalizeString,
    shouldUseDefaultTemplatesAcrossTabs = normalizeString,
    creatorNameTileFooterEnabled = normalizeString,
    hydrateOnlyVisibleItems = normalizeStringToBoolean,
    disableOrganicContentFetch = normalizeStringToBoolean,
})
local v13 = makeNormalizeTableFn({
    type = makeRequired(
        makeNormalizeValueFn({"Carousel"})
    ),
    numItemsToShow = normalizeNumber,
    seeAllButton = normalizeBoolean,
    title = normalizeString,
    localizedTitle = normalizeString,
    description = normalizeString,
    localizedDescription = normalizeString,
    widgetStyle = v8,
    cardStyle = v10,
    itemFooters = v11,
    previewRows = v1,
    previewColumns = v1,
})
local v14 = makeNormalizeTableFn({
    type = makeRequired(
        makeNormalizeValueFn({"ItemGroup"})
    ),
    seeAllButton = normalizeBoolean,
    title = normalizeString,
    localizedTitle = normalizeString,
    description = normalizeString,
    localizedDescription = normalizeString,
    widgetStyle = v8,
    cardStyle = v10,
    itemFooters = v11,
    previewRows = v1,
    previewColumns = v1,
})
local v15 = if not FFlagAXHeroUnitActionButton then
    nil
else
    makeNormalizeTableFn({
        action = makeRequired(
            makeNormalizeValueFn({"OpenRobloxPlus", "OpenFreeRobloxPlus"})
        ),
        localizedText = {fn = normalizeNotEmptyString},
    })
local v16 = makeNormalizeTableFn({
    type = makeRequired(
        makeNormalizeValueFn({"HeroUnit"})
    ),
    numItemsToShow = normalizeNumber,
    seeAllButton = normalizeBoolean,
    title = normalizeString,
    localizedTitle = normalizeString,
    description = normalizeString,
    localizedDescription = normalizeString,
    widgetStyle = v8,
    cardStyle = v10,
    itemFooters = v11,
    previewRows = v1,
    previewColumns = v1,
    availableUntil = normalizeString,
    button = v15,
})
local v17 = makeNormalizeTableFn({
    customizedDataMap = v12,
    defaultItemCarouselTemplate = v13,
    defaultItemGroupTemplate = v14,
    defaultTemplate = v14,
})
local v18 = makeNormalizeListFn(
    makeNormalizeUnionFn({
        makeNormalizeTableFn({
            id = makeRequired(normalizeNumber),
            type = makeRequired(
                makeNormalizeValueFn({"Bundle"})
            ),
        }),
        makeNormalizeTableFn({
            id = makeRequired(normalizeNumber),
            type = makeRequired(
                makeNormalizeValueFn({"Asset"})
            ),
        }),
        (makeNormalizeTableFn({
            id = makeRequired(normalizeString),
            type = makeRequired(
                makeNormalizeValueFn({"Look"})
            ),
            displayProperties = makeNormalizeTableFn({animatedAvatarEmoteAssetIds = normalizeString}),
        })),
    })
)
local u277 = makeNormalizeTableFn({
    id = makeRequired(normalizeString),
    type = makeRequired(normalizeString),
    content = makeRequired(v18),
    template = makeRequired(
        makeNormalizeUnionFn({v14, v13, v16})
    ),
    tagId = normalizeString,
})

return (makeNormalizeTableFn({
    configuration = v17,
    widgets = function(a1) -- Line: 227; upvalues: u277 (val)
        local v1, v2, v3

        if typeof(a1) ~= "table" then
            return nil, nil
        end

        local v4 = {}
        local v5 = {}

        for i, j in a1 do
            v2, v3 = u277(j)
            table.insert(v5, v3)

            v1 = (tonumber(i)) + 1
            v4[tostring(v1)] = v2
        end

        local v6 = nil

        if next(v5) then
            v6 = table.concat(v5, " ")
        end

        return v4, v6
    end,
}))