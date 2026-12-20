-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Points.reportWarning
-- Decompile time: 1.09 ms

local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("DiscoveryAnalytics")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local default = LoggingProtocol.default
local v1 = game:DefineFastInt("DiscoveryWarningEventHundredthsPercent", 0)
local u21 = {
    eventName = "DiscoveryWarning",
    description = "Generic warning message for Discovery surfaces",
    links = "",
}
u21.backends = {default.TelemetryBackends.Points}
u21.throttlingPercentage = v1
u21.lastUpdated = {25, 1, 22}
local u29 = {
    eventName = "DiscoveryWarningCounter",
    throttlingPercentage = 0,
    description = "Counter for the total number of warnings sent",
}
u29.backends = {LoggingProtocol.TelemetryBackends.Counter}
u29.lastUpdated = {25, 1, 22}

return function(a1, a2, a3, a4)
    -- Line: 31
    -- upvalues: RunService (val), u29 (val), u21 (val)
    -- types: a2: string, a3: string, a4: table?
    local v1 = a4 and table.clone(a4) or {}
    v1.category = a2
    v1.extraMessage = a3

    if RunService:IsStudio() or _G.__TESTEZ_RUNNING_TEST__ or _G.__TEST_SUITE_PACKAGE__ then
        warn((("DiscoveryWarning: [%*] %*"):format(a2, a3)))
    end

    a1:logRobloxTelemetryCounter(
        u29,
        1,
        {category = a2}
    )

    a1:logRobloxTelemetryEvent(
        u21,
        {Enum.TelemetryStandardizedField.AddOsInfo},
        v1
    )
end