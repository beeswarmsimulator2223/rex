-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.useApplySduiFocusedSort
-- Decompile time: 4.75 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)

require(Parent.AvatarExperienceRodux)

local Logging = require(Parent.AppCommonLib).Logging
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local FFlagAXSduiSeeAllPageRequestId = (require(Parent.AvatarExperienceFlags)).FFlagAXSduiSeeAllPageRequestId
local buildFocusedSortWidgetInfo = require(script.Parent.buildFocusedSortWidgetInfo)
local hydrateCatalogSortById = require(script.Parent.hydrateCatalogSortById)

local function buildAlreadyHydratedSet(a1) -- Line: 63
    local v1

    if not a1 then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if typeof(j) == "table" then
            v1 = {}

            for k, n in j do
                if typeof(n) == "table" and n.failedToHydrate ~= true then
                    v1[(tostring(k))] = true
                end
            end

            if next(v1) ~= nil then
                v2[tostring(i)] = v1
            end
        end
    end

    if next(v2) == nil then
        return nil
    end

    return v2
end

return function(a1)
    -- Line: 92
    -- upvalues: useDispatch (val), React (val), Logging (val), FFlagAXSduiSeeAllPageRequestId (val)
    -- upvalues: buildFocusedSortWidgetInfo (val), buildAlreadyHydratedSet (val), hydrateCatalogSortById (val)
    -- types: a1: table
    local u2 = useDispatch()
    local useCallback = React.useCallback
    local v1 = {}
    local SetWidgetInfo = a1.SetWidgetInfo
    local SetHydratedWidgetData = a1.SetHydratedWidgetData
    local CatalogWebApi = a1.CatalogWebApi
    local getHydratedWidgetData = a1.getHydratedWidgetData
    local getPageRequestId = if not FFlagAXSduiSeeAllPageRequestId then nil else a1.getPageRequestId
    v1[1] = u2
    v1[2] = SetWidgetInfo
    v1[3] = SetHydratedWidgetData
    v1[4] = CatalogWebApi
    v1[5] = getHydratedWidgetData
    v1[6] = getPageRequestId

    return useCallback(
        function(a1_2, a2, a3)
            -- Line: 95
            -- upvalues: Logging (upval), FFlagAXSduiSeeAllPageRequestId (upval), a1 (val)
            -- upvalues: buildFocusedSortWidgetInfo (upval), u2 (val), buildAlreadyHydratedSet (upval)
            -- upvalues: hydrateCatalogSortById (upval)
            -- types: a1_2: table, a2: string?
            if a2 and a2 ~= "" then
                local v1, v2
                local v3 = {
                    title = a1_2.title,
                    description = a1_2.description,
                    tooltipText = a1_2.tooltipText,
                }

                if not FFlagAXSduiSeeAllPageRequestId then
                    v1 = buildFocusedSortWidgetInfo(a1_2.sortId, a2, v3)
                else
                    v2 = if not a1.getPageRequestId then nil else a1.getPageRequestId()
                    v1 = buildFocusedSortWidgetInfo(a1_2.sortId, a2, v3, v2)
                end

                if not v1 then
                    Logging.warn("useApplySduiFocusedSort: synthesizer returned nil for sortId=" .. (tostring(a1_2.sortId)) .. " context=" .. tostring(a2))
                    return false
                end

                u2(a1.SetWidgetInfo(v1.widgetInfo, v1.requestId, nil, a2))

                v2 = nil

                if a1.getHydratedWidgetData then
                    v2 = buildAlreadyHydratedSet(a1.getHydratedWidgetData())
                end

                hydrateCatalogSortById(u2, a3, a1.SetHydratedWidgetData, a1.CatalogWebApi, a1_2.sortId, v2)

                return true
            end

            Logging.warn("useApplySduiFocusedSort: missing context for sortId=" .. (tostring(a1_2 and a1_2.sortId)) .. "; SDUI catalog isn't propagating context to ResultsList. Verify FFlagAXMigrateAllTabToSduiDev is on.")

            return false
        end,
        v1
    )
end