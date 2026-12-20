-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Components.GenericReportLink
-- Decompile time: 4.36 ms

local Parent = script:FindFirstAncestor("DsaIllegalContentReporting").Parent
local Foundation = require(Parent.Foundation)
local default = require(Parent.LinkingProtocol).LinkingProtocol.default
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local ControlState = Foundation.Enums.ControlState
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local useLocalization = Localization.Hooks.useLocalization
local View = Foundation.View
local u35 = game:DefineFastString("GenericReportLink", "https://www.roblox.com/illegal-content-reporting")
local u41 = game:DefineFastFlag("ImproveIllegalContentReportingLinkLook", false)

function GenericReportLink()
    -- Line: 22
    -- upvalues: u41 (val), React (val), useLocalization (val), getIconRichText (val), IconName (val), default (val)
    -- upvalues: u35 (val), ControlState (val), View (val), Text (val)
    local v1, v2
    local v3 = nil
    local u9 = nil

    if u41 then
        v1, v2 = React.useState(false)
        v3 = v1
        u9 = v2
    end

    v1 = useLocalization({GenericReportLinkText = "Feature.ReportAbuse.Label.GenericReportIllegalContentMessage"})
    v2 = nil

    if u41 then
        v2 = ("<b>%*</b> %*"):format(v1.GenericReportLinkText, (getIconRichText(IconName.ArrowUpRightFromSquare)))
    end

    local v4 = React.useCallback(
        function() -- Line: 39; upvalues: default (upval), u35 (upval)
            default:openURL(u35)
        end,
        {}
    )
    local v5 = nil

    if u41 then
        v5 = React.useCallback(
            function(a1) -- Line: 45; upvalues: u9 (ref), ControlState (upval)
                u9(a1 == ControlState.Hover)
            end,
            {}
        )
    end

    return (React.createElement(
        View,
        {tag = "auto-xy col gap-small"},
        {
            React.createElement(
                Text,
                {
                    RichText = true,
                    tag = "auto-xy radius-small padding-xsmall text-wrap text-body-small",
                    Text = if not u41 then
                        ("<b>%*</b>"):format(v1.GenericReportLinkText)
                    else
                        if not v3 then v2 else ("<u>%*</u>"):format(v2),
                    onActivated = v4,
                    onStateChanged = if not u41 then nil else v5,
                }
            ),
        }
    ))
end

return React.memo(GenericReportLink)