-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.IxpUtils.IxpUtils.IXPUtils
-- Decompile time: 18.21 ms

local IXPService = game:GetService("IXPService")
local Parent = script.Parent.Parent
local ArgCheck = require(Parent.ArgCheck)
local Symbol = (require(Parent.AppCommonLib)).Symbol
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local RoactAppExperiment = require(Parent.RoactAppExperiment)
local useUserExperiment = RoactAppExperiment.useUserExperiment
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagAXLegacyIXPExposureLogging = require(Parent.SharedFlags).FFlagAXLegacyIXPExposureLogging
local u39 = require(Parent.AppDebug).LogTree.logger("ax.ixp")
local NO_VALUE = Symbol.named("NO_VALUE")
local u43 = IXPService
local connectUserLayer = RoactAppExperiment.connectUserLayer
local default = ExperimentCacheManager.default
local u46 = {}

function u46.defineIXPTest(a1)
    -- Line: 210
    -- upvalues: FFlagAXLegacyIXPExposureLogging (val), u39 (val), NO_VALUE (val)
    -- types: a1: table
    local v1 = {
        name = a1.name,
        layer = a1.layer,
        recordExposure = if not a1.recordExposure then false else a1.recordExposure,
        logExposureEnabled = if not FFlagAXLegacyIXPExposureLogging then nil else a1.logExposureEnabled,
        getIsUserInExperiment = a1.getIsUserInExperiment,
        isEnabled = function() -- Line: 222; upvalues: a1 (val)
            return a1.getDependentFlagsEnabled()
                and (a1.getEnabledFlag() or a1.getEnabledForAllFlag())
        end,
        isEnabledForAll = function() -- Line: 227; upvalues: a1 (val)
            return a1.getDependentFlagsEnabled() and a1.getEnabledForAllFlag()
        end,
    }
    u39:info("[Define IXP Test] {}, layer: {}, isEnabled: {}, isEnabledForAll: {}", v1.name, v1.layer, v1.isEnabled(), (v1.isEnabledForAll()))

    for i, j in a1.variables do
        v1[i] = {name = i, ixpTest = v1, mapLayerToValue = j, lastValue = NO_VALUE}
    end

    return v1
end

local function readLayerVariablesForTest(a1) -- Line: 254; upvalues: u43 (ref), default (ref)
    local usedExperimentCacheManager = a1.usedExperimentCacheManager
        or (u43:GetUserStatusForLayer(a1.layer)) ~= Enum.IXPLoadingStatus.Initialized
    a1.usedExperimentCacheManager = usedExperimentCacheManager
    local UserLayerVariables = if not a1.usedExperimentCacheManager then
        u43:GetUserLayerVariables(a1.layer)
    else
        default:getLayerVariables(a1.layer)

    return UserLayerVariables or {}
end

local function mapTestVariable(a1, a2)
    -- Line: 265
    -- upvalues: readLayerVariablesForTest (val), u39 (val)
    -- types: a1: table
    local ixpTest = a1.ixpTest

    if not a2 then
        a2 = readLayerVariablesForTest(ixpTest)
    end

    local v1 = a1.mapLayerToValue(a2, ixpTest.isEnabledForAll())

    if v1 ~= a1.lastValue then
        u39:info("[Read IXP Variable] {} {} = {}", ixpTest.name, a1.name, v1)

        a1.lastValue = v1
    end

    return v1
end

local function accessLayer(a1, a2) -- Line: 278
    if a1.usedExperimentCacheManager then
        return nil
    end

    return a2[a1.layer]
end

local function doConnectTestVariables(a1, a2, a3)
    -- Line: 286
    -- upvalues: connectUserLayer (ref), mapTestVariable (val)
    -- types: a1: table, a2: table, a3: boolean
    return connectUserLayer(
        a2,
        function(a1_2) -- Line: 291; upvalues: a1 (val), mapTestVariable (upval)
            local ixpTest, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                ixpTest = j.ixpTest

                if ixpTest.isEnabled() then
                    v1 = if not ixpTest.usedExperimentCacheManager then
                        a1_2[ixpTest.layer]
                    else
                        nil
                    v2[i] = (mapTestVariable(j, v1))
                end
            end

            return v2
        end,
        a3
    )
end

function u46.connectTestVariables(a1)
    -- Line: 318
    -- upvalues: Dash (val), doConnectTestVariables (val)
    -- types: a1: table
    local ixpTest
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = {}

    for i, j in a1 do
        ixpTest = j.ixpTest

        if not ixpTest.recordExposure then
            v1[ixpTest.layer] = true
            v3[i] = j
        else
            v2[ixpTest.layer] = true
            v4[i] = j
        end
    end

    local v5 = {}
    local v6 = Dash.keys(v1)

    if #v6 > 0 then
        table.sort(v6)
        table.insert(v5, (doConnectTestVariables(v3, v6, false)))
    end

    local v7 = Dash.keys(v2)

    if #v7 > 0 then
        table.sort(v7)
        table.insert(v5, (doConnectTestVariables(v4, v7, true)))
    end

    return Dash.pipe(table.unpack(v5))
