-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.useWidgetListInfoViewModel
-- Decompile time: 26.72 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Responsive = require(Parent.Responsive)
local u28 = Responsive.GetInputModeStore(false)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXNoCarouselsOnCatalogWithGamepad = require(AvatarExperienceCatalog.Flags.FFlagAXNoCarouselsOnCatalogWithGamepad)
local FFlagAXHeroUnitActionButton = AvatarExperienceFlags.FFlagAXHeroUnitActionButton

require(AvatarExperienceCatalog.Models.WidgetListInfo)
require(script.Parent.WidgetListInfoViewModel)

local WidgetListBreakPointEnum = require(script.Parent.WidgetListBreakPointEnum)
local v1 = {{contentType = "ItemName"}, {contentType = "Price"}, {contentType = "AgentName"}}
local u59 = {type = "Carousel", numItemsToShow = 12, itemFooters = v1}
u59.previewRows = {default = 1}
u59.previewColumns = {
    default = 3,
    medium = 4,
    large = 5,
    xLarge = 7,
    x2Large = 9,
}
local u62 = {type = "ItemGroup", itemFooters = v1}
u62.previewRows = {default = 1}
u62.previewColumns = {
    default = 3,
    medium = 4,
    large = 5,
    xLarge = 7,
    x2Large = 9,
}
local u65 = {type = "HeroUnit", itemFooters = v1}
u65.previewRows = {default = 1}
u65.previewColumns = {
    default = 3,
    medium = 4,
    large = 5,
    xLarge = 7,
    x2Large = 9,
}
local u68 = {
    Default = "default",
    XSmall = "xSmall",
    Small = "small",
    Medium = "medium",
    Large = "large",
    XLarge = "xLarge",
    X2Large = "x2Large",
    Landscape = "landscape",
    Portrait = "portrait",
}
local u69 = {Dark = "dark", Light = "light", Default = "default"}

local function getQueryStringForSearchWidgets(a1) -- Line: 74
    if a1 and a1.searchKeyword then
        local v1 = {a1.searchKeyword}

        if a1.sortAndFilters and a1.sortAndFilters.SelectedTopics then
            for i, j in a1.sortAndFilters.SelectedTopics do
                table.insert(v1, 1, j)
            end
        end

        return table.concat(v1, " ")
    end

    return nil
end

local function getDefaultItemGroupTemplate(a1) -- Line: 89; upvalues: Cryo (val), u62 (val)
    if a1 and a1.defaultItemGroupTemplate then
        return Cryo.Dictionary.join(u62, a1.defaultItemGroupTemplate)
    end

    if a1 and a1.defaultTemplate then
        return Cryo.Dictionary.join(u62, a1.defaultTemplate)
    end

    return u62
end

local function getDefaultCarouselTemplate(a1) -- Line: 100; upvalues: Cryo (val), u59 (val)
    if a1 and a1.defaultItemCarouselTemplate then
        return Cryo.Dictionary.join(u59, a1.defaultItemCarouselTemplate)
    end

    return u59
end

local function getResponsiveValue(a1, a2) -- Line: 107; upvalues: u68 (val); types: a2: string?
    if not a1 then
        return nil
    end

    local v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]

    if a1[v1] then
        return a1[v1]
    end

    return a1.default
end

local function getThemeValue(a1, a2) -- Line: 115; upvalues: u69 (val); types: a2: string?
    if not a1 then
        return nil
    end

    local v1 = if not a2 then "default" else if not u69[a2] then "default" else u69[a2]

    if a1[v1] then
        return a1[v1]
    end

    return a1.default
end

local function colorToColor3(a1) -- Line: 123
    return Color3.new(a1.r, a1.g, a1.b)
end

local function pointToVector2(a1) -- Line: 127
    return Vector2.new(a1.x, a1.y)
end

local function pointToUDim2(a1) -- Line: 131
    return UDim2.fromOffset(a1.x, a1.y)
end

local function formatResponsivePointToVector(a1, a2)
    -- Line: 135
    -- upvalues: u68 (val), pointToVector2 (val)
    -- types: a2: string?
    local default

    if a1 then
        local v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default = if not a1[v1] then a1.default else a1[v1]
    else
        default = nil
    end

    return pointToVector2(
        if not default then {x = 0, y = 0} else default
    )
end

local function formatResponsivePointToUDim2(a1, a2)
    -- Line: 143
    -- upvalues: u68 (val), pointToUDim2 (val)
    -- types: a2: string?
    local default

    if a1 then
        local v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default = if not a1[v1] then a1.default else a1[v1]
    else
        default = nil
    end

    return pointToUDim2(
        if not default then {x = 0, y = 0} else default
    )
