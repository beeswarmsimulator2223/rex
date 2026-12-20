-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DsaIllegalContentReporting.DsaIllegalContentReporting.Components.TakeItDownReportLink
-- Decompile time: 3.97 ms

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
local u35 = game:DefineFastString("TakeItDownReportLink", "https://www.roblox.com/non-consensual-intimate-imagery-removal-request")

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: React (val), useLocalization (val), getIconRichText (val), IconName (val), default (val), u35 (val)
    -- upvalues: ControlState (val), View (val), Text (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = ("<b>%*</b> %*"):format(
        (useLocalization({TakeItDownReportLinkText = "Feature.ReportAbuse.Label.TakeItDownCopy"})).TakeItDownReportLinkText,
        (getIconRichText(IconName.ArrowUpRightFromSquare))
    )

    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.layoutOrder},
        React.createElement(
            Text,
            {
                RichText = true,
                tag = "auto-xy radius-small padding-xsmall text-wrap text-body-small",
                Text = if not v1 then v2 else ("<u>%*</u>"):format(v2),
                onActivated = React.useCallback(
                    function() -- Line: 37; upvalues: default (upval), u35 (upval)
                        default:openURL(u35)
                    end,
                    {}
                ),
                onStateChanged = React.useCallback(
                    function(a1) -- Line: 41; upvalues: u5 (val), ControlState (upval)
                        u5(a1 == ControlState.Hover)
                    end,
                    {}
                ),
            }
        )
    )
end)