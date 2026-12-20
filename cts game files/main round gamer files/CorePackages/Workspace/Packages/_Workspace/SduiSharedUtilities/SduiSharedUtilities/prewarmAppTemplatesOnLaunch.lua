-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.prewarmAppTemplatesOnLaunch
-- Decompile time: 3.07 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SharedFlags = require(Parent.SharedFlags)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiLoadTimer = require(SduiSharedUtilities.SduiLoadTimer)
local fetchSduiTemplates = require(SduiSharedUtilities.fetchSduiTemplates)

local function makePrewarmTimerKey(a1) -- Line: 23; types: a1: string
    return (("%*Prewarm"):format(a1))
end

local u26 = {}
u26[1] = {
    surfaceKeys = {AppPage.ExperienceDetail},
    timerKey = ("%*Prewarm"):format(AppPage.ExperienceDetail),
    isEnabled = function() -- Line: 39; upvalues: SharedFlags (val)
        return SharedFlags.FFlagSduiEdpTemplatePrewarm
    end,
}

local function prewarmSurface(a1)
    -- Line: 52
    -- upvalues: SduiLoadTimer (val), fetchSduiTemplates (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: SduiParseHelpers (val)
    -- types: a1: table
    local v1 = SduiLoadTimer.createLoadTimer(a1.timerKey)
    v1.start("preload")

    local v2 = fetchSduiTemplates({surfaceKeys = a1.surfaceKeys, loadTimer = v1})
    local u15 = table.concat(a1.surfaceKeys, ",")

    v2:catch(function(a1)
        -- Line: 62
        -- upvalues: SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), u15 (val)
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
            {message = SduiParseHelpers.stringifyValue(a1), name = u15},
            u15
        )
    end)

    return v2
end

return function() -- Line: 76; upvalues: u26 (val), prewarmSurface (val)
    local v1 = {}

    for i, j in u26 do
        if j.isEnabled() then
            table.insert(v1, (prewarmSurface(j)))
        end
    end

    return v1
end