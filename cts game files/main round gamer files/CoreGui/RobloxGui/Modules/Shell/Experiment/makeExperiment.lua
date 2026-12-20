-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.Experiment.makeExperiment
-- Decompile time: 3.29 ms

local IXPService = game:GetService("IXPService")
return function(a1, a2, a3, a4, a5)
    -- Line: 23
    -- upvalues: IXPService (val)
    -- types: a1: string, a2: string, a3: string, a4: string, a5: string
    for i, j in {a1, a2, a3, a4, a5} do
        if not IXPService[j] then
            error("makeExperiment factory expects configured members to exist on IXPService. Member " .. j .. " not found")
        end
    end

    return function(a1_2, a2_2, a3_2, a4_2)
        -- Line: 44
        -- upvalues: IXPService (upval), a3 (val), a5 (val), a4 (val), a2 (val), a1 (val)
        -- types: a1_2: userdata, a2_2: table, a3_2: function, a4_2: boolean?
        if a4_2 == nil then
            a4_2 = true
        end

        assert(type(a2_2) == "table", "makeExperiment expects layerNames to be a list of layers")
        assert(type(a3_2) == "function", "makeExperiment expects mapLayers to be a function")

        local function updateStateLayerData(a1)
            -- Line: 57
            -- upvalues: a2_2 (val), IXPService (upval), a3 (upval), a3_2 (val)
            -- types: a1: string
            local v1
            local v2 = {}

            for i, v in ipairs(a2_2) do
                v1 = IXPService[a3]
                v2[v] = (v1(IXPService, v))
            end

            a3_2({layerToVariables = v2, layerLoadingStatus = a1})
        end

        local function logAllLayersExposure()
            -- Line: 69
            -- upvalues: a2_2 (val), IXPService (upval), a5 (upval), a4 (upval)
            for i, v in ipairs(a2_2) do
                if (IXPService[a5](IXPService, v)) == Enum.IXPLoadingStatus.Initialized then
                    IXPService[a4](IXPService, v)
                end
            end
        end

        updateStateLayerData((IXPService[a2](IXPService)))

        local u48 = IXPService[a1]:Connect(function()
            -- Line: 81
            -- upvalues: IXPService (upval), a2 (upval), updateStateLayerData (val), a4_2 (ref)
            -- upvalues: logAllLayersExposure (val)
            local v1 = IXPService[a2](IXPService)
            updateStateLayerData(v1)

            if a4_2 and v1 == Enum.IXPLoadingStatus.Initialized then
                logAllLayersExposure()
            end
        end)
        a1_2.Destroying:Once(function() -- Line: 95; upvalues: u48 (val)
            u48:Disconnect()
        end)

        return u48
    end
end