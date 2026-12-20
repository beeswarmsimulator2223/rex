-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.WebViewLink
-- Decompile time: 5.69 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local ControlState = Foundation.Enums.ControlState
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local View = Foundation.View
local NotificationType = (require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)).NotificationType

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: useRoactService (val), AppLinking (val), useAppPolicy (val), React (val), HttpService (val)
    -- upvalues: GuiService (val), NotificationType (val), getIconRichText (val), IconName (val), ControlState (val)
    -- upvalues: View (val), Text (val)
    -- types: a1: table
    local u3 = useRoactService(AppLinking)
    local u6 = useAppPolicy(function(a1) -- Line: 31
        return a1.getWebViewSupport()
    end)
    local useCallback = React.useCallback
    local v1 = {a1.component.link.label, a1.component.link.url}
    local v2 = useCallback(
        function()
            -- Line: 35
            -- upvalues: u6 (val), u3 (val), a1 (val), HttpService (upval), GuiService (upval), NotificationType (upval)
            if not u6 then
                u3:openURL(a1.component.link.url)
                return
            end

            local success, err = pcall(function() -- Line: 39; upvalues: HttpService (upval), a1 (upval)
                return HttpService:JSONEncode({
                    visible = true,
                    title = a1.component.link.label,
                    url = a1.component.link.url,
                })
            end)

            if not success then
                warn("Failed to encode notification data for bedui webview link")
                return
            end

            GuiService:BroadcastNotification(err, NotificationType.OpenCustomWebView)
        end,
        v1
    )
    local v3, u22 = React.useBinding(false)
    local useMemo = React.useMemo
    local v4 = {a1.component.link.linkButtonLabel}
    local u30 = useMemo(
        function() -- Line: 57; upvalues: a1 (val), getIconRichText (upval), IconName (upval)
            return a1.component.link.linkButtonLabel
                .. (" %*"):format((getIconRichText(IconName.ArrowUpRightFromSquare)))
        end,
        v4
    )

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        React.createElement(
            Text,
            {
                RichText = true,
                tag = "auto-xy padding-xsmall text-body-small text-wrap text-align-x-left radius-medium",
                Text = v3:map(function(a1) -- Line: 76; upvalues: u30 (val)
                    if a1 then
                        return (("<u>%*</u>"):format(u30))
                    end

                    return u30
                end),
                onActivated = v2,
                onStateChanged = React.useCallback(
                    function(a1) -- Line: 61; upvalues: ControlState (upval), u22 (val)
                        if a1 == ControlState.Hover then
                            u22(true)
                            return
                        end

                        u22(false)
                    end,
                    {}
                ),
            }
        )
    )
end)