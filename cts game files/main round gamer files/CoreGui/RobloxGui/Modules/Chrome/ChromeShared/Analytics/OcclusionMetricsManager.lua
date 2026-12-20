-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Analytics.OcclusionMetricsManager
-- Decompile time: 5.75 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)
local RoactUtils = require(CorePackages.Workspace.Packages.RoactUtils)
local Signals = require(CorePackages.Packages.Signals)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local Constants = require(ChromeShared.Unibar.Constants)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local u48 = (require(CorePackages.Workspace.Packages.SharedFlags)).GetFIntLuaUIOcclusionMetricsReportingPeriodSeconds()
local EngineFeature = game:GetEngineFeature("GuiServiceSendUIOcclusionMetricsForQueryRegion")

local function convertCoreUIPointToHardwareSafeAreaPoint(a1)
    -- Line: 28
    -- upvalues: GuiService (val)
    -- types: a1: userdata
    return a1 + GuiService:GetGuiInset()
end

local function vector2ToUDim2(a1) -- Line: 33; types: a1: userdata
    return UDim2.fromOffset(a1.X, a1.Y)
end

local function reportOcclusionMetrics(a1) -- Line: 37; upvalues: GuiService (val); types: a1: table
    local v1 = a1.position + GuiService:GetGuiInset()
    local v2 = UDim2.fromOffset(v1.X, v1.Y)
    local size = a1.size

    GuiService:SendUIOcclusionMetricsForQueryRegion(v2, UDim2.fromOffset(size.X, size.Y), "currentSizeTR")
end

return function()
    -- Line: 46
    -- upvalues: EngineFeature (val), React (val), Constants (val), FFlagTopBarSignalizeKeepOutAreas (val)
    -- upvalues: CoreGuiCommon (val), Signals (val), useSelector (val), GuiService (val), u48 (val)
    if not EngineFeature then
        return
    end

    local u1 = nil
    local u11 = React.useRef({
        id = Constants.UNIBAR_KEEP_OUT_AREA_ID,
        position = Vector2.new(),
        size = Vector2.new(),
    })

    if not FFlagTopBarSignalizeKeepOutAreas then
        local u25 = useSelector(function(a1) -- Line: 67; upvalues: Constants (upval)
            return a1.displayOptions.keepOutAreas[Constants.UNIBAR_KEEP_OUT_AREA_ID]
        end)
        local v1 = {u25}

        React.useEffect(
            function() -- Line: 71; upvalues: u11 (val), u25 (val)
                u11.current = u25
            end,
            v1
        )
    else
        local u17 = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
        u1 = Signals.createEffect(function(a1) -- Line: 63; upvalues: u11 (val), u17 (val), Constants (upval)
            u11.current = (u17.getKeepOutAreas(false))[Constants.UNIBAR_KEEP_OUT_AREA_ID]
        end)
    end

    React.useEffect(
        function()
            -- Line: 76
            -- upvalues: u11 (val), GuiService (upval), u48 (upval), FFlagTopBarSignalizeKeepOutAreas (upval), u1 (ref)
            local u2 = task.spawn(function() -- Line: 78; upvalues: u11 (upval), GuiService (upval), u48 (upval)
                local current, size, v1, v2, v3

                while true do
                    if u11.current then
                        current = u11.current
                        v1 = current.position + GuiService:GetGuiInset()
                        v2 = GuiService
                        v3 = UDim2.fromOffset(v1.X, v1.Y)
                        size = current.size

                        v2:SendUIOcclusionMetricsForQueryRegion(v3, UDim2.fromOffset(size.X, size.Y), "currentSizeTR")
                    end

                    task.wait(u48)
                end
            end)
            return function() -- Line: 87; upvalues: u2 (val), FFlagTopBarSignalizeKeepOutAreas (upval), u1 (upval)
                task.cancel(u2)

                if FFlagTopBarSignalizeKeepOutAreas then
                    u1()
                end
            end
        end,
        {}
    )
end