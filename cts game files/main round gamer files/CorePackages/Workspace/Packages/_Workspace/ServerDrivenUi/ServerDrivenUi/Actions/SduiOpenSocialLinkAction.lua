-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiOpenSocialLinkAction
-- Decompile time: 7.64 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local CentralOverlay = require(Parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local CentralOverlayType = (require(Parent.RobloxAppEnums)).CentralOverlayType
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sendSocialLinkClickEvent = (require(Parent.DiscoveryAnalytics)).Events.sendSocialLinkClickEvent

return function(a1, a2, a3, a4)
    -- Line: 19
    -- upvalues: SduiErrorType (val), SduiActionType (val), sendSocialLinkClickEvent (val), CloseCentralOverlay (val)
    -- upvalues: SetCentralOverlay (val), CentralOverlayType (val)
    -- types: a4: userdata?
    local actionParams = a1 and a1.actionParams or nil

    if actionParams == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.OpenSocialLink},
            a3.appPage
        )
        return
    end

    assert(actionParams, "actionParams must exist")

    local socialLinkUrl = actionParams.socialLinkUrl

    if typeof(socialLinkUrl) == "string" and socialLinkUrl ~= "" then
        local dispatch = a3.dependencies.dispatch
        local linkingProtocol = a3.dependencies.linkingProtocol
        local u31 = {}
        u31.assignment_id = tonumber(actionParams.assignmentId) or 0
        u31.assignment_type = actionParams.assignmentType or ""
        u31.social_link_type = actionParams.socialLinkType or ""
        u31.social_link_display_type = actionParams.socialLinkDisplayType or ""

        dispatch(
            SetCentralOverlay(
                CentralOverlayType.LeaveRobloxAlert,
                {
                    continueFunc = function()
                        -- Line: 55
                        -- upvalues: sendSocialLinkClickEvent (upval), u31 (val), socialLinkUrl (val)
                        -- upvalues: linkingProtocol (val), a3 (val), SduiErrorType (upval), SduiActionType (upval)
                        -- upvalues: dispatch (val), CloseCentralOverlay (upval)
                        sendSocialLinkClickEvent({
                            assignment_id = u31.assignment_id,
                            assignment_type = u31.assignment_type,
                            social_link_type = u31.social_link_type,
                            social_link_url = socialLinkUrl,
                            social_link_display_type = u31.social_link_display_type,
                        })

                        ;(linkingProtocol:openURL(socialLinkUrl)):catch(function(a1)
                            -- Line: 64
                            -- upvalues: a3 (upval), SduiErrorType (upval), SduiActionType (upval)
                            a3.dependencies.logger.reportError(
                                SduiErrorType.FailedToOpenLink,
                                {
                                    name = SduiActionType.OpenSocialLink,
                                    message = if typeof(a1) ~= "string" then "Unknown reason" else a1,
                                },
                                a3.appPage
                            )
                        end)

                        dispatch(CloseCentralOverlay())
                    end,
                }
            )
        )

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            propName = "socialLinkUrl",
            name = SduiActionType.OpenSocialLink,
            message = ("Invalid or missing socialLinkUrl: %*"):format(socialLinkUrl),
        },
        a3.appPage
    )
end