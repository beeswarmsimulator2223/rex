-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Migration.useSduiEdpFeedItemConfigs
-- Decompile time: 12.91 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiComponent = SduiCoreSystem.SduiComponent
local SduiErrors = SduiCoreSystem.SduiErrors

require(Parent.Signals)

local SignalsReact = require(Parent.SignalsReact)
local getSduiFeedStore = require(ServerDrivenUi.DataStore.getSduiFeedStore)

require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)

local function getLayoutOrder(a1, a2, a3, a4, a5)
    -- Line: 28
    -- types: a1: number?, a2: number, a3: table, a4: string, a5: function
    if a1 and a3[a1] then
        a5({layoutOrder = a1, itemKey = a4, existingComponent = a3[a1]})
        return a2
    end

    if a1 then
        return a1
    end

    return a2
end

return function(a1)
    -- Line: 65
    -- upvalues: React (val), getSduiFeedStore (val), SignalsReact (val), SduiErrors (val), SduiComponent (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.storeKey, a1.shouldInterleaveSdui}
    local u11 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 66; upvalues: a1 (val), getSduiFeedStore (upval)
                return function(a1_2) -- Line: 67; upvalues: a1 (upval), getSduiFeedStore (upval)
                    local v1

                    if not a1.shouldInterleaveSdui then
                        return {}
                    end

                    local v2 = getSduiFeedStore(a1.storeKey)
                    local v3 = if not v2.getItemCollectionKeys then
                        {}
                    else
                        v2.getItemCollectionKeys(a1_2)
                    local v4 = {}

                    for i, j in v3 do
                        v1 = v2.getItemCollection(j)

                        if v1 then
                            v4[j] = (v1(a1_2))
                        end
                    end

                    return v4
                end
            end,
            v1
        ))
    )
    local useMemo_2 = React.useMemo
    local v2 = {a1.portraitLayoutConfig, a1.shouldInterleaveSdui}
    local u18 = useMemo_2(
        function() -- Line: 89; upvalues: a1 (val)
            local v1 = {}

            if not a1.shouldInterleaveSdui then
                return v1
            end

            for i, j in a1.portraitLayoutConfig do
                v1[j] = i
            end

            return v1
        end,
        v2
    )
    local useMemo_3 = React.useMemo
    local v3 = {a1.landscapeLayoutConfig, a1.shouldInterleaveSdui}
    local u25 = useMemo_3(
        function() -- Line: 100; upvalues: a1 (val)
            local v1 = {}

            if not a1.shouldInterleaveSdui then
                return v1
            end

            for i, j in a1.landscapeLayoutConfig do
                v1[j] = i
            end

            return v1
        end,
        v3
    )
    local useCallback = React.useCallback
    local v4 = {
        u25,
        u18,
        a1.defaultLayoutOrder,
        a1.logLayoutConflictFn,
        a1.shouldInterleaveSdui,
    }
    local u35 = useCallback(
        function(a1_2, a2, a3) -- Line: 112; upvalues: a1 (val), u18 (val), u25 (val); types: a2: string, a3: number
            local v1, v2

            if not a1.shouldInterleaveSdui then
                return {}
            end

            local sduiConfig = a1_2.sduiConfig
                and a1_2.sduiConfig.props and a1_2.sduiConfig.props.LayoutOrder
            local v3 = a1.defaultLayoutOrder + a3
            local logLayoutConflictFn = a1.logLayoutConflictFn

            if not sduiConfig or not u18[sduiConfig] then
                v1 = if not sduiConfig then v3 else sduiConfig
            else
                logLayoutConflictFn({layoutOrder = sduiConfig, itemKey = a2, existingComponent = u18[sduiConfig]})

                v1 = v3
            end

            local logLayoutConflictFn_2 = a1.logLayoutConflictFn

            if not sduiConfig or not u25[sduiConfig] then
                v2 = if not sduiConfig then v3 else sduiConfig
            else
                logLayoutConflictFn_2({layoutOrder = sduiConfig, itemKey = a2, existingComponent = u25[sduiConfig]})

                v2 = v3
            end

            return {portrait = v1, landscape = v2}
        end,
        v4
    )

    return React.useMemo(
        function()
            -- Line: 153
            -- upvalues: a1 (val), u11 (val), u35 (val), SduiErrors (upval), React (upval), SduiComponent (upval)
            local v1, v2

            if not a1.shouldInterleaveSdui then
                return {}
            end

            local v3 = {}
            local v4 = 0
            local v5 = nil
            local v6 = nil

            for i, j in u11, v5, v6 do
                v2 = u35(j, i, v4)
                v4 = v4 + 1

                if not j then
                    sduiConfig = nil
                else
                    local sduiConfig = j.sduiConfig

                    if not sduiConfig then
                        sduiConfig = nil
                    end
                end

                local u33 = ("SduiEdpFeedItem-%*-%*"):format(a1.storeKey, i)

                if sduiConfig ~= nil then
                    v1 = {
                        portraitLayoutOrder = v2.portrait,
                        landscapeLayoutOrder = v2.landscape,
                        renderComponent = function()
                            -- Line: 176
                            -- upvalues: React (upval), SduiComponent (upval), u33 (val), sduiConfig (val), a1 (upval)
                            return React.createElement(
                                SduiComponent,
                                {
                                    debugName = u33,
                                    componentConfig = sduiConfig,
                                    sduiContext = a1.sduiContext,
                                }
                            )
                        end,
                    }
                    v3[i] = v1
                else
                    a1.sduiContext.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.NilComponentConfig,
                        {
                            name = u33,
                            message = ("Unable to render edp feed item for sdui. Feed store key: %*, Collection key: %*"):format(a1.storeKey, i),
                        },
                        a1.sduiContext.appPage
                    )
                end
            end

            return v3
        end,
        {u11, a1.storeKey, a1.sduiContext, u35, a1.shouldInterleaveSdui}
    )
end