-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshSearchResultsGuidedPillAction
-- Decompile time: 7.01 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local SearchResults = require(Parent.SearchResults)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local searchGuidedPillRequest = SearchResults.searchGuidedPillRequest
local SearchPage = AppPage.SearchPage

local function reportInvalidActionParams(a1, a2, a3)
    -- Line: 27
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.RefreshSearchResultsGuidedPill, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 35
    -- upvalues: SduiErrorType (val), SduiActionType (val), SduiLoadTimer (val), SearchPage (val)
    -- upvalues: searchGuidedPillRequest (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                message = "Missing actionParams",
                name = SduiActionType.RefreshSearchResultsGuidedPill,
            },
            a3.appPage
        )
        return nil
    end

    local configKey = a3.configKey

    if typeof(configKey) == "string" and configKey ~= "" then
        local selectedOption = actionParams.selectedOption

        if typeof(selectedOption) == "string" and selectedOption ~= "" then
            local u30 = SduiLoadTimer.createLoadTimer(SearchPage)
            u30.start("refresh")

            local suggestions = actionParams.suggestions
            local v1 = searchGuidedPillRequest.tapPill({
                configKey = configKey,
                selectedOption = selectedOption,
                loadTimer = u30,
                suggestions = if typeof(suggestions) ~= "table" then nil else suggestions,
                onUnknownOption = function()
                    -- Line: 70
                    -- upvalues: a3 (val), selectedOption (val), SduiErrorType (upval), SduiActionType (upval)
                    local v1 = ("Unknown selectedOption: %*"):format(selectedOption)
                    a3.dependencies.logger.reportError(
                        SduiErrorType.InvalidActionParams,
                        {
                            propName = "selectedOption",
                            name = SduiActionType.RefreshSearchResultsGuidedPill,
                            message = v1,
                        },
                        a3.appPage
                    )
                end,
            })

            if not v1 then
                return nil
            end

            v1:finally(function() -- Line: 77; upvalues: u30 (val)
                u30.logRefreshComplete()
            end)

            return v1
        end

        local v2 = ("Invalid or missing selectedOption: %*"):format(selectedOption)
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "selectedOption",
                name = SduiActionType.RefreshSearchResultsGuidedPill,
                message = v2,
            },
            a3.appPage
        )

        return nil
    end

    local v3 = ("Invalid or missing configKey: %*"):format(configKey)
    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "configKey",
            name = SduiActionType.RefreshSearchResultsGuidedPill,
            message = v3,
        },
        a3.appPage
    )

    return nil
end