-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.logWidgetLoaded
-- Decompile time: 5.54 ms

local logWidgetLoaded
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent

require(Parent.AvatarExperienceModel)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
require(Parent.UnifiedEventEnums)

local FFlagAXDeferWidgetLoadedUntilMarketplaceEntered = AvatarExperienceFlags.FFlagAXDeferWidgetLoadedUntilMarketplaceEntered
local FFlagAXLimitWidgetLoadedItemCount = AvatarExperienceFlags.FFlagAXLimitWidgetLoadedItemCount
local FIntAXWidgetLoadedItemCountLimit = AvatarExperienceFlags.FIntAXWidgetLoadedItemCountLimit
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local sendUnifiedEventLog = require(script.Parent.sendUnifiedEventLog)
local getUnifiedDeferredEventStore = require(script.Parent.Store.getUnifiedDeferredEventStore)
local WIDGET_LOADED = UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_LOADED

function logWidgetLoaded(a1, a2, a3)
    -- Line: 28
    -- upvalues: FFlagAXDeferWidgetLoadedUntilMarketplaceEntered (val), getUnifiedDeferredEventStore (val)
    -- upvalues: WIDGET_LOADED (val), logWidgetLoaded (val), FFlagAXUnifiedEventCounters (val)
    -- upvalues: FFlagAXLimitWidgetLoadedItemCount (val), FIntAXWidgetLoadedItemCountLimit (val)
    -- upvalues: sendUnifiedEventLog (val), UnifiedEventLogEnums (val)
    -- types: a1: table, a2: string, a3: function?
    local v1, v2, v3, v4, v5, v6

    if FFlagAXDeferWidgetLoadedUntilMarketplaceEntered then
        v5 = getUnifiedDeferredEventStore(false)

        if not v5.isEntered(false) then
            v5.enqueue(
                WIDGET_LOADED,
                function()
                    -- Line: 36
                    -- upvalues: logWidgetLoaded (upval), a1 (val), a2 (val), FFlagAXUnifiedEventCounters (upval)
                    -- upvalues: a3 (val)
                    logWidgetLoaded(a1, a2, if not FFlagAXUnifiedEventCounters then nil else a3)
                end
            )
            return
        end
    end

    v5 = if not FFlagAXUnifiedEventCounters then nil else if a3 == nil then nil else a3()
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        v6 = {}
        v1 = {}
        v2 = {}

        if j.content then
            v3 = nil
            v4 = nil

            for k, n in j.content, v3, v4 do
                if FFlagAXLimitWidgetLoadedItemCount and FIntAXWidgetLoadedItemCountLimit <= #v2 then
                    break
                end

                if n.type == "Asset" then
                    table.insert(v6, n.id)
                elseif n.type == "Bundle" then
                    table.insert(v1, n.id)
                end

                table.insert(v2, n.id)
            end
        end

        sendUnifiedEventLog({
            gridPositionColumn = 1,
            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.WIDGET_LOADED,
            surface = if not FFlagAXUnifiedEventCounters then nil else v5,
            requestId = a2,
            widgetId = j.id,
            widgetType = j.type,
            themeId = j.tagId,
            gridPositionRow = i,
            assetIds = table.concat(v6, ","),
            bundleIds = table.concat(v1, ","),
            widgetItemIds = table.concat(v2, ","),
        })
    end
end

return logWidgetLoaded