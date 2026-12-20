-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Utils.openWebView
-- Decompile time: 1.28 ms

local Parent = (script:FindFirstAncestor("InlineRichText")).Parent
local WebViewService = game:GetService("WebViewService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local GetFFlagEnableUnifiedWebViews = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews

return function(a1)
    -- Line: 10
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), WebViewService (val), BrowserService (val), HttpService (val)
    -- types: a1: string
    if not GetFFlagEnableUnifiedWebViews() then
        BrowserService:SendCommand(
            (HttpService:JSONEncode({
                command = "open",
                title = "",
                visible = true,
                isGenericWebview = true,
                enableOverlayReplacement = true,
                url = a1,
            }))
        )
        return
    end

    local u3 = nil
    u3 = (WebViewService.OnWindowClosed:Connect(function() -- Line: 14; upvalues: WebViewService (upval), u3 (ref)
        WebViewService:CloseWindow()

        if u3 then
            u3:Disconnect()

            u3 = nil
        end
    end))

    WebViewService:OpenWindow(a1, "", true)
end