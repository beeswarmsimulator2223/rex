-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Analytics.CoreGuiFinalStateAnalytics
-- Decompile time: 1.72 ms

local StarterGui = game:GetService("StarterGui")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CorePackages = game:GetService("CorePackages")
local EventStream = (require(CorePackages.Workspace.Packages.Analytics)).AnalyticsReporters.EventStream
local u22 = {}
u22.__index = u22

function u22.new() -- Line: 22; upvalues: EventStream (val), RbxAnalyticsService (val), u22 (val)
    local v1 = {evenStream = EventStream.new(RbxAnalyticsService)}
    setmetatable(v1, u22)

    return v1
end

function u22.sendCoreGuiFinalAnalytic(a1) -- Line: 30; upvalues: RbxAnalyticsService (val), StarterGui (val)
    local v1 = {
        placeid = tostring(game.PlaceId),
        universeid = tostring(game.GameId),
        sessionid = RbxAnalyticsService:GetSessionId(),
    }

    for i, j in Enum.CoreGuiType:GetEnumItems() do
        v1[j.Name] = (tostring((StarterGui:GetCoreGuiEnabled(j))))
    end

    local u27 = ""
    pcall(function() -- Line: 43; upvalues: u27 (ref), StarterGui (upval)
        u27 = tostring((StarterGui:GetCore("ResetButtonCallback")))
    end)

    v1.ResetButtonCallback = u27
    a1.evenStream:sendEventDeferred("core_gui_final_state", "core_gui_final_state", v1)
end

return u22