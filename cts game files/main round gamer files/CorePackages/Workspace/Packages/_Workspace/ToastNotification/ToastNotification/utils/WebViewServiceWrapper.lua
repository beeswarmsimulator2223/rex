-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.utils.WebViewServiceWrapper
-- Decompile time: 3.43 ms

local Parent = script.Parent.Parent.Parent
local GetFFlagEnableUnifiedWebViews = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")
local u23 = {}
u23.__index = u23

function u23.new(a1)
    -- Line: 50
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), WebViewService (val), u23 (val)
    -- types: a1: table
    local v1 = {}

    if GetFFlagEnableUnifiedWebViews() then
        local webViewService = a1.webViewService or WebViewService
        v1.webViewService = webViewService
    end

    v1.title = a1.title
    v1.url = a1.url
    v1.closeCallbackConnection = nil
    local v2 = setmetatable(v1, u23)

    v2:setCloseCallback(
        a1.closeCallback
            or function() -- Line: 65
            end
    )

    return v2
end

function u23:setCloseCallback(a2) -- Line: 70; upvalues: GetFFlagEnableUnifiedWebViews (val)
    if GetFFlagEnableUnifiedWebViews() then
        function self.closeCallback() -- Line: 75; upvalues: self (val), a2 (val)
            self:close()

            if a2 ~= nil then
                a2()
            end
        end

        return
    end

    self.closeCallback = a2
end

function u23.setOpenCallback(a1, a2) -- Line: 88
    a1.openCallback = a2
end

function u23.open(a1)
    -- Line: 92
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), HttpService (val), BrowserService (val)
    if a1.openCallback ~= nil then
        a1.openCallback()
    end

    if a1.closeCallback ~= nil and GetFFlagEnableUnifiedWebViews() then
        a1.closeCallbackConnection = a1.webViewService.OnWindowClosed:Connect(a1.closeCallback)
    end

    if GetFFlagEnableUnifiedWebViews() then
        a1.webViewService:OpenWindow(a1.url, a1.title, true)
        return
    end

    BrowserService:SendCommand(
        (HttpService:JSONEncode({
            command = "open",
            visible = true,
            isGenericWebview = true,
            enableOverlayReplacement = true,
            url = a1.url,
            title = a1.title,
        }))
    )
end

function u23:close() -- Line: 117; upvalues: GetFFlagEnableUnifiedWebViews (val)
    if GetFFlagEnableUnifiedWebViews() then
        self.webViewService:CloseWindow()
    end

    if self.closeCallbackConnection ~= nil then
        self.closeCallbackConnection:Disconnect()
    end
end

return u23