end

local function formatColorSequence(a1) -- Line: 151; upvalues: colorToColor3 (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (ColorSequenceKeypoint.new(j.time, (colorToColor3(j.color)))))
    end

    return ColorSequence.new(v1)
end

local function formatNumberSequence(a1) -- Line: 159
    if type(a1) == "number" then
        return NumberSequence.new(a1)
    end

    if #a1 == 0 then
        return nil
    end

    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (NumberSequenceKeypoint.new(j.time, j.number)))
    end

    return NumberSequence.new(v1)
end

local function formatImageBackground(a1, a2) -- Line: 173; upvalues: u68 (val); types: a2: string?
    local default_3, default_4, v1, v2, v3, v4

    if not a1.anchorPoint then
        v1 = nil
    else
        local default
        local anchorPoint = a1.anchorPoint

        if anchorPoint then
            v3 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
            default = if not anchorPoint[v3] then anchorPoint.default else anchorPoint[v3]
        else
            default = nil
        end

        v3 = if not default then {x = 0, y = 0} else default
        v1 = Vector2.new(v3.x, v3.y)
    end

    if not a1.position then
        v2 = nil
    else
        local default_2, v5
        local position = a1.position

        if position then
            v5 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
            default_2 = if not position[v5] then position.default else position[v5]
        else
            default_2 = nil
        end

        v5 = if not default_2 then {x = 0, y = 0} else default_2
        v2 = UDim2.fromOffset(v5.x, v5.y)
    end

    local v6 = {type = "ImageBackground"}

    if not a1.resourceIdentifier then
        default_3 = nil
    else
        local resourceIdentifier = a1.resourceIdentifier

        if resourceIdentifier then
            v4 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
            default_3 = if not resourceIdentifier[v4] then
                resourceIdentifier.default
            else
                resourceIdentifier[v4]
        else
            default_3 = nil
        end
    end

    v6.resourceIdentifier = default_3

    if not a1.color then
        v3 = nil
    else
        local color = a1.color
        v3 = Color3.new(color.r, color.g, color.b)
    end

    v6.color = v3
    v6.anchorPoint = v1
    v6.position = v2

    if not a1.transparency then
        default_4 = nil
    else
        local transparency = a1.transparency

        if transparency then
            v4 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
            default_4 = if not transparency[v4] then transparency.default else transparency[v4]
        else
            default_4 = nil
        end
    end

    v6.transparency = default_4

    return v6
end

local function formatGradientBackground(a1)
    -- Line: 197
    -- upvalues: formatColorSequence (val), formatNumberSequence (val)
    local v1
    local v2 = {
        type = "GradientBackground",
        colorSequence = formatColorSequence(a1.colorSequence),
        rotation = a1.rotation,
        transparency = if not a1.transparency then nil else formatNumberSequence(a1.transparency),
    }

    if not a1.offset then
        v1 = nil
    else
        local offset = a1.offset
        v1 = Vector2.new(offset.x, offset.y)
    end

    v2.offset = v1

    return v2
end

local function getFormattedBackgroundLayers(a1, a2, a3)
    -- Line: 211
    -- upvalues: u69 (val), formatImageBackground (val), formatGradientBackground (val)
    -- types: a2: string, a3: string?
    local default, v1

    if a1 then
        v1 = if not a3 then "default" else if not u69[a3] then "default" else u69[a3]
        default = if not a1[v1] then a1.default else a1[v1]
    else
        default = nil
    end

    if not default then
        default = {}
    end

    v1 = {}

    for i, j in default do
        if j.type == "ImageBackground" then
            table.insert(v1, (formatImageBackground(j, a2)))
        elseif j.type == "GradientBackground" then
            table.insert(v1, (formatGradientBackground(j)))
        end
    end

    return v1
end

local function formatCardStyle(a1, a2, a3)
    -- Line: 228
    -- upvalues: getFormattedBackgroundLayers (val)
    -- types: a2: string, a3: string?
    return {
        backgroundLayers = if not a1.backgroundLayers then
            nil
        else
            getFormattedBackgroundLayers(a1.backgroundLayers, a2, a3),
        thumbnailAspectRatio = a1.thumbnailAspectRatio,
    }
end

