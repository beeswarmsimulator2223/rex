-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Hooks.useWebView
-- Decompile time: 2.94 ms

local Parent = script:FindFirstAncestor("InterventionShared").Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useCallback = React.useCallback
local useRef = React.useRef
local GetFFlagEnableUnifiedWebViews = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")

return function(a1, a2)
    -- Line: 20
    -- upvalues: useRef (val), useCallback (val), GetFFlagEnableUnifiedWebViews (val), WebViewService (val)
    -- upvalues: BrowserService (val), HttpService (val), useEffect (val)
    -- types: a1: string, a2: string
    local u4 = useRef(nil)
    local v1 = {u4}
    local u9 = useCallback(
        function() -- Line: 23; upvalues: u4 (val)
            if u4.current then
                u4.current:Disconnect()

                u4.current = nil
            end
        end,
        v1
    )
    local v2 = {a1, a2, u9}
    local v3 = useCallback(
        function()
            -- Line: 30
            -- upvalues: GetFFlagEnableUnifiedWebViews (upval), u9 (val), u4 (val), WebViewService (upval), a1 (val)
            -- upvalues: a2 (val), BrowserService (upval), HttpService (upval)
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

            u9()

            u4.current = WebViewService.OnWindowClosed:Connect(function()
                -- Line: 36
                -- upvalues: WebViewService (upval), u9 (upval)
                WebViewService:CloseWindow()
                u9()
            end)
            WebViewService:OpenWindow(a1, a2, true)
        end,
        v2
    )
    local v4 = {u9}

    useEffect(
        function() -- Line: 55; upvalues: u9 (val)
            return function() -- Line: 56; upvalues: u9 (upval)
                u9()
            end
        end,
        v4
    )

    return v3
end