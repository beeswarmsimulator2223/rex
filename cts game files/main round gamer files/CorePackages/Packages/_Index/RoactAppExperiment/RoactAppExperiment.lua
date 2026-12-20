-- Script path: game:GetService("CorePackages").Packages._Index.RoactAppExperiment.RoactAppExperiment
-- Decompile time: 8.57 ms

local RunService = game:GetService("RunService")
local IXPService = game:GetService("IXPService")
local Roact = require(script.Parent.Roact)
local t = require(script.Parent.t)
local Cryo = require(script.Parent.Cryo)
local Symbol = require(script.Symbol)
local ExperimentContext = require(script.ExperimentContext)
local IxpServiceProp = Symbol.named("IxpServiceProp")

local function connect(a1, a2, a3, a4, a5)
    -- Line: 79
    -- upvalues: t (val), Roact (val), IxpServiceProp (val), Cryo (val), ExperimentContext (val)
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string
    assert((t.string(a1)))
    assert((t.string(a2)))
    assert((t.string(a3)))
    assert((t.string(a4)))
    assert((t.string(a5)))

    return function(a1_2, a2_2, a3_2)
        -- Line: 95
        -- upvalues: Roact (upval), IxpServiceProp (upval), a3 (val), a5 (val), a4 (val), a2 (val), Cryo (upval)
        -- upvalues: a1 (val), ExperimentContext (upval)
        -- types: a3_2: boolean?
        if a3_2 == nil then
            a3_2 = true
        end

        local u5 = debug.traceback()
        assert(type(a1_2) == "table", "connect expects layerNames to be a list of layers")
        assert(type(a2_2) == "function", "connect expects mapLayersToProps to be a function")

        return function(a1_3)
            -- Line: 104
            -- upvalues: u5 (val), Roact (upval), IxpServiceProp (upval), a1_2 (val), a3 (upval), a3_2 (ref), a5 (upval)
            -- upvalues: a4 (upval), a2 (upval), Cryo (upval), a2_2 (val), a1 (upval), ExperimentContext (upval)
            if a1_3 == nil then
                error(string.format("connect returns a function that must be passed a component.\n Check the connection at:\n %s", u5), 2)
            end

            local v1 = ("AppExperiment(%s)"):format((tostring(a1_3)))
            local u22 = Roact.PureComponent:extend(v1)

            function u22.init(a1)
                -- Line: 117
                -- upvalues: IxpServiceProp (upval), a1_2 (upval), a3 (upval), a3_2 (upval), a5 (upval), a4 (upval)
                -- upvalues: a2 (upval)
                a1.onLoadingStatusChangeConnection = nil
                a1.state = {layerToVariables = {}, layerLoadingStatus = Enum.IXPLoadingStatus.None}

                function a1.updateStateLayerData(a1_3)
                    -- Line: 124
                    -- upvalues: a1 (val), IxpServiceProp (upval), a1_2 (upval), a3 (upval)
                    local v1 = a1.props[IxpServiceProp]

                    if v1 ~= nil then
                        local v2
                        local v3 = {}

                        for i, v in ipairs(a1_2) do
                            v2 = v1[a3]
                            v3[v] = (v2(v1, v))
                        end

                        a1:setState({layerToVariables = v3, layerLoadingStatus = a1_3})
                    end
                end

                function a1.logAllLayersExposure(a1_3)
                    -- Line: 140
                    -- upvalues: a1 (val), IxpServiceProp (upval), a3_2 (upval), a1_2 (upval), a5 (upval), a4 (upval)
                    local v1 = a1.props[IxpServiceProp]

                    if v1 ~= nil and a1_3 == Enum.IXPLoadingStatus.Initialized and a3_2 then
                        for i, v in ipairs(a1_2) do
                            if (v1[a5](v1, v)) == Enum.IXPLoadingStatus.Initialized then
                                v1[a4](v1, v)
                            end
                        end
                    end
                end

                local v1 = a1.props[IxpServiceProp]

                if v1 ~= nil then
                    a1.updateStateLayerData((v1[a2](v1)))
                end
            end

            function u22.render(a1)
                -- Line: 163
                -- upvalues: Cryo (upval), IxpServiceProp (upval), a2_2 (upval), Roact (upval), a1_3 (val)
                local join = Cryo.Dictionary.join
                local props = a1.props
                local v1 = {}
                v1[IxpServiceProp] = Cryo.None
                local v2 = join(props, v1)

                return Roact.createElement(a1_3, (Cryo.Dictionary.join(v2, (a2_2(a1.state.layerToVariables, v2)))))
            end

            function u22.didMount(a1_2)
                -- Line: 172
                -- upvalues: IxpServiceProp (upval), a1 (upval), a2 (upval), a3 (upval)
                local u3 = a1_2.props[IxpServiceProp]

                if u3 ~= nil then
                    a1_2.onLoadingStatusChangeConnection = u3[a1]:Connect(function(a1)
                        -- Line: 177
                        -- upvalues: u3 (val), a2 (upval), a1_2 (val), a3 (upval)
                        local v1 = u3[a2](u3)

                        if a1_2.state.layerLoadingStatus ~= v1 then
                            a1_2.updateStateLayerData(v1, a3)
                            a1_2.logAllLayersExposure(v1)
                        end
                    end)
                    local v1 = u3[a2](u3)

                    if a1_2.state.layerLoadingStatus ~= v1 then
                        a1_2.updateStateLayerData(v1, a3)
                    end

                    a1_2.logAllLayersExposure(v1)
                end
            end

            function u22.willUnmount(a1) -- Line: 200
                if a1.onLoadingStatusChangeConnection ~= nil then
                    a1.onLoadingStatusChangeConnection:Disconnect()
                end
            end

            return function(a1)
                -- Line: 206
                -- upvalues: Roact (upval), ExperimentContext (upval), IxpServiceProp (upval), Cryo (upval), u22 (val)
                return Roact.createElement(
                    ExperimentContext.Consumer,
                    {
                        render = function(a1_2)
                            -- Line: 208
                            -- upvalues: a1 (val), IxpServiceProp (upval), Cryo (upval), Roact (upval), u22 (upval)
                            assert(a1[IxpServiceProp] == nil, "Symbol 'IxpServiceProp' should never exist in the incoming props.")
                            return Roact.createElement(
                                u22,
                                (Cryo.Dictionary.join(
                                    a1,
                                    {[IxpServiceProp] = a1_2}
                                ))
                            )
                        end,
                    }
                )
            end
        end
    end
