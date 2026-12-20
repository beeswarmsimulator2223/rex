-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiRefreshChartsSortDetailAction
-- Decompile time: 36.51 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Charts = require(Parent.Charts)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local refreshChartsSortDetailGenre = Charts.refreshChartsSortDetailGenre

local function reportInvalidActionParams(a1, a2, a3)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val)
    -- types: a2: string, a3: string?
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.RefreshChartsSortDetail, message = a2, propName = a3},
        a1.appPage
    )
end

return function(a1, a2, a3)
    -- Line: 27
    -- upvalues: SduiErrorType (val), SduiActionType (val), SduiLoadTimer (val), refreshChartsSortDetailGenre (val)
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.RefreshChartsSortDetail},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local configKey = a3.configKey

    if typeof(configKey) ~= "string" or configKey == "" then
        configKey = actionParams.configKey
    end

    if typeof(configKey) == "string" and configKey ~= "" then
        local selectedOption = actionParams.selectedOption

        if typeof(selectedOption) == "string" and selectedOption ~= "" then
            local ChartsSortDetail = SduiLoadTimer.createLoadTimer("ChartsSortDetail")
            ChartsSortDetail.start("refresh")

            local v1 = refreshChartsSortDetailGenre({configKey = configKey, selectedGenre = selectedOption, loadTimer = ChartsSortDetail})

            if not v1 then
                return nil
            end

            v1:finally(function() -- Line: 71; upvalues: ChartsSortDetail (val)
                ChartsSortDetail.logRefreshComplete()
            end)

            return v1
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                propName = "selectedOption",
                name = SduiActionType.RefreshChartsSortDetail,
                message = ("Invalid or missing selectedOption: %*"):format(selectedOption),
            },
            a3.appPage
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "configKey",
            name = SduiActionType.RefreshChartsSortDetail,
            message = ("Invalid or missing configKey: %*"):format(configKey),
        },
        a3.appPage
    )
end