local function formatWidgetStyle(a1, a2, a3)
    -- Line: 241
    -- upvalues: getFormattedBackgroundLayers (val)
    -- types: a2: string, a3: string?
    return {
        backgroundLayers = if not a1.backgroundLayers then
            nil
        else
            getFormattedBackgroundLayers(a1.backgroundLayers, a2, a3),
    }
end

local function formatWidgetTemplateAsItemGroup(a1, a2, a3)
    -- Line: 253
    -- upvalues: u68 (val), getFormattedBackgroundLayers (val)
    -- types: a2: string, a3: string?
    local default, default_2, v1
    local previewColumns = a1.previewColumns

    if previewColumns then
        v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default = if not previewColumns[v1] then previewColumns.default else previewColumns[v1]
    else
        default = nil
    end

    local previewRows = a1.previewRows

    if previewRows then
        local v2 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default_2 = if not previewRows[v2] then previewRows.default else previewRows[v2]
    else
        default_2 = nil
    end

    local v3 = {
        type = "ItemGroup",
        seeAllButton = a1.seeAllButton,
        title = a1.title,
        localizedTitle = a1.localizedTitle,
        description = a1.description,
        localizedDescription = a1.localizedDescription,
        itemFooters = a1.itemFooters,
    }

    if not a1.widgetStyle then
        v1 = nil
    else
        local widgetStyle = a1.widgetStyle
        v1 = {
            backgroundLayers = if not widgetStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(widgetStyle.backgroundLayers, a2, a3),
        }
    end

    v3.widgetStyle = v1

    if not a1.cardStyle then
        v1 = nil
    else
        local cardStyle = a1.cardStyle
        v1 = {
            backgroundLayers = if not cardStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(cardStyle.backgroundLayers, a2, a3),
            thumbnailAspectRatio = cardStyle.thumbnailAspectRatio,
        }
    end

    v3.cardStyle = v1
    v3.previewRows = default_2 or 1
    v3.previewColumns = default or 1

    return v3
end

local function formatWidgetTemplateAsCarousel(a1, a2, a3)
    -- Line: 275
    -- upvalues: u68 (val), getFormattedBackgroundLayers (val)
    -- types: a2: string, a3: string?
    local default, default_2, v1
    local previewColumns = a1.previewColumns

    if previewColumns then
        v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default = if not previewColumns[v1] then previewColumns.default else previewColumns[v1]
    else
        default = nil
    end

    local previewRows = a1.previewRows

    if previewRows then
        local v2 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default_2 = if not previewRows[v2] then previewRows.default else previewRows[v2]
    else
        default_2 = nil
    end

    local v3 = {
        type = "Carousel",
        numItemsToShow = a1.numItemsToShow,
        seeAllButton = a1.seeAllButton,
        title = a1.title,
        localizedTitle = a1.localizedTitle,
        description = a1.description,
        localizedDescription = a1.localizedDescription,
        itemFooters = a1.itemFooters,
    }

    if not a1.widgetStyle then
        v1 = nil
    else
        local widgetStyle = a1.widgetStyle
        v1 = {
            backgroundLayers = if not widgetStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(widgetStyle.backgroundLayers, a2, a3),
        }
    end

    v3.widgetStyle = v1

    if not a1.cardStyle then
        v1 = nil
    else
        local cardStyle = a1.cardStyle
        v1 = {
            backgroundLayers = if not cardStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(cardStyle.backgroundLayers, a2, a3),
            thumbnailAspectRatio = cardStyle.thumbnailAspectRatio,
        }
    end

    v3.cardStyle = v1
    v3.previewRows = default_2 or 1
    v3.previewColumns = default or 1

    return v3
end