end

local v1 = connect("OnBrowserTrackerLayerLoadingStatusChanged", "GetBrowserTrackerLayerLoadingStatus", "GetBrowserTrackerLayerVariables", "LogBrowserTrackerLayerExposure", "GetBrowserTrackerStatusForLayer")
local v2 = connect("OnUserLayerLoadingStatusChanged", "GetUserLayerLoadingStatus", "GetUserLayerVariables", "LogUserLayerExposure", "GetUserStatusForLayer")

return {
    Provider = ExperimentContext.Provider,
    Consumer = ExperimentContext.Consumer,
    Context = ExperimentContext,
    registerUserLayers = function(a1) -- Line: 31; upvalues: t (val), IXPService (val), RunService (val); types: a1: table
        assert((t.table(a1)))

        if IXPService ~= nil then
            if RunService:IsStudio() then
                IXPService:ClearUserLayers()
            end

            local v1 = {}

            for k, v in pairs(a1) do
                table.insert(v1, v)
            end

            IXPService:RegisterUserLayers(v1)
        end
    end,
    initializeUserLayers = function(a1) -- Line: 54; upvalues: IXPService (val); types: a1: number
        if IXPService ~= nil then
            IXPService:InitializeUserLayers(a1)
        end
    end,
    clearUserLayers = function() -- Line: 66; upvalues: IXPService (val)
        if IXPService ~= nil then
            IXPService:ClearUserLayers()
        end
    end,
    useBrowserTrackerExperiment = require(script.useBrowserTrackerExperiment),
    useUserExperiment = require(script.useUserExperiment),
    useIXPService = require(script.useIXPService),
    connectBrowserTrackerLayer = v1,
    connectUserLayer = v2,
    MockIXPService = require(script.MockIXPService),
}