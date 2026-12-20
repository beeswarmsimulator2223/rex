-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiListContentAdapter
-- Decompile time: 9.18 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent

require(Parent.AppPageShell)
require(Parent.Signals)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiVerticalFeedRules = require(SduiSharedUtilities.SduiVerticalFeedRules)

require(SduiSharedUtilities.SduiIntegrationTypes)

local getComponentConfigProp = SduiCoreSystem.getComponentConfigProp
local u22 = {}

local function isSet(a1) -- Line: 39
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1 ~= false then
            v1 = false

            if a1 ~= 0 then
                v1 = a1 ~= ""
            end
        end
    end

    return v1
end

local u24 = {"enableBackToTop", "feedTopMargin", "contentTag", "onScrollToEnd"}

local function readProp(a1, a2, a3) -- Line: 47; upvalues: getComponentConfigProp (val); types: a3: string?
    if a3 ~= nil then
        return (getComponentConfigProp(a2, a3, a1))
    end

    return nil
end

local function getEntryOrder(a1) -- Line: 108; upvalues: SduiVerticalFeedRules (val); types: a1: table
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in a1.configs do
        v1 = SduiVerticalFeedRules.getChildComponentType(j, a1.sduiContext)

        if v1 ~= nil then
            table.insert(v2, i)

            v3[i] = v1
        elseif a1.onEntryWithoutComponentType then
            a1.onEntryWithoutComponentType(i)
        end
    end

    local function layoutOrderOf(a1_2)
        -- Line: 121
        -- upvalues: SduiVerticalFeedRules (upval), a1 (val)
        -- types: a1_2: number
        return SduiVerticalFeedRules.getChildLayoutOrder(a1.configs[a1_2], a1_2)
    end

    table.sort(
        v2,
        function(a1_2, a2)
            -- Line: 124
            -- upvalues: SduiVerticalFeedRules (upval), a1 (val)
            -- types: a1_2: number, a2: number
            local v1 = SduiVerticalFeedRules.getChildLayoutOrder(a1.configs[a1_2], a1_2)
            local v2 = SduiVerticalFeedRules.getChildLayoutOrder(a1.configs[a2], a2)

            if v1 ~= v2 then
                return v1 < v2
            end

            return a1_2 < a2
        end
    )

    return v2, v3
end

return {
    buildListContent = function(a1) -- Line: 149; upvalues: getEntryOrder (val), SduiVerticalFeedRules (val); types: a1: table
        local v1
        local v2 = {}
        local getEntrySpacingAfter = a1.getEntrySpacingAfter
        local renderEntry = a1.renderEntry
        local v3 = nil
        local v4, v5 = getEntryOrder(a1)
        local v6 = nil
        local v7 = nil
        local v8 = a1

        for i, j in v4, v6, v7 do
            local u44 = v8.configs[j]
            local u46 = v5[j]
            v1 = {key = ("item%*_%*"):format(j, u46)}
            v1.spacingBefore = if not getEntrySpacingAfter then
                nil
            else
                if not v3 then nil else getEntrySpacingAfter(v3)
            v1.zIndex = SduiVerticalFeedRules.getChildZIndex(u44, j)

            function v1.render() -- Line: 162; upvalues: renderEntry (val), u44 (val), j (val), u46 (val)
                return renderEntry(u44, j, u46)
            end

            table.insert(v2, v1)

            v3 = j
        end

        local footer = v8.footer

        if footer ~= nil and v3 ~= nil then
            table.insert(
                v2,
                {
                    key = footer.key,
                    spacingBefore = if not getEntrySpacingAfter then nil else getEntrySpacingAfter(v3),
                    render = footer.render,
                }
            )
        end

        return {items = v2, itemSpacing = v8.itemSpacing}
    end,
    readRootProps = function(a1, a2, a3) -- Line: 56; upvalues: getComponentConfigProp (val), u24 (val), u22 (val)
        local v1, v2
        local v3 = false

        if a2.isComponentFilteredSignal ~= nil then
            v3 = a2.isComponentFilteredSignal(a1).data == true
        end

        local v4, v5 = getComponentConfigProp(a2, a3.itemsProp, a1)
        local v6 = nil
        local v7 = nil
        local v8 = nil
        local v9, v10, v11 = a2, a1, a3

        for i, j in u24, v7, v8 do
            v2 = if j == nil then nil else getComponentConfigProp(v9, j, v10)
            v1 = false

            if v2 ~= nil then
                v1 = false

                if v2 ~= false then
                    v1 = false

                    if v2 ~= 0 then
                        v1 = v2 ~= ""
                    end
                end
            end

            if v1 then
                v6 = j
                break
            end
        end

        local v12 = {configs = not v3 and v4 or u22, lacksItemsProp = not v3 and v5 == nil}
        local itemGapProp = v11.itemGapProp
        v12.gapBetween = if itemGapProp == nil then nil else getComponentConfigProp(v9, itemGapProp, v10)
        local gapAfterFirstItemProp = v11.gapAfterFirstItemProp
        v12.gapAfterFirst = if gapAfterFirstItemProp == nil then
            nil
        else
            getComponentConfigProp(v9, gapAfterFirstItemProp, v10)
        local samePoolItemGapProp = v11.samePoolItemGapProp
        v12.samePoolGap = if samePoolItemGapProp == nil then
            nil
        else
            getComponentConfigProp(v9, samePoolItemGapProp, v10)
        v12.pageBottomPadding = getComponentConfigProp(v9, "pageBottomPadding", v10)
        v12.impressionsTag = getComponentConfigProp(v9, "impressionsTag", v10)
        v12.selectionBehaviorLeft = getComponentConfigProp(v9, "selectionBehaviorLeft", v10)
        v12.selectionBehaviorRight = getComponentConfigProp(v9, "selectionBehaviorRight", v10)
        v12.scrollOnlyProp = v6

        return v12
    end,
}