local function formatWidgetTemplateAsHeroUnit(a1, a2, a3)
    -- Line: 298
    -- upvalues: u68 (val), getFormattedBackgroundLayers (val), FFlagAXHeroUnitActionButton (val)
    -- types: a2: string, a3: string?
    local default, default_2, v1
    local previewColumns = a1.previewColumns

    if previewColumns then
        v1 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default = if not previewColumns[v1] then previewColumns.default else previewColumns[v1]
    else
        default = nil
    end

    local previewRows = a1.previewRows

    if previewRows then
        local v2 = if not a2 then "default" else if not u68[a2] then "default" else u68[a2]
        default_2 = if not previewRows[v2] then previewRows.default else previewRows[v2]
    else
        default_2 = nil
    end

    local v3 = {
        type = "HeroUnit",
        numItemsToShow = a1.numItemsToShow,
        seeAllButton = a1.seeAllButton,
        title = a1.title,
        localizedTitle = a1.localizedTitle,
        description = a1.description,
        localizedDescription = a1.localizedDescription,
        itemFooters = a1.itemFooters,
    }

    if not a1.widgetStyle then
        v1 = nil
    else
        local widgetStyle = a1.widgetStyle
        v1 = {
            backgroundLayers = if not widgetStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(widgetStyle.backgroundLayers, a2, a3),
        }
    end

    v3.widgetStyle = v1

    if not a1.cardStyle then
        v1 = nil
    else
        local cardStyle = a1.cardStyle
        v1 = {
            backgroundLayers = if not cardStyle.backgroundLayers then
                nil
            else
                getFormattedBackgroundLayers(cardStyle.backgroundLayers, a2, a3),
            thumbnailAspectRatio = cardStyle.thumbnailAspectRatio,
        }
    end

    v3.cardStyle = v1
    v3.previewRows = default_2 or 1
    v3.previewColumns = default or 1
    v3.availableUntil = a1.availableUntil
    v3.button = if not FFlagAXHeroUnitActionButton then nil else a1.button

    return v3
end

local function mergeCardStyle(a1, a2) -- Line: 323; upvalues: Cryo (val)
    if not a1 and not a2 then
        return nil
    end

    local thumbnailAspectRatio = if not a2 then nil else a2.thumbnailAspectRatio
    local thumbnailAspectRatio_2 = if not a1 then nil else a1.thumbnailAspectRatio
    local v1 = {
        thumbnailAspectRatio = if thumbnailAspectRatio ~= nil then thumbnailAspectRatio else thumbnailAspectRatio_2,
    }
    v1.backgroundLayers = Cryo.Dictionary.join(
        if not a1 then {} else if not a1.backgroundLayers then {} else a1.backgroundLayers,
        if not a2 then {} else if not a2.backgroundLayers then {} else a2.backgroundLayers
    )

    return v1
end

local function mergeWidgetStyle(a1, a2) -- Line: 339; upvalues: Cryo (val)
    if not a1 and not a2 then
        return nil
    end

    return {
        backgroundLayers = Cryo.Dictionary.join(
            if not a1 then {} else if not a1.backgroundLayers then {} else a1.backgroundLayers,
            if not a2 then {} else if not a2.backgroundLayers then {} else a2.backgroundLayers
        ),
    }
end

local function mergeItemGroupTemplates(a1, a2)
    -- Line: 354
    -- upvalues: mergeWidgetStyle (val), mergeCardStyle (val), Cryo (val)
    local v1 = {type = "ItemGroup"}
    local seeAllButton = if a2.seeAllButton ~= nil then a2.seeAllButton else a1.seeAllButton
    v1.seeAllButton = seeAllButton
    local title = if a2.title ~= nil then a2.title else a1.title
    v1.title = title
    local localizedTitle = if a2.localizedTitle ~= nil then
        a2.localizedTitle
    else
        a1.localizedTitle
    v1.localizedTitle = localizedTitle
    local description = if a2.description ~= nil then a2.description else a1.description
    v1.description = description
    local localizedDescription = if a2.localizedDescription ~= nil then
        a2.localizedDescription
    else
        a1.localizedDescription
    v1.localizedDescription = localizedDescription
    local itemFooters = if a2.itemFooters ~= nil then a2.itemFooters else a1.itemFooters
    v1.itemFooters = itemFooters
    v1.widgetStyle = mergeWidgetStyle(a1.widgetStyle, a2.widgetStyle)
    v1.cardStyle = mergeCardStyle(a1.cardStyle, a2.cardStyle)
    v1.previewRows = Cryo.Dictionary.join(
        a1.previewRows or {},
        a2.previewRows or {}
    )
    v1.previewColumns = Cryo.Dictionary.join(
        a1.previewColumns or {},
        a2.previewColumns or {}
    )

    return v1
end

