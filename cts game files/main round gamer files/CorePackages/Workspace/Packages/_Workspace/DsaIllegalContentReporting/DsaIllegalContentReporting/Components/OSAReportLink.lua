-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Components.OSAReportLink
-- Decompile time: 5.53 ms

local Parent = script:FindFirstAncestor("DsaIllegalContentReporting").Parent
local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local ControlState = Foundation.Enums.ControlState
local Text = Foundation.Text
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

return React.memo(function()
    -- Line: 24
    -- upvalues: useTokens (val), React (val), usePreferredInput (val), Responsive (val), useLocalization (val)
    -- upvalues: HttpService (val), GuiService (val), ControlState (val), View (val), Text (val)
    local u1 = useTokens()
    local v1, u6 = React.useState(nil)
    local v2 = usePreferredInput() == Responsive.Input.Directional
    local v3 = Responsive.useIsSpatial()
    local v4 = v2 or v3
    local u21 = useLocalization({
        HelpPageTitle = "Feature.ReportAbuse.DSAIllegal.ReportPageTitle",
        OSACopy1 = "Feature.ReportAbuse.Message.OSACopy1",
        OSACopy2 = "Feature.ReportAbuse.Message.OSACopy2",
        OSACopy3 = "Feature.ReportAbuse.Message.OSACopy3",
        OSACopy4 = "Feature.ReportAbuse.Message.OSACopy4",
        OSACopyReadOnly = "Feature.ReportAbuse.Message.OSACopyReadOnly",
    })
    local v5 = React.useCallback(
        function() -- Line: 40; upvalues: HttpService (upval), u21 (val), GuiService (upval)
            local v1 = HttpService:JSONEncode({
                visible = true,
                url = "https://www.roblox.com/illegal-content-reporting",
                title = u21.HelpPageTitle,
            })
            GuiService:BroadcastNotification(v1, 20)
        end,
        {}
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 50; upvalues: ControlState (upval), u6 (val), u1 (val)
            if a1 == ControlState.Hover then
                u6(u1.Color.State.Hover)
                return
            end

            if a1 == ControlState.Pressed then
                u6(u1.Color.State.Press)
                return
            end

            u6(nil)
        end,
        {}
    )
    local createElement = React.createElement
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {
        RichText = true,
        TextWrapped = true,
        tag = "auto-xy radius-small padding-xsmall",
        LayoutOrder = 2,
    }
    local v9 = if not v4 then
        ("<b>%*</b>"):format(u21.OSACopy4)
    else
        ("<b>%*</b>"):format(u21.OSACopyReadOnly)
    v8.Text = v9
    v8.backgroundStyle = v1
    v8.fontStyle = u1.Typography.BodySmall
    v8.textStyle = u1.Color.Content.Emphasis
    v8.TextXAlignment = Enum.TextXAlignment.Left
    v8.onActivated = if not v4 then v5 else nil
    v8.onStateChanged = if not v4 then v6 else nil
    v7.OSALink = createElement_2(Text, v8)

    return createElement(
        View,
        {tag = "size-full col gap-small"},
        v7
    )
end)