end

function u46.useTestVariables(...)
    -- Line: 360
    -- upvalues: ArgCheck (val), useUserExperiment (val), mapTestVariable (val)
    local u31 = {}
    u31[1] = ...
    local ixpTest = nil
    local v1 = nil
    local v2 = nil

    for i, j in u31, v1, v2 do
        if not ixpTest then
            ixpTest = j.ixpTest
        else
            ArgCheck.assert(j.ixpTest == ixpTest, "All test variables passed to IXPUtils.useTestVariables must belong to same IXP test.")
        end
    end

    return (useUserExperiment(
        {ixpTest.layer},
        function(a1) -- Line: 374; upvalues: ixpTest (ref), u31 (val), mapTestVariable (upval)
            local v1 = ixpTest
            local v2 = if not v1.usedExperimentCacheManager then a1[v1.layer] else nil
            v1 = {}

            for i, j in u31 do
                if ixpTest.isEnabled() then
                    v1[i] = (mapTestVariable(j, v2))
                end
            end

            return table.unpack(v1)
        end,
        ixpTest.recordExposure
    ))
end

local function readTestVariableImpl(a1, a2) -- Line: 388; upvalues: mapTestVariable (val); types: a1: function
    local ixpTest = a1.ixpTest

    if not ixpTest.isEnabled() then
        return nil
    end

    return (mapTestVariable(a1, if not a2 then nil else a2[ixpTest.layer]))
end

function u46.readTestVariable(a1)
    -- Line: 403
    -- upvalues: readLayerVariablesForTest (val), u39 (val)
    -- types: a1: function
    if not a1.ixpTest.isEnabled() then
        return nil
    end

    local v1 = nil
    local ixpTest = a1.ixpTest

    if not v1 then
        v1 = readLayerVariablesForTest(ixpTest)
    end

    local v2 = a1.mapLayerToValue(v1, ixpTest.isEnabledForAll())

    if v2 ~= a1.lastValue then
        u39:info("[Read IXP Variable] {} {} = {}", ixpTest.name, a1.name, v2)

        a1.lastValue = v2
    end

    return v2
end

function u46.getFromLayers(a1, a2) -- Line: 413; upvalues: mapTestVariable (val); types: a1: table, a2: function
    local ixpTest = a2.ixpTest

    if not ixpTest.isEnabled() then
        return nil
    end

    return (mapTestVariable(a2, if not a1 then nil else a1[ixpTest.layer]))
end

function u46.logExposure(a1) -- Line: 417; upvalues: u39 (val), u43 (ref)
    u39:debug("LogUserLayerExposure: {}", a1.layer)
    u43:LogUserLayerExposure(a1.layer)
end

function u46.logLayerExposure(a1) -- Line: 422; upvalues: u39 (val), u43 (ref); types: a1: string
    u39:debug("LogLayerExposure: {}", a1)
    u43:LogUserLayerExposure(a1)
end

function u46.logExperimentExposure(a1) -- Line: 431; upvalues: u39 (val), readLayerVariablesForTest (val), u43 (ref)
    u39:debug("LogExperimentExposure: {}", a1.layer)

    if a1.isEnabled()
        and a1.getIsUserInExperiment
        and a1.getIsUserInExperiment((readLayerVariablesForTest(a1))) then
        u43:LogUserLayerExposure(a1.layer)
        return true
    end

    return false
end

function u46.useLogExposureOnce(a1) -- Line: 449; upvalues: React (val), u46 (val)
    local u4 = React.useRef(false)
    return React.useCallback(
        function() -- Line: 452; upvalues: u4 (val), u46 (upval), a1 (val)
            if not u4.current then
                u46.logExposure(a1)

                u4.current = true
            end
        end,
        {a1.layer}
    )
end

function u46.setMocksForTesting(a1, a2, a3) -- Line: 460; upvalues: u43 (ref), connectUserLayer (ref), default (ref)
    u43 = a1 or u43
    connectUserLayer = a2 or connectUserLayer
    default = a3 or default
end

function u46.restoreDefaultsAfterTesting()
    -- Line: 466
    -- upvalues: u43 (ref), IXPService (val), connectUserLayer (ref), RoactAppExperiment (val), default (ref)
    -- upvalues: ExperimentCacheManager (val)
    u43 = IXPService
    connectUserLayer = RoactAppExperiment.connectUserLayer
    default = ExperimentCacheManager.default
end

return u46