local function mergeCarouselTemplates(a1, a2)
    -- Line: 373
    -- upvalues: mergeWidgetStyle (val), mergeCardStyle (val), Cryo (val)
    local v1 = {type = "Carousel"}
    local numItemsToShow = if a2.numItemsToShow ~= nil then
        a2.numItemsToShow
    else
        a1.numItemsToShow
    v1.numItemsToShow = numItemsToShow
    local seeAllButton = if a2.seeAllButton ~= nil then a2.seeAllButton else a1.seeAllButton
    v1.seeAllButton = seeAllButton
    local title = if a2.title ~= nil then a2.title else a1.title
    v1.title = title
    local localizedTitle = if a2.localizedTitle ~= nil then
        a2.localizedTitle
    else
        a1.localizedTitle
    v1.localizedTitle = localizedTitle
    local description = if a2.description ~= nil then a2.description else a1.description
    v1.description = description
    local localizedDescription = if a2.localizedDescription ~= nil then
        a2.localizedDescription
    else
        a1.localizedDescription
    v1.localizedDescription = localizedDescription
    local itemFooters = if a2.itemFooters ~= nil then a2.itemFooters else a1.itemFooters
    v1.itemFooters = itemFooters
    v1.widgetStyle = mergeWidgetStyle(a1.widgetStyle, a2.widgetStyle)
    v1.cardStyle = mergeCardStyle(a1.cardStyle, a2.cardStyle)
    v1.previewRows = Cryo.Dictionary.join(
        a1.previewRows or {},
        a2.previewRows or {}
    )
    v1.previewColumns = Cryo.Dictionary.join(
        a1.previewColumns or {},
        a2.previewColumns or {}
    )

    return v1
end

local function mergeHeroUnitTemplates(a1, a2)
    -- Line: 393
    -- upvalues: mergeWidgetStyle (val), mergeCardStyle (val), Cryo (val), FFlagAXHeroUnitActionButton (val)
    local v1 = {type = "HeroUnit"}
    local numItemsToShow = if a2.numItemsToShow ~= nil then
        a2.numItemsToShow
    else
        a1.numItemsToShow
    v1.numItemsToShow = numItemsToShow
    local seeAllButton = if a2.seeAllButton ~= nil then a2.seeAllButton else a1.seeAllButton
    v1.seeAllButton = seeAllButton
    local title = if a2.title ~= nil then a2.title else a1.title
    v1.title = title
    local localizedTitle = if a2.localizedTitle ~= nil then
        a2.localizedTitle
    else
        a1.localizedTitle
    v1.localizedTitle = localizedTitle
    local description = if a2.description ~= nil then a2.description else a1.description
    v1.description = description
    local localizedDescription = if a2.localizedDescription ~= nil then
        a2.localizedDescription
    else
        a1.localizedDescription
    v1.localizedDescription = localizedDescription
    local itemFooters = if a2.itemFooters ~= nil then a2.itemFooters else a1.itemFooters
    v1.itemFooters = itemFooters
    v1.widgetStyle = mergeWidgetStyle(a1.widgetStyle, a2.widgetStyle)
    v1.cardStyle = mergeCardStyle(a1.cardStyle, a2.cardStyle)
    v1.previewRows = Cryo.Dictionary.join(
        a1.previewRows or {},
        a2.previewRows or {}
    )
    v1.previewColumns = Cryo.Dictionary.join(
        a1.previewColumns or {},
        a2.previewColumns or {}
    )
    local availableUntil = if a2.availableUntil ~= nil then
        a2.availableUntil
    else
        a1.availableUntil
    v1.availableUntil = availableUntil
    v1.button = if not FFlagAXHeroUnitActionButton then
        nil
    else
        if a2.button ~= nil then a2.button else a1.button

    return v1
end

local function convertCarouselTemplateToItemGroupTemplate(a1) -- Line: 415
    local v1 = table.clone(a1)
    v1.type = "ItemGroup"
    v1.numItemsToShow = nil

    return v1
end

