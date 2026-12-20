-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useHydrateCatalogSortOnDemandEffect
-- Decompile time: 3.85 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local FFlagAXMigrateAllTabToSduiDev = (require(Parent.AvatarExperienceFlags)).FFlagAXMigrateAllTabToSduiDev
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local WidgetConstants = require(AvatarExperienceCatalog.WidgetConstants)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local selectHydratedWidgetData = require(AvatarExperienceCatalog.State.Selectors.selectHydratedWidgetData)
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)
local u51 = game:DefineFastInt("AXCarouselMaxItems", 50)

local function getContentToHydrate(a1, a2, a3)
    -- Line: 56
    -- upvalues: u51 (val), ItemTypeEnum (val), FFlagAXMigrateAllTabToSduiDev (val)
    -- types: a3: number?
    local v1 = {}
    local content = a1 and a1.content

    if content and #content ~= 0 then
        local type, v2, v3, v4, v5
        local v6 = {}
        local v7 = a2

        for i = 1, (math.min(a3 or u51, #content)) do
            v2 = content[i]
            type = v2.type
            v3 = v6[type]

            if v3 == nil then
                v6[type] = v7 and v7[type] or false
            end

            v4 = v3 and v3[v2.id]
            v5 = false

            if type == ItemTypeEnum.Look then
                v5 = not FFlagAXMigrateAllTabToSduiDev
            end

            if v5 or not v4 then
                table.insert(v1, v2)
            end
        end

        return v1
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 99
    -- upvalues: useCatalogPageMonolithDependencies (val), useNetworking (val), useStore (val), React (val)
    -- upvalues: WidgetConstants (val), selectHydratedWidgetData (val), getContentToHydrate (val)
    -- types: a3: number
    local fetchHydratedWidgetContent = useCatalogPageMonolithDependencies().fetchHydratedWidgetContent
    local u7 = useNetworking()
    local u9 = useStore()
    local u13 = React.useRef(nil)
    local v1 = {a1, a2, a3, u7, fetchHydratedWidgetContent, u9}

    React.useEffect(
        function()
            -- Line: 118
            -- upvalues: a1 (val), WidgetConstants (upval), u13 (val), a2 (val), a3 (val)
            -- upvalues: selectHydratedWidgetData (upval), u9 (val), getContentToHydrate (upval)
            -- upvalues: fetchHydratedWidgetContent (val), u7 (val)
            local id = a1 and a1.id

            if id and a1.type ~= WidgetConstants.Types.MySharedAvatarsWidget then
                if u13.current == id then
                    return
                end

                local v1 = nil

                if a2 and a2.customizedDataMap and a2.customizedDataMap.hydrateOnlyVisibleItems then
                    v1 = a3
                end

                local v2 = selectHydratedWidgetData(u9:getState())
                local v3 = getContentToHydrate(a1, v2, v1)

                if #v3 == 0 then
                    return
                end

                u13.current = id
                fetchHydratedWidgetContent(u7, v3, id)
            end
        end,
        v1
    )
end