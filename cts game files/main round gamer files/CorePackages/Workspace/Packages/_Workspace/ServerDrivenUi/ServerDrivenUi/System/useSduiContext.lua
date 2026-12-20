-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.useSduiContext
-- Decompile time: 8.98 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local CollectionItemSize = (require(Parent.CollectionViews)).CollectionViewTypes.CollectionItemSize
local Signals = require(Parent.Signals)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponentDefinitions = require(ServerDrivenUi.System.SduiComponentDefinitions)
local SduiInstrumentation = SduiCoreSystem.SduiInstrumentation
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiTemplateRegistry = SduiCoreSystem.SduiTemplateRegistry
local SduiUsageRecorder = SduiCoreSystem.SduiUsageRecorder
local recordV1RegisteredTemplates = SduiCoreSystem.recordV1RegisteredTemplates
local useSduiDataStore = require(ServerDrivenUi.DataStore.useSduiDataStore)
local SduiErrors = SduiCoreSystem.SduiErrors
local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext
local u38 = {
    numColumns = 3,
    fractionalItemAmount = 0,
    columnGap = 24,
    sideMargin = 24,
    verticalPadding = 16,
}
local useSduiDependencies = require(ServerDrivenUi.System.useSduiDependencies)

return function(a1)
    -- Line: 58
    -- upvalues: React (val), SduiInstrumentation (val), useSduiDependencies (val), SduiComponentDefinitions (val)
    -- upvalues: SduiTemplateRegistry (val), recordV1RegisteredTemplates (val), SduiUsageRecorder (val)
    -- upvalues: useSduiDataStore (val), FFlagLuaAppLayoutParamsInContext (val), Signals (val), u38 (val)
    -- upvalues: CollectionItemSize (val), SduiLogger (val), SduiErrors (val)
    -- types: a1: table
    local v1 = React.useMemo(
        function() -- Line: 59; upvalues: SduiInstrumentation (upval)
            return SduiInstrumentation.new()
        end,
        {}
    )
    v1:startTimerFlow("useSduiContext")

    local u12 = useSduiDependencies(v1)
    local useMemo_2 = React.useMemo
    local v2 = {a1.componentDefinitions}
    local u18 = useMemo_2(
        function() -- Line: 68; upvalues: a1 (val), SduiComponentDefinitions (upval)
            return a1.componentDefinitions or SduiComponentDefinitions.new()
        end,
        v2
    )
    local useMemo_3 = React.useMemo
    local v3 = {a1.templates}
    local u24 = useMemo_3(
        function() -- Line: 72; upvalues: SduiTemplateRegistry (upval), a1 (val)
            return SduiTemplateRegistry.new(a1.templates)
        end,
        v3
    )
    local useEffect = React.useEffect
    local v4 = {a1.appPage, a1.templates}

    useEffect(
        function() -- Line: 75; upvalues: recordV1RegisteredTemplates (upval), a1 (val), SduiUsageRecorder (upval)
            recordV1RegisteredTemplates(a1.appPage, a1.templates)
            SduiUsageRecorder.scheduleFlush()
        end,
        v4
    )

    local u33 = useSduiDataStore()
    local u47 = nil

    if FFlagLuaAppLayoutParamsInContext then
        local u40 = React.useMemo(
            function() -- Line: 84; upvalues: Signals (upval), u38 (upval)
                return Signals.createSignal(u38)
            end,
            {}
        )
        local useCallback = React.useCallback
        local v5 = {a1.pageLayoutConfig}
        u47 = useCallback(
            function(a1_2)
                -- Line: 88
                -- upvalues: Signals (upval), a1 (val), CollectionItemSize (upval), SduiLogger (upval)
                -- upvalues: SduiErrors (upval), u40 (val)
                return Signals.createComputed(function(a1_3)
                    -- Line: 89
                    -- upvalues: a1 (upval), a1_2 (val), CollectionItemSize (upval), SduiLogger (upval)
                    -- upvalues: SduiErrors (upval), u40 (upval)
                    if a1.pageLayoutConfig then
                        return (a1.pageLayoutConfig[a1_2] or a1.pageLayoutConfig[CollectionItemSize.Small])(a1_3)
                    end

                    SduiLogger.reportError(
                        SduiErrors.SduiErrorType.NoPageLayoutConfig,
                        {
                            message = ("No page layout config available for %*, returning default config"):format(a1.appPage),
                        },
                        a1.appPage
                    )

                    return (u40(a1_3))
                end)
            end,
            v5
        )
    end

    local useMemo_5 = React.useMemo
    local v6 = {}
    local appPage = a1.appPage
    local dataUpdatedTimestamp = a1.dataUpdatedTimestamp
    v6[1] = u12
    v6[2] = appPage
    v6[3] = dataUpdatedTimestamp
    v6[4] = u18
    v6[5] = u24
    v6[6] = u33
    v6[7] = if not FFlagLuaAppLayoutParamsInContext then nil else u47
    v4 = useMemo_5(
        function()
            -- Line: 106
            -- upvalues: u12 (val), a1 (val), u18 (val), u24 (val), u33 (val), FFlagLuaAppLayoutParamsInContext (upval)
            -- upvalues: u47 (ref)
            local v1 = {
                dependencies = u12,
                appPage = a1.appPage,
                dataUpdatedTimestamp = a1.dataUpdatedTimestamp,
                componentDefinitions = u18,
                templateRegistry = u24,
                dataStore = u33,
                getPageLayoutConfig = if not FFlagLuaAppLayoutParamsInContext then nil else u47,
            }
            local v2 = {
                __tostring = function() -- Line: 118
                    return "SduiContext"
                end,
            }

            setmetatable(v1, v2)

            return v1
        end,
        v6
    )

    v1:stopTimerFlow("useSduiContext", v4)

    return v4
end