-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.WebViewUtils.WebViewUtils.useOpenWebView
-- Decompile time: 4.50 ms

local Parent = script:FindFirstAncestor("WebViewUtils").Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useCallback = React.useCallback
local useRef = React.useRef
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableUnifiedWebViews = SharedFlags.GetFFlagEnableUnifiedWebViews
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagUseWebViewSessionInOpenWebView = require(script.Parent.Flags.FFlagUseWebViewSessionInOpenWebView)
local openWebViewSession = require(script.Parent.openWebViewSession)
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")

return function()
    -- Line: 32
    -- upvalues: useRef (val), useCallback (val), FFlagUseWebViewSessionInOpenWebView (val), openWebViewSession (val)
    -- upvalues: FFlagAppNavMyStatsTab (val), GetFFlagEnableUnifiedWebViews (val), WebViewService (val)
    -- upvalues: BrowserService (val), HttpService (val), useEffect (val)
    local u2 = useRef(nil)
    local u5 = useRef(nil)
    local v1 = {u2, u5}
    local u11 = useCallback(
        function() -- Line: 36; upvalues: u2 (val), u5 (val)
            if u2.current then
                u2.current:Disconnect()

                u2.current = nil
            end

            if u5.current then
                u5.current()

                u5.current = nil
            end
        end,
        v1
    )
    local v2 = {u11}
    local v3 = useCallback(
        function(a1, a2, a3)
            -- Line: 47
            -- upvalues: FFlagUseWebViewSessionInOpenWebView (upval), u11 (val), openWebViewSession (upval)
            -- upvalues: FFlagAppNavMyStatsTab (upval), u5 (val), GetFFlagEnableUnifiedWebViews (upval), u2 (val)
            -- upvalues: WebViewService (upval), BrowserService (upval), HttpService (upval)
            -- types: a1: string, a2: string, a3: function?
            if FFlagUseWebViewSessionInOpenWebView then
                local v1
                u11()

                _, v1 = openWebViewSession(a1, a2, if not FFlagAppNavMyStatsTab then nil else a3)
                u5.current = v1

                return
            end

            if not GetFFlagEnableUnifiedWebViews() then
                BrowserService:SendCommand(
                    (HttpService:JSONEncode({
                        command = "open",
                        visible = true,
                        isGenericWebview = true,
                        enableOverlayReplacement = true,
                        url = a1,
                        title = a2,
                    }))
                )
                return
            end

            u11()

            u2.current = WebViewService.OnWindowClosed:Connect(function()
                -- Line: 60
                -- upvalues: WebViewService (upval), u11 (upval), FFlagAppNavMyStatsTab (upval), a3 (val)
                WebViewService:CloseWindow()
                u11()

                if FFlagAppNavMyStatsTab and a3 then
                    a3()
                end
            end)
            WebViewService:OpenWindow(a1, a2, true)
        end,
        v2
    )
    local v4 = {u11}

    useEffect(
        function() -- Line: 82; upvalues: u11 (val)
            return function() -- Line: 83; upvalues: u11 (upval)
                u11()
            end
        end,
        v4
    )

    return v3
end