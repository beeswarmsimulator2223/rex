-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.Paragraph
-- Decompile time: 4.21 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Text = Foundation.Text
local View = Foundation.View

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local createTextWithLinks = require(GenericAbuseReporting.Bedui.Utils.createTextWithLinks)
local WebViewLink = require(GenericAbuseReporting.Bedui.Components.WebViewLink)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: React (val), createTextWithLinks (val), WebViewLink (val), View (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y col", LayoutOrder = a1.layoutOrder},
        {
            Text = React.createElement(
                Text,
                {
                    TextWrapped = true,
                    tag = "auto-xy padding-bottom-small",
                    LayoutOrder = 0,
                    Text = React.useMemo(
                        function() -- Line: 22; upvalues: createTextWithLinks (upval), a1 (val)
                            return createTextWithLinks(a1.component.paragraph.text, a1.component.paragraph.links)
                        end,
                        {
                            a1.component.paragraph.text,
                            a1.component.paragraph.links,
                        }
                    ),
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Links = React.createElement(
                View,
                {tag = "size-full-0 auto-y col wraps", LayoutOrder = 1},
                (React.useMemo(
                    function() -- Line: 30; upvalues: a1 (val), React (upval), WebViewLink (upval)
                        if not a1.component.paragraph.links then
                            return {}
                        end

                        local v1 = {}

                        for i, j in a1.component.paragraph.links do
                            table.insert(
                                v1,
                                (React.createElement(
                                    WebViewLink,
                                    {
                                        component = {componentType = "link", isOptional = true, link = j},
                                    }
                                ))
                            )
                        end

                        return v1
                    end,
                    {a1.component}
                ))
            ),
        }
    )
end)