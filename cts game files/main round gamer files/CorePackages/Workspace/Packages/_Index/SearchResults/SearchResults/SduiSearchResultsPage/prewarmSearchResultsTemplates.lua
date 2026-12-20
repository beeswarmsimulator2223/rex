-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchResultsPage.prewarmSearchResultsTemplates
-- Decompile time: 1.53 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

return function()
    -- Line: 23
    -- upvalues: SduiLoadTimer (val), AppPage (val), SduiSharedUtilities (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: SduiParseHelpers (val)
    local v1 = SduiLoadTimer.createLoadTimer((("%*Prewarm"):format(AppPage.SearchPage)))
    v1.start("preload")

    local v2 = SduiSharedUtilities.fetchSduiTemplates({surfaceKeys = {AppPage.SearchPage}, loadTimer = v1})
    v2:catch(function(a1)
        -- Line: 32
        -- upvalues: SduiLogger (upval), SduiErrors (upval), SduiParseHelpers (upval), AppPage (upval)
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
            {message = SduiParseHelpers.stringifyValue(a1), name = AppPage.SearchPage},
            AppPage.SearchPage
        )
    end)

    return v2
end