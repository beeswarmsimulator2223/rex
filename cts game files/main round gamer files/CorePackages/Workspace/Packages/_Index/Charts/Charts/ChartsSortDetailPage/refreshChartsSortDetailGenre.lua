-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Charts.Charts.ChartsSortDetailPage.refreshChartsSortDetailGenre
-- Decompile time: 3.62 ms

local Charts = script:FindFirstAncestor("Charts")
local Parent = Charts.Parent
local Promise = require(Parent.Promise)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSduiClientPageScope = SduiSharedUtilities.getSduiClientPageScope
local ChartsSortDetailScopeFields = require(Charts.ChartsSortDetailPage.ChartsSortDetailScopeFields)

local function canStartGenreRefresh(a1) -- Line: 25; upvalues: getSduiApiStore (val); types: a1: string
    return not getSduiApiStore().isInFlight(a1)
end

local function finishRefresh(a1, a2)
    -- Line: 29
    -- upvalues: getSduiClientPageScope (val), ChartsSortDetailScopeFields (val)
    -- types: a1: string, a2: boolean
    local v1 = getSduiClientPageScope(a1)

    if a2 then
        v1.set(ChartsSortDetailScopeFields.SafeGenre, (v1.get(ChartsSortDetailScopeFields.DesiredGenre)))
        return
    end

    v1.set(ChartsSortDetailScopeFields.DesiredGenre, (v1.get(ChartsSortDetailScopeFields.SafeGenre)))
end

local function settleGenreRefresh(a1, a2)
    -- Line: 40
    -- upvalues: Promise (val), getSduiClientPageScope (val), ChartsSortDetailScopeFields (val)
    -- types: a1: string
    if not (typeof(a2) == "table") then
        return Promise.reject("ChartsSortDetail genre refresh non-table result")
    end

    local v1 = getSduiClientPageScope(a1)
    v1.set(ChartsSortDetailScopeFields.SafeGenre, (v1.get(ChartsSortDetailScopeFields.DesiredGenre)))

    return Promise.resolve(a2)
end

return function(a1)
    -- Line: 54
    -- upvalues: getSduiApiStore (val), getSduiClientPageScope (val), ChartsSortDetailScopeFields (val)
    -- upvalues: settleGenreRefresh (val), Promise (val)
    -- types: a1: table
    local configKey = a1.configKey
    local selectedGenre = a1.selectedGenre

    if typeof(configKey) == "string" and configKey ~= "" then
        if typeof(selectedGenre) == "string" and selectedGenre ~= "" then
            if getSduiApiStore().isInFlight(configKey) then
                return nil
            end

            getSduiClientPageScope(configKey).set(ChartsSortDetailScopeFields.DesiredGenre, selectedGenre)

            return (((getSduiApiStore()).refreshFromApi({configKey = configKey, loadTimer = a1.loadTimer})):andThen(function(a1)
                -- Line: 76
                -- upvalues: settleGenreRefresh (upval), configKey (val)
                return settleGenreRefresh(configKey, a1)
            end)):catch(function(a1)
                -- Line: 79
                -- upvalues: configKey (val), getSduiClientPageScope (upval), ChartsSortDetailScopeFields (upval)
                -- upvalues: Promise (upval)
                local v1 = getSduiClientPageScope(configKey)
                local v2 = v1.get(ChartsSortDetailScopeFields.SafeGenre)

                v1.set(ChartsSortDetailScopeFields.DesiredGenre, v2)

                return Promise.reject(a1)
            end)
        end

        return nil
    end

    return nil
end