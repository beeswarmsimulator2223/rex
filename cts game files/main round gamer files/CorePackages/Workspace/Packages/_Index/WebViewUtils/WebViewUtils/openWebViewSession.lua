-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.WebViewUtils.WebViewUtils.openWebViewSession
-- Decompile time: 5.87 ms

local Parent = (script:FindFirstAncestor("WebViewUtils")).Parent
local GetFFlagEnableUnifiedWebViews = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")

local function openUnified(a1, a2, a3)
    -- Line: 25
    -- upvalues: WebViewService (val)
    -- types: a1: string, a2: string, a3: function?
    local u3 = nil
    local u4 = false
    u3 = (WebViewService.OnWindowClosed:Connect(function()
        -- Line: 47
        -- upvalues: u4 (ref), u3 (ref), WebViewService (upval), a3 (val)
        if not u4 then
            u4 = true

            if u3 ~= nil then
                u3:Disconnect()

                u3 = nil
            end

            WebViewService:CloseWindow()
        end

        if a3 then
            a3()
        end
    end))

    WebViewService:OpenWindow(a1, a2, true)

    return function() -- Line: 38; upvalues: u4 (ref), u3 (ref), WebViewService (upval)
        if u4 then
            return
        end

        u4 = true

        if u3 ~= nil then
            u3:Disconnect()

            u3 = nil
        end

        WebViewService:CloseWindow()
    end,
        function() -- Line: 29; upvalues: u3 (ref)
            if u3 ~= nil then
                u3:Disconnect()

                u3 = nil
            end
        end
end

local function openBrowser(a1, a2, a3)
    -- Line: 60
    -- upvalues: BrowserService (val), HttpService (val)
    -- types: a1: string, a2: string, a3: function?
    local u12 = nil
    local u4 = false

    if a3 then
        u12 = BrowserService.BrowserWindowClosed:Connect(function()
            -- Line: 73
            -- upvalues: u4 (ref), u12 (ref), a3 (val)
            u4 = true

            if u12 ~= nil then
                u12:Disconnect()

                u12 = nil
            end

            a3()
        end)
    end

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

    return function() -- Line: 89; upvalues: u4 (ref), u12 (ref), BrowserService (upval)
        if u4 then
            return
        end

        u4 = true

        if u12 ~= nil then
            u12:Disconnect()

            u12 = nil
        end

        BrowserService:CloseBrowserWindow()
    end,
        function() -- Line: 64; upvalues: u12 (ref)
            if u12 ~= nil then
                u12:Disconnect()

                u12 = nil
            end
        end
end

return function(a1, a2, a3)
    -- Line: 101
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), openUnified (val), openBrowser (val)
    -- types: a1: string, a2: string, a3: function?
    if GetFFlagEnableUnifiedWebViews() then
        return openUnified(a1, a2, a3)
    end

    return openBrowser(a1, a2, a3)
end