local function formatWidgetListStateToWidgetListInfoViewModel(a1, a2, a3, a4)
    -- Line: 424
    -- upvalues: FFlagAXNoCarouselsOnCatalogWithGamepad (val), Responsive (val), Cryo (val), u59 (val), u62 (val)
    -- upvalues: formatWidgetTemplateAsHeroUnit (val), mergeHeroUnitTemplates (val), u65 (val)
    -- upvalues: formatWidgetTemplateAsCarousel (val), mergeCarouselTemplates (val)
    -- upvalues: formatWidgetTemplateAsItemGroup (val), mergeItemGroupTemplates (val)
    -- types: a1: table?, a2: string, a3: string?, a4: string?
    local v1, v2
    local v3 = {configuration = {}, widgets = {}}
    local Configuration = if not a1 then nil else a1.Configuration
    local v4 = if not FFlagAXNoCarouselsOnCatalogWithGamepad then
        nil
    else
        a4 ~= Responsive.Input.Directional
    local v5 = if not Configuration then
        u59
    else
        if not Configuration.defaultItemCarouselTemplate then
            u59
        else
            Cryo.Dictionary.join(u59, Configuration.defaultItemCarouselTemplate)
    local v6 = if not Configuration then
        if not Configuration then
            u62
        else
            if not Configuration.defaultTemplate then
                u62
            else
                Cryo.Dictionary.join(u62, Configuration.defaultTemplate)
    else
        if not Configuration.defaultItemGroupTemplate then
            if not Configuration then
                u62
            else
                if not Configuration.defaultTemplate then
                    u62
                else
                    Cryo.Dictionary.join(u62, Configuration.defaultTemplate)
        else
            Cryo.Dictionary.join(u62, Configuration.defaultItemGroupTemplate)

    if a1 and a1.Details then
        local template_2, template_3, type_2, v7, v8, v9, v10, widgets
        local Details = a1.Details
        local v11 = nil
        local v12 = nil
        v1, v2, v7 = a2, a3, a1

        for i, j in Details, v11, v12 do
            if not FFlagAXNoCarouselsOnCatalogWithGamepad then
                template_2 = nil
            elseif j.template.type ~= "Carousel" or v4 then
                template_2 = j.template
            else
                template_2 = table.clone(j.template)
                template_2.type = "ItemGroup"
                template_2.numItemsToShow = nil
            end

            type_2 = (if not FFlagAXNoCarouselsOnCatalogWithGamepad then j.template else template_2).type
            v9 = type_2 == "Carousel"
            v8 = if type_2 == "HeroUnit" then
                formatWidgetTemplateAsHeroUnit(mergeHeroUnitTemplates(u65, template_3), v1, v2)
            else
                if not v9 then
                    formatWidgetTemplateAsItemGroup(mergeItemGroupTemplates(v6, template_3), v1, v2)
                else
                    formatWidgetTemplateAsCarousel(mergeCarouselTemplates(v5, template_3), v1, v2)
            widgets = v3.widgets
            v10 = {
                id = j.id,
                type = j.type,
                content = j.content,
                tagId = j.tagId,
                template = v8,
                requestId = v7.RequestId,
            }
            widgets[i] = v10
        end
    end

    if Configuration then
        v3.configuration.customizedDataMap = Configuration.customizedDataMap
    end

    v3.configuration.defaultItemGroupTemplate = formatWidgetTemplateAsItemGroup(v6, v1, v2)
    v3.configuration.defaultItemCarouselTemplate = formatWidgetTemplateAsCarousel(v5, v1, v2)

    return v3
end

return function(a1, a2, a3)
    -- Line: 507
    -- upvalues: WidgetListBreakPointEnum (val), FFlagAXNoCarouselsOnCatalogWithGamepad (val), useSignalState (val)
    -- upvalues: u28 (val), React (val), getQueryStringForSearchWidgets (val), useSelector (val), useTokens (val)
    -- upvalues: formatWidgetListStateToWidgetListInfoViewModel (val)
    -- types: a1: string?, a2: string?
    local Default = if not a3 then WidgetListBreakPointEnum.Default else a3
    local u11 = if not FFlagAXNoCarouselsOnCatalogWithGamepad then
        nil
    else
        useSignalState(u28.getLastInputType)
    local v1 = {a1, a2}
    local u25 = useSelector(
        (React.useCallback(
            function(a1_2) -- Line: 516; upvalues: a1 (val), getQueryStringForSearchWidgets (upval), a2 (val)
                local v1 = a1_2.SearchesParameters[a1]
                local v2 = v1 and v1.searchKeyword ~= nil
                local v3 = getQueryStringForSearchWidgets(v1)

                if v2 then
                    return a1_2.AvatarExperience.Common.Widgets.SearchPageWidgetInfo[v3]
                end

                if a2 then
                    return a1_2.AvatarExperience.Common.Widgets.ContextWidgetInfo[a2]
                end

                return a1_2.AvatarExperience.Common.Widgets.WidgetInfo
            end,
            v1
        ))
    )
    local u27 = useTokens()

    return (React.useMemo(
        function()
            -- Line: 532
            -- upvalues: formatWidgetListStateToWidgetListInfoViewModel (upval), u25 (val), Default (val), u27 (val)
            -- upvalues: FFlagAXNoCarouselsOnCatalogWithGamepad (upval), u11 (val)
            return (formatWidgetListStateToWidgetListInfoViewModel(u25, Default, u27.Config.ColorMode.Name, if not FFlagAXNoCarouselsOnCatalogWithGamepad then nil else u11))
        end,
        {
            u27.Config.ColorMode.Name,
            u25,
            Default,
            if not FFlagAXNoCarouselsOnCatalogWithGamepad then nil else u11,
        }
    ))
end