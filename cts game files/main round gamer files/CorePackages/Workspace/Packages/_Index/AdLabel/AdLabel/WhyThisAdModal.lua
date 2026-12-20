-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AdLabel.AdLabel.WhyThisAdModal
-- Decompile time: 2.65 ms

local WebViewService = game:GetService("WebViewService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local Localization = require(Parent_2.Localization)
local Dialog = Foundation.Dialog
local View = Foundation.View
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local AdDisclosureTelemetry = require(Parent.AdDisclosureTelemetry)
local FStringLuaAppAdPreferencesUrl = require(Parent_2.SharedFlags).FStringLuaAppAdPreferencesUrl
local GetFFlagEnableUnifiedWebViews = (require(Parent_2.SharedFlags)).GetFFlagEnableUnifiedWebViews
local useLocalization = Localization.Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: useLocalization (val), useTokens (val), React (val), Dialog (val), View (val), Text (val)
    -- upvalues: AdDisclosureTelemetry (val), GetFFlagEnableUnifiedWebViews (val), WebViewService (val)
    -- upvalues: FStringLuaAppAdPreferencesUrl (val), HttpService (val), BrowserService (val)
    -- types: a1: table
    local u3 = useLocalization({
        whyThisAd = "Feature.GameDetails.Label.WhyThisAd",
        adPreferences = "Feature.GameDetails.Message.AdPreferences",
    })
    local v1 = useTokens()

    return React.createElement(
        Dialog.Root,
        {hasBackdrop = true, disablePortal = false, onClose = a1.onClose},
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {text = u3.whyThisAd}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {},
                {
                    ContentView = React.createElement(
                        View,
                        {tag = "col auto-xy gap-small"},
                        {
                            DialogText = React.createElement(
                                Dialog.Text,
                                {LayoutOrder = 1, Text = a1.adDisclosureBody}
                            ),
                            AdPreferences = if not a1.showAdPreferencesUrl then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        tag = "auto-xy",
                                        LayoutOrder = 2,
                                        Text = u3.adPreferences,
                                        textStyle = v1.Color.Content.Link,
                                        fontStyle = v1.Typography.BodyMedium,
                                        onActivated = function()
                                            -- Line: 57
                                            -- upvalues: AdDisclosureTelemetry (upval)
                                            -- upvalues: GetFFlagEnableUnifiedWebViews (upval), WebViewService (upval)
                                            -- upvalues: FStringLuaAppAdPreferencesUrl (upval), u3 (val)
                                            -- upvalues: HttpService (upval), BrowserService (upval)
                                            AdDisclosureTelemetry.logAdPreferencesLinkClicked()

                                            if not GetFFlagEnableUnifiedWebViews() then
                                                local v1 = (HttpService:JSONEncode({
                                                    command = "open",
                                                    visible = true,
                                                    isGenericWebview = true,
                                                    url = FStringLuaAppAdPreferencesUrl,
                                                    title = u3.adPreferences,
                                                }))
                                                BrowserService:SendCommand(v1)

                                                return
                                            end

                                            local u5 = nil
                                            u5 = (WebViewService.OnWindowClosed:Connect(function()
                                                -- Line: 62
                                                -- upvalues: WebViewService (upval), u5 (ref)
                                                WebViewService:CloseWindow()

                                                if u5 then
                                                    u5:Disconnect()

                                                    u5 = nil
                                                end
                                            end))

                                            WebViewService:OpenWindow(FStringLuaAppAdPreferencesUrl, u3.adPreferences, true)
                                        end,
                                    }
                                ),
                        }
                    ),
                }
            ),
        }
    )
end)