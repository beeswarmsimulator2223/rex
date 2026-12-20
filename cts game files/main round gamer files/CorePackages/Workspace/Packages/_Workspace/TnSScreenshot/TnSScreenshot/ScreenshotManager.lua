-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TnSScreenshot.TnSScreenshot.ScreenshotManager
-- Decompile time: 3.27 ms

local Parent = (script:FindFirstAncestor("TnSScreenshot")).Parent
local GetFFlagEnableInAppBugReporting = (require(Parent.SharedFlags)).GetFFlagEnableInAppBugReporting

local function v1() -- Line: 6
    return game:GetEngineFeature("ReportAnythingScreenshot")
        and game:GetEngineFeature("ReportAnythingScreenshotUploadedSignal")
end

local v2 = {}
v2.__index = v2
local u12 = {}
local u13 = {}
local u14 = false

local function u16(a1) -- Line: 27; upvalues: u12 (val), u13 (val), u14 (ref)
    a1.ScreenshotUploaded:Connect(function(a1, a2) -- Line: 28; upvalues: u12 (upval)
        local v1 = u12[a1]

        if not v1 then
            return
        end

        v1(a2)
        table.remove(u12, a1)
    end)

    a1.ScreenshotContentReady:Connect(function(a1, a2) -- Line: 37; upvalues: u13 (upval)
        local v1 = u13[a1]

        if not v1 then
            return
        end

        v1(a2)
        table.remove(u13, a1)
    end)

    u14 = true
end

function v2.TakeScreenshotWithCallback(a1, a2, a3, a4)
    -- Line: 59
    -- upvalues: GetFFlagEnableInAppBugReporting (val), u12 (val), u13 (val), u14 (ref), u16 (val)
    -- types: a1: table, a2: function, a3: function?, a4: string?
    local EngineFeature = game:GetEngineFeature("ReportAnythingScreenshot")
        and game:GetEngineFeature("ReportAnythingScreenshotUploadedSignal")

    if not EngineFeature then
        return false
    end

    local SafetyService = game:GetService("SafetyService")
    local v1 = SafetyService:TakeScreenshot({
        registerContent = if a3 == nil then 0 else 1,
        reason = GetFFlagEnableInAppBugReporting() and a4 or "RAABTest",
    })
    u12[v1] = a2
    u13[v1] = a3

    if not u14 then
        u16(SafetyService)
    end

    return true
end

return v2