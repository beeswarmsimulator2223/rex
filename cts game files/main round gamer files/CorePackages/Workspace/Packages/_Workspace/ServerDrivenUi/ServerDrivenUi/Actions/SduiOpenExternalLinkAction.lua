-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenExternalLinkAction
-- Decompile time: 8.89 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local CentralOverlayType = (require(Parent.RobloxAppEnums)).CentralOverlayType
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local FFlagSafetyResourceBannerTelemetry = require(Parent.SharedFlags).FFlagSafetyResourceBannerTelemetry
local SduiActionParams = SduiCoreSystem.SduiActionParams
local FFlagLuaAppSduiOpenExternalLinkSkipLeaveConfirmation = (require(Parent.SharedFlags)).FFlagLuaAppSduiOpenExternalLinkSkipLeaveConfirmation

return function(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: SduiErrorType (val), SduiActionType (val), FFlagSafetyResourceBannerTelemetry (val)
    -- upvalues: FFlagLuaAppSduiOpenExternalLinkSkipLeaveConfirmation (val), SduiActionParams (val)
    -- upvalues: CloseCentralOverlay (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenExternalLink},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local url = actionParams.url

    if typeof(url) == "string" and url ~= "" then
        local dispatch = a3.dependencies.dispatch
        local linkingProtocol = a3.dependencies.linkingProtocol
        local onContinue = if not FFlagSafetyResourceBannerTelemetry then nil else actionParams.onContinue

        local function openInBrowser()
            -- Line: 65
            -- upvalues: linkingProtocol (val), url (val), a3 (val), SduiErrorType (upval), SduiActionType (upval)
            (linkingProtocol:openURL(url)):catch(function(a1)
                -- Line: 66
                -- upvalues: a3 (upval), SduiErrorType (upval), SduiActionType (upval)
                a3.dependencies.logger.reportError(
                    SduiErrorType.FailedToOpenLink,
                    {
                        name = SduiActionType.OpenExternalLink,
                        message = if typeof(a1) ~= "string" then "Unknown reason" else a1,
                    },
                    a3.appPage
                )
            end)
        end

        if FFlagLuaAppSduiOpenExternalLinkSkipLeaveConfirmation
            and SduiActionParams.getBooleanParam(actionParams, "skipLeaveConfirmation", false) then
            (linkingProtocol:openURL(url)):catch(function(a1)
                -- Line: 66
                -- upvalues: a3 (val), SduiErrorType (upval), SduiActionType (upval)
                a3.dependencies.logger.reportError(
                    SduiErrorType.FailedToOpenLink,
                    {
                        name = SduiActionType.OpenExternalLink,
                        message = if typeof(a1) ~= "string" then "Unknown reason" else a1,
                    },
                    a3.appPage
                )
            end)
            return
        end

        dispatch(
            SetCentralOverlay(
                CentralOverlayType.LeaveRobloxAlert,
                {
                    continueFunc = function()
                        -- Line: 82
                        -- upvalues: linkingProtocol (val), url (val), a3 (val), SduiErrorType (upval)
                        -- upvalues: SduiActionType (upval), dispatch (val), CloseCentralOverlay (upval)
                        -- upvalues: FFlagSafetyResourceBannerTelemetry (upval), onContinue (val)
                        (linkingProtocol:openURL(url)):catch(function(a1)
                            -- Line: 66
                            -- upvalues: a3 (upval), SduiErrorType (upval), SduiActionType (upval)
                            a3.dependencies.logger.reportError(
                                SduiErrorType.FailedToOpenLink,
                                {
                                    name = SduiActionType.OpenExternalLink,
                                    message = if typeof(a1) ~= "string" then "Unknown reason" else a1,
                                },
                                a3.appPage
                            )
                        end)

                        dispatch(CloseCentralOverlay())

                        if FFlagSafetyResourceBannerTelemetry and typeof(onContinue) == "function" then
                            local success, err = pcall(onContinue)

                            if not success then
                                a3.dependencies.logger.reportError(
                                    SduiErrorType.FailedToExecuteAction,
                                    {
                                        name = SduiActionType.OpenExternalLink,
                                        message = ("onContinue failed: %*"):format((tostring(err))),
                                    },
                                    a3.appPage
                                )
                            end
                        end
                    end,
                }
            )
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "url",
            name = SduiActionType.OpenExternalLink,
            message = ("Invalid or missing url: %*"):format(url),
        },
        a3.appPage
    )
end