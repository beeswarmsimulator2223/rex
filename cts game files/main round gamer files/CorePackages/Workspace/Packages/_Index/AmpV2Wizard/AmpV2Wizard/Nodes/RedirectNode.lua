-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.Nodes.RedirectNode
-- Decompile time: 2.48 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage

require(AmpV2Wizard.Types)

local WizardSpinner = require(AmpV2Wizard.WizardSpinner)
local withAnalyticsSessionId = require(AmpV2Wizard.withAnalyticsSessionId)

return function(a1)
    -- Line: 17
    -- upvalues: useNavigation (val), React (val), withAnalyticsSessionId (val), AppPage (val), WizardSpinner (val)
    local report = a1.report
    local props = a1.props
    local analyticsSessionId = a1.ctx.analyticsSessionId
    local u6 = useNavigation()
    local v1 = {props, report}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: props (val), report (val), a1 (val), withAnalyticsSessionId (upval), analyticsSessionId (val)
            -- upvalues: u6 (val), AppPage (upval)
            local url = props.url

            if type(url) == "string" and url ~= "" then
                local onTerminalRedirect = a1.ctx.onTerminalRedirect

                if onTerminalRedirect ~= nil
                    and a1.transitions ~= nil
                    and a1.transitions.Done ~= nil
                    and a1.transitions.Done.kind == "Exit" then
                    onTerminalRedirect(withAnalyticsSessionId(url, analyticsSessionId), props.title or "")
                    report("Done")

                    return
                end

                u6.push(
                    AppPage.GenericWebPage,
                    {
                        detail = withAnalyticsSessionId(url, analyticsSessionId),
                        extraProps = {
                            title = props.title or "",
                            onClose = function() -- Line: 48; upvalues: report (upval)
                                report("Done")
                            end,
                        },
                    }
                )

                return
            end

            report("__invalidRedirect__")
        end,
        v1
    )

    return React.createElement(WizardSpinner)
end