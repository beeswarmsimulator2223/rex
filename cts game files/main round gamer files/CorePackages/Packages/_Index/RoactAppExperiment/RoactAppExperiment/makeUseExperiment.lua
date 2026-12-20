-- Script path: game:GetService("CorePackages").Packages._Index.RoactAppExperiment.RoactAppExperiment.makeUseExperiment
-- Decompile time: 6.17 ms

local v1
local RoactAppExperiment = script:FindFirstAncestor("RoactAppExperiment")
local React = require(RoactAppExperiment.Parent.React)
local usePrevious = require(script.Parent.usePrevious)
local useIXPService = require(RoactAppExperiment.useIXPService)

local function getLayerNamesKey(a1) -- Line: 21
    local v1 = ""

    for i, v in ipairs(a1) do
        if i > 1 then
            v1 = v1 .. ","
        end

        v1 = v1 .. v
    end

    return v1
end

return function(a1, a2, a3, a4, a5) -- Line: 35; upvalues: useIXPService (val), React (val), usePrevious (val)
    return function(a1_2, a2_2, a3_2)
        -- Line: 45
        -- upvalues: useIXPService (upval), a3 (val), a2 (val), React (upval), a1 (val), usePrevious (upval), a5 (val)
        -- upvalues: a4 (val)
        -- types: a1_2: table, a2_2: function, a3_2: boolean?
        if a3_2 == nil then
            a3_2 = true
        end

        local u114 = useIXPService()
        assert(type(a1_2) == "table", "useExperiment expects layerNames to be a list of layers")
        assert(type(a2_2) == "function", "useExperiment expects mapLayers to be a function")

        local function getNewLayerToVariables() -- Line: 59; upvalues: a1_2 (val), u114 (val), a3 (upval)
            local v1
            local v2 = {}

            for i, v in ipairs(a1_2) do
                v1 = u114[a3]
                v2[v] = (v1(u114, v))

                if v2[v] and not next(v2[v]) then
                    v2[v] = nil
                end
            end

            return v2
        end

        local v1, u117 = React.useState(getNewLayerToVariables)
        local u118, u119 = React.useState(function() -- Line: 75; upvalues: u114 (val), a2 (upval)
            return u114[a2](u114)
        end)
        local v2 = ""

        for i, v in ipairs(a1_2) do
            if i > 1 then
                v2 = v2 .. ","
            end

            v2 = v2 .. v
        end

        local v3 = {u114, v2}
        React.useEffect(
            function()
                -- Line: 86
                -- upvalues: u114 (val), a2 (upval), getNewLayerToVariables (val), u117 (val), u119 (val), a1 (upval)
                if u114 == nil then
                    return function() -- Line: 88
                    end
                end

                local function updateStateLayerData()
                    -- Line: 91
                    -- upvalues: u114 (upval), a2 (upval), getNewLayerToVariables (upval), u117 (upval), u119 (upval)
                    local v1 = u114[a2](u114)
                    local u6 = getNewLayerToVariables()

                    u117(function(a1) -- Line: 95; upvalues: u6 (val)
                        local v1 = not next(a1)

                        if not next(u6) ~= v1 then
                            return u6
                        end

                        return a1
                    end)

                    u119(v1)
                end

                local u9 = u114[a1]:Connect(function(a1)
                    -- Line: 106
                    -- upvalues: u114 (upval), a2 (upval), getNewLayerToVariables (upval), u117 (upval), u119 (upval)
                    local v1 = u114[a2](u114)
                    local u7 = getNewLayerToVariables()

                    u117(function(a1) -- Line: 95; upvalues: u7 (val)
                        local v1 = not next(a1)

                        if not next(u7) ~= v1 then
                            return u7
                        end

                        return a1
                    end)

                    u119(v1)
                end)
                local v1 = u114[a2](u114)
                local u16 = getNewLayerToVariables()

                u117(function(a1) -- Line: 95; upvalues: u16 (val)
                    local v1 = not next(a1)

                    if not next(u16) ~= v1 then
                        return u16
                    end

                    return a1
                end)

                u119(v1)

                return function() -- Line: 117; upvalues: u9 (val)
                    if u9 ~= nil then
                        u9:Disconnect()
                    end
                end
            end,
            v3
        )

        local None = usePrevious(u118)

        if not None then
            None = Enum.IXPLoadingStatus.None
        end

        local v4 = {u114, v2, a3_2, u118, None}
        React.useEffect(
            function()
                -- Line: 127
                -- upvalues: a3_2 (ref), u114 (val), u118 (val), None (val), a1_2 (val), a5 (upval), a4 (upval)
                if a3_2
                    and u114 ~= nil
                    and u118 == Enum.IXPLoadingStatus.Initialized
                    and None ~= Enum.IXPLoadingStatus.Initialized then
                    for i, v in ipairs(a1_2) do
                        if (u114[a5](u114, v)) == Enum.IXPLoadingStatus.Initialized then
                            u114[a4](u114, v)
                        end
                    end
                end
            end,
            v4
        )

        return (v5(v1))
    end
end