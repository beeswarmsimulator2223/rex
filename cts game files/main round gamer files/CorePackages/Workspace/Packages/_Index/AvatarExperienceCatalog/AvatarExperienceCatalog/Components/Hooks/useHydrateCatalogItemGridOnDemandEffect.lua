-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useHydrateCatalogItemGridOnDemandEffect
-- Decompile time: 3.23 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local FFlagAXSduiCatalogItemGridHydrateOverlappingPages = require(Parent.AvatarExperienceFlags).FFlagAXSduiCatalogItemGridHydrateOverlappingPages
local useNetworking = require(Parent.AvatarExperienceCommon).Hooks.useNetworking
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

local selectHydratedWidgetData = require(AvatarExperienceCatalog.State.Selectors.selectHydratedWidgetData)
local getCatalogContentToHydrate = require(AvatarExperienceCatalog.Utils.getCatalogContentToHydrate)
local useCatalogPageMonolithDependencies = require(AvatarExperienceCatalog.Providers.useCatalogPageMonolithDependencies)
local u45 = {}
local u46 = 0

return function(a1, a2)
    -- Line: 55
    -- upvalues: useCatalogPageMonolithDependencies (val), useNetworking (val), useStore (val), React (val)
    -- upvalues: FFlagAXSduiCatalogItemGridHydrateOverlappingPages (val), u45 (val), selectHydratedWidgetData (val)
    -- upvalues: getCatalogContentToHydrate (val), u46 (ref), Promise (val)
    -- types: a1: string?, a2: table?
    local fetchHydratedWidgetContent = useCatalogPageMonolithDependencies().fetchHydratedWidgetContent
    local u6 = useNetworking()
    local u8 = useStore()
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u22 = if not FFlagAXSduiCatalogItemGridHydrateOverlappingPages then nil else React.useRef({})
    local v1 = {a1, a2, u6, fetchHydratedWidgetContent, u8}

    React.useEffect(
        function()
            -- Line: 73
            -- upvalues: a1 (val), a2 (val), u45 (upval), u12 (val), u16 (val), selectHydratedWidgetData (upval)
            -- upvalues: u8 (val), getCatalogContentToHydrate (upval)
            -- upvalues: FFlagAXSduiCatalogItemGridHydrateOverlappingPages (upval), u22 (val), u46 (upval)
            -- upvalues: Promise (upval), fetchHydratedWidgetContent (val), u6 (val)
            if a1 and a1 ~= "" then
                local v1
                local v2 = a2 or u45

                if u12.current == a1 and u16.current == v2 then
                    return
                end

                local v3 = selectHydratedWidgetData(u8:getState())
                local v4 = getCatalogContentToHydrate(v2, v3, nil)
                u12.current = a1
                u16.current = v2

                if not FFlagAXSduiCatalogItemGridHydrateOverlappingPages then
                    if #v4 == 0 then
                        return
                    end

                    fetchHydratedWidgetContent(u6, v4, a1)

                    return
                end

                local current = u22.current
                local v5 = {}
                local u29 = {}

                for i, j in v4 do
                    v1 = ("%*:%*"):format(j.type, j.id)

                    if not current[v1] then
                        current[v1] = true
                        table.insert(v5, j)
                        table.insert(u29, v1)
                    end
                end

                if #v5 == 0 then
                    return
                end

                local function settle() -- Line: 114; upvalues: u29 (val), current (val)
                    for i, j in u29 do
                        current[j] = nil
                    end
                end

                u46 = u46 + 1
                local v6 = u46

                Promise.resolve(fetchHydratedWidgetContent(u6, v5, (("%*:%*"):format(a1, v6)))):andThen(settle, settle)
            end
        end,
        v1
    )
end