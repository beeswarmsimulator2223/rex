-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.ReportFlowHandler
-- Decompile time: 31.95 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Players = game:GetService("Players")
local ArgCheck = require(Parent.ArgCheck)
local Cryo = require(Parent.Cryo)
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Empty = Foundation.Empty
local FillBehavior = Foundation.Enums.FillBehavior
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local useLayerCollector = require(Parent.UIBlox).Core.Layout.LayerCollector.useLayerCollector
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useTokens = Foundation.Hooks.useTokens
local AbuseReportBeduiTypes = require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)
local AbuseReportBeduiContextStatus = AbuseReportBeduiTypes.AbuseReportBeduiContextStatus
local AbuseCategory = require(GenericAbuseReporting.Enums.AbuseCategory)
local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local BeduiAnalytics = require(GenericAbuseReporting.Bedui.Utils.BeduiAnalytics)
local createReport = require(GenericAbuseReporting.Bedui.Utils.createReport)
local getReportBody = require(GenericAbuseReporting.Bedui.Utils.getReportBody)
local getReportTags = require(GenericAbuseReporting.Bedui.Utils.getReportTags)
local InnerContentConfigType = AbuseReportBeduiTypes.InnerContentConfigType
local sendAnalyticsEvent = BeduiAnalytics.sendAnalyticsEvent
local SingleStepContainer = require(GenericAbuseReporting.Bedui.SingleStepContainer)
local SingleStepInnerContentRenderer = require(GenericAbuseReporting.Bedui.SingleStepInnerContentRenderer)
local Stepper = require(GenericAbuseReporting.Common.Stepper)
local TelemetryEventType = BeduiAnalytics.TelemetryEventType
local submitReport = require(GenericAbuseReporting.Bedui.Utils.submitReport)
local submitReportV1 = require(GenericAbuseReporting.Bedui.Utils.submitReportV1)
local useAnalyticsContext = require(GenericAbuseReporting.Bedui.Provider.useAnalyticsContext)
local useBeduiData = require(GenericAbuseReporting.Bedui.Provider.useBeduiData)
local useFormData = require(GenericAbuseReporting.Bedui.Provider.useFormData)
local validateBeduiData = require(GenericAbuseReporting.Bedui.Provider.validateBeduiData)
local ValueToAbuseCategory = require(GenericAbuseReporting.Enums.ValueToAbuseCategory)
local FFlagAddThumbnailSelectorReport = (require(Parent.SharedFlags)).FFlagAddThumbnailSelectorReport
local FFlagGenericAbuseReportingUnifyReportTags = require(GenericAbuseReporting.Flags.FFlagGenericAbuseReportingUnifyReportTags)

return React.memo(function(a1)
    -- Line: 62
    -- upvalues: useTokens (val), React (val), useBeduiData (val), useFormData (val), useRoactService (val)
    -- upvalues: RoactNetworking (val), useAnalyticsContext (val), useLayerCollector (val)
    -- upvalues: AbuseReportBeduiContextStatus (val), validateBeduiData (val), sendAnalyticsEvent (val)
    -- upvalues: TelemetryEventType (val), InnerContentConfigType (val), Cryo (val), Players (val), AbuseVector (val)
    -- upvalues: getReportBody (val), submitReportV1 (val), Dash (val), FFlagGenericAbuseReportingUnifyReportTags (val)
    -- upvalues: FFlagAddThumbnailSelectorReport (val), getReportTags (val), submitReport (val), createReport (val)
    -- upvalues: ValueToAbuseCategory (val), AbuseCategory (val), SingleStepContainer (val)
    -- upvalues: SingleStepInnerContentRenderer (val), ArgCheck (val), ButtonVariant (val), FillBehavior (val)
    -- upvalues: Skeleton (val), Radius (val), Empty (val), Stepper (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6, u7 = React.useState({})
    local u9 = useBeduiData()
    local formData = useFormData().formData
    local additionalReportTags = useFormData().additionalReportTags
    local u18 = useRoactService(RoactNetworking)
    local u20 = useAnalyticsContext()
    local isReportSubmitted = u20.isReportSubmitted
    local setIsReportSubmitted = u20.setIsReportSubmitted
    local u29 = useLayerCollector().absoluteSize.X < 540
    local v2 = {u9}
    local u36 = React.useMemo(
        function() -- Line: 78; upvalues: u9 (val), AbuseReportBeduiContextStatus (upval)
            local v1 = true

            if u9 ~= nil then
                v1 = u9.status == AbuseReportBeduiContextStatus.Loading
            end

            return v1
        end,
        v2
    )
    local v3 = {u9, u36, validateBeduiData, sendAnalyticsEvent, u20}
    local u47 = React.useMemo(
        function()
            -- Line: 82
            -- upvalues: u36 (val), u9 (val), validateBeduiData (upval), sendAnalyticsEvent (upval)
            -- upvalues: TelemetryEventType (upval), u20 (val), AbuseReportBeduiContextStatus (upval)
            if not u36 and u9 ~= nil then
                local v1, v2 = validateBeduiData(u9.beduiData)

                if v1 then
                    return u9.status == AbuseReportBeduiContextStatus.Error
                end

                sendAnalyticsEvent({
                    eventType = TelemetryEventType.Error,
                    context = u20,
                    meta = {error = ("ReportFlowHandler - Invalid Bedui data: %*"):format((tostring(v2)))},
                })

                return true
            end

            return true
        end,
        v3
    )
    local v4 = {formData, u6}
    local u57 = React.useCallback(
        function(a1)
            -- Line: 101
            -- upvalues: InnerContentConfigType (upval), formData (val), u7 (val), Cryo (upval), u6 (val)
            if a1 == nil then
                return true
            end

            local v1 = false

            if a1.type == InnerContentConfigType.ConfigurableComponentList then
                for i, j in a1.configurableComponentList.components do
                    if not j.isOptional and formData[j.formDataKey] == nil then
                        v1 = true
                        u7(
                            Cryo.List.join(
                                u6,
                                {j.formDataKey}
                            )
                        )
                    end
                end
            end

            return not v1
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {
        formData,
        Players.LocalPlayer,
        a1.abuseVector,
        a1.targetId,
        sendAnalyticsEvent,
        u20,
    }
    local u72 = useCallback_2(
        function()
            -- Line: 120
            -- upvalues: Players (upval), sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (val), a1 (val)
            -- upvalues: AbuseVector (upval), getReportBody (upval), formData (val), additionalReportTags (val)
            -- upvalues: submitReportV1 (upval), u18 (val), Dash (upval)
            -- upvalues: FFlagGenericAbuseReportingUnifyReportTags (upval), FFlagAddThumbnailSelectorReport (upval)
            -- upvalues: getReportTags (upval), submitReport (upval), createReport (upval), ValueToAbuseCategory (upval)
            -- upvalues: AbuseCategory (upval)
            local v1
            local LocalPlayer = Players.LocalPlayer

            if LocalPlayer == nil then
                sendAnalyticsEvent({
                    eventType = TelemetryEventType.Error,
                    context = u20,
                    meta = {error = "ReportFlowHandler - LocalPlayer is nil"},
                })
                return
            end

            if a1.abuseVector == AbuseVector.AdV2 then
                v1 = getReportBody({
                    abuseVector = a1.abuseVector,
                    formData = formData,
                    localPlayerUserId = LocalPlayer.UserId,
                    targetIdStr = a1.targetId,
                    additionalReportTags = additionalReportTags,
                })
                ;((submitReportV1(u18, v1)):andThen(function(a1_2)
                    -- Line: 142
                    -- upvalues: sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval), a1 (upval)
                    sendAnalyticsEvent({eventType = TelemetryEventType.Submitted, context = u20})

                    if a1.onSubmit then
                        a1.onSubmit()
                    end
                end)):catch(function(a1)
                    -- Line: 151
                    -- upvalues: Dash (upval), sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval)
                    local v1 = Dash.pretty(
                        a1,
                        {depth = 10}
                    )
                    sendAnalyticsEvent({
                        eventType = TelemetryEventType.Error,
                        context = u20,
                        meta = {error = ("ReportFlowHandler - Submitting v1 report: %*"):format(v1)},
                    })
                end)

                return
            end

            if not FFlagGenericAbuseReportingUnifyReportTags and not FFlagAddThumbnailSelectorReport then
                v1 = createReport
                local v2 = {}
                local abuse_category = ValueToAbuseCategory[formData.legacy_abuse_category]
                    or formData.abuse_category or AbuseCategory.ABUSE_CATEGORY_INVALID
                v2.abuseCategory = abuse_category
                v2.abuseVector = a1.abuseVector
                v2.comment = formData.free_comment
                v2.submitterId = tostring(LocalPlayer.UserId)
                v2.targetId = a1.targetId
                v2.custom = a1.custom
                v1 = v1(v2)

                ;((submitReport(u18, v1)):andThen(function(a1)
                    -- Line: 203
                    -- upvalues: sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval)
                    sendAnalyticsEvent({eventType = TelemetryEventType.Submitted, context = u20})
                end)):catch(function(a1)
                    -- Line: 209
                    -- upvalues: Dash (upval), sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval)
                    local v1 = Dash.pretty(
                        a1,
                        {depth = 10}
                    )
                    sendAnalyticsEvent({
                        eventType = TelemetryEventType.Error,
                        context = u20,
                        meta = {error = ("ReportFlowHandler - Submitting report: %*"):format(v1)},
                    })
                end)

                return
            end

            v1 = getReportTags({
                formData = formData,
                localPlayerUserId = tostring(LocalPlayer.UserId),
                abuseVector = a1.abuseVector,
                targetId = a1.targetId,
                custom = a1.custom,
                additionalReportTags = additionalReportTags,
            })
            ;((submitReport(u18, v1)):andThen(function(a1_2)
                -- Line: 172
                -- upvalues: sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval), a1 (upval)
                sendAnalyticsEvent({eventType = TelemetryEventType.Submitted, context = u20})

                if a1.onSubmit then
                    a1.onSubmit()
                end
            end)):catch(function(a1)
                -- Line: 181
                -- upvalues: Dash (upval), sendAnalyticsEvent (upval), TelemetryEventType (upval), u20 (upval)
                local v1 = Dash.pretty(
                    a1,
                    {depth = 10}
                )
                sendAnalyticsEvent({
                    eventType = TelemetryEventType.Error,
                    context = u20,
                    meta = {error = ("ReportFlowHandler - Submitting report: %*"):format(v1)},
                })
            end)
        end,
        v5
    )
    local v6 = {u36, u47, u9, u6, u29, u72, u57, isReportSubmitted, sendAnalyticsEvent, u20}
    v4 = React.useMemo(
        function()
            -- Line: 232
            -- upvalues: u36 (val), u47 (val), u9 (val), sendAnalyticsEvent (upval), TelemetryEventType (upval)
            -- upvalues: u20 (val), Dash (upval), u29 (val), Cryo (upval), React (upval), SingleStepContainer (upval)
            -- upvalues: u6 (val), SingleStepInnerContentRenderer (upval), ArgCheck (upval), isReportSubmitted (val)
            -- upvalues: u72 (val), setIsReportSubmitted (val), u57 (val), ButtonVariant (upval), FillBehavior (upval)
            if u36 then
                return {}
            end

            if not u47 and u9.beduiData and u9.beduiData.nodes then
                local Emphasis, Fill, footerContentConfig, stepId_2, v1, v2, v3
                local v4 = {}
                local v5 = nil
                local v6 = nil

                for i, j in u9.beduiData.nodes, v5, v6 do
                    local u26 = Dash.joinDeep(
                        {},
                        j
                    )
                    local innerContentConfig = u26.innerContentConfig
                    footerContentConfig = u29 and j.footerContentConfig

                    if footerContentConfig then
                        innerContentConfig = {
                            type = innerContentConfig.type,
                            configurableComponentList = {
                                components = Cryo.List.join(innerContentConfig.configurableComponentList.components, u26.footerContentConfig.configurableComponentList.components),
                            },
                        }
                    end

                    if v4[u26.stepId] ~= nil then
                        sendAnalyticsEvent({
                            eventType = TelemetryEventType.Error,
                            context = u20,
                            meta = {
                                error = ("ReportFlowHandler - Duplicate stepId found: %*"):format((tostring(u26.stepId))),
                            },
                        })
                        return {}
                    end

                    stepId_2 = u26.stepId
                    v1 = {
                        stepId = u26.stepId,
                        predefinedNextStepId = u26.actionInfo.predefinedNextStepId,
                    }
                    v1.content = React.createElement(
                        SingleStepContainer,
                        {
                            node = u26,
                            contentConfig = innerContentConfig,
                            formDataKeysWithError = u6,
                        }
                    )
                    v1.footer = if not u26.footerContentConfig or footerContentConfig then
                        nil
                    else
                        React.createElement(
                            SingleStepInnerContentRenderer,
                            {
                                contentConfig = u26.footerContentConfig,
                                formDataKeysWithError = u6,
                            }
                        )
                    v1.labels = {continueButton = u26.actionInfo.actionLabel}

                    function v1.onStepContinue()
                        -- Line: 295
                        -- upvalues: ArgCheck (upval), isReportSubmitted (upval), sendAnalyticsEvent (upval)
                        -- upvalues: TelemetryEventType (upval), u20 (upval), u26 (val), u72 (upval)
                        -- upvalues: setIsReportSubmitted (upval)
                        ArgCheck.assert(isReportSubmitted == false, "Report should only be able to be submitted once")

                        if isReportSubmitted then
                            sendAnalyticsEvent({
                                eventType = TelemetryEventType.Error,
                                context = u20,
                                meta = {
                                    error = ("ReportFlowHandler - Report already submitted for stepId: %*"):format((tostring(u26.stepId))),
                                },
                            })
                        end

                        if u26.actionInfo.shouldSubmit and not isReportSubmitted then
                            u72()
                            setIsReportSubmitted(true)
                        end
                    end

                    function v1.validateState() -- Line: 313; upvalues: u57 (upval), innerContentConfig (ref)
                        return u57(innerContentConfig)
                    end

                    v2 = {buttonXAlignment = "align-x-right"}
                    v3 = {}
                    Emphasis = if not u26.actionInfo.shouldSubmit then
                        ButtonVariant.Standard
                    else
                        ButtonVariant.Emphasis
                    v3.variant = Emphasis
                    Fill = if not u29 then FillBehavior.Fit else FillBehavior.Fill
                    v3.fillBehavior = Fill
                    v2.continueButton = v3
                    v1.stepStyle = v2
                    v4[stepId_2] = v1
                end

                return v4
            end

            sendAnalyticsEvent({
                eventType = TelemetryEventType.Error,
                context = u20,
                meta = {error = "ReportFlowHandler - Invalid Bedui data or no nodes found"},
            })

            return {}
        end,
        v6
    )

    if u36 then
        return (React.createElement(
            Skeleton,
            {
                radius = Radius.Medium,
                Size = UDim2.new(1, 0, 0, v1.Size.Size_2500),
            }
        ))
    end

    if not u47 and next(v4) then
        if next(v4) and u9.beduiData then
            return (React.createElement(
                Stepper,
                {currentStep = u9.beduiData.rootStepId, steps = v4}
            ))
        end

        return nil
    end

    return (React.createElement(
        Empty,
        {}
    ))
end)