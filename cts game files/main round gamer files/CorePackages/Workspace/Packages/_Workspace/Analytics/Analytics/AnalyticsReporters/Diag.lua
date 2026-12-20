-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Analytics.Analytics.AnalyticsReporters.Diag
-- Decompile time: 3.50 ms

local UserInputService = game:GetService("UserInputService")
local u5 = {}
u5.__index = u5

function u5.new(a1) -- Line: 27; upvalues: u5 (val); types: a1: userdata
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "table" then
        v2 = v1 == "userdata"
    end

    assert(v2, "Unexpected value for reportingService")

    local v3 = {_isEnabled = true, _reporter = a1}
    setmetatable(v3, u5)

    return v3
end

function u5.setEnabled(a1, a2) -- Line: 40; types: a1: table, a2: boolean
    assert(type(a2) == "boolean", "Expected isEnabled to be a boolean")

    a1._isEnabled = a2
end

function u5.reportCounter(a1, a2, a3)
    -- Line: 47
    -- upvalues: UserInputService (val)
    -- types: a1: table, a2: string, a3: number
    assert(type(a2) == "string", "Expected counterName to be a string")
    assert(type(a3) == "number", "Expected amount to be a number")
    assert(a1._isEnabled, "This reporting service is disabled")

    local None = Enum.Platform.None
    pcall(function() -- Line: 56; upvalues: None (ref), UserInputService (upval)
        None = UserInputService:GetPlatform()
    end)

    a1._reporter:ReportCounter(if None ~= Enum.Platform.XBoxOne then a2 else "Xbox-" .. tostring(a2), a3)
end

function u5.reportCounterSimple(a1, a2, a3) -- Line: 69; types: a1: table, a2: string, a3: number
    if a1._isEnabled then
        a1._reporter:ReportCounter(a2, a3)
    end
end

function u5.reportStats(a1, a2, a3) -- Line: 77; types: a1: table, a2: string, a3: number
    assert(type(a2) == "string", "Expected category to be a string")
    assert(type(a3) == "number", "Expected value to be a number")
    assert(a1._isEnabled, "This reporting service is disabled")
    a1._reporter:ReportStats(a2, a3)
end

return u5