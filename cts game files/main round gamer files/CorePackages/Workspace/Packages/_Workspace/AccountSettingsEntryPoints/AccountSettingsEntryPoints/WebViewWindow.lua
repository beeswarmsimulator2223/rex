-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.WebViewWindow
-- Decompile time: 6.80 ms

local HttpService = game:GetService("HttpService")
local Parent_2 = script.Parent.Parent
local GetFFlagEnableUnifiedWebViews = (require(Parent_2.SharedFlags)).GetFFlagEnableUnifiedWebViews

local function createWebViewWindow(a1) -- Line: 40; upvalues: HttpService (val); types: a1: table
    local u1 = false
    local u2 = nil
    local u3 = nil

    local function handleClosed() -- Line: 45; upvalues: u1 (ref), u2 (ref)
        if not u1 then
            return
        end

        u1 = false
        local v1 = u2
        u2 = nil

        if v1 then
            v1()
        end
    end

    local function ensureConnected() -- Line: 57; upvalues: u3 (ref), a1 (val), u1 (ref), u2 (ref), handleClosed (val)
        if u3 then
            return
        end

        if a1.isUnifiedWebViewEnabled() then
            u3 = a1.webViewService.OnWindowClosed:Connect(function()
                -- Line: 62
                -- upvalues: u1 (upval), a1 (upval), u2 (upval)
                if u1 then
                    a1.webViewService:CloseWindow()
                end

                if not u1 then
                    return
                end

                u1 = false
                local v1 = u2
                u2 = nil

                if v1 then
                    v1()
                end
            end)
            return
        end

        u3 = a1.browserService.BrowserWindowClosed:Connect(handleClosed)
    end

    return {
        open = function(a1_2, a2, a3)
            -- Line: 74
            -- upvalues: ensureConnected (val), u1 (ref), u2 (ref), a1 (val), HttpService (upval)
            -- types: a1_2: string, a2: string, a3: table?
            ensureConnected()

            if u1 then
                u1 = false
                local v1 = u2
                u2 = nil

                if v1 then
                    v1()
                end
            end

            u1 = true
            u2 = a3 and a3.onClosed
            local windowType = a3 and a3.windowType

            if not a1.isUnifiedWebViewEnabled() then
                a1.browserService:SendCommand(
                    (HttpService:JSONEncode({
                        command = "open",
                        visible = true,
                        isGenericWebview = true,
                        enableOverlayReplacement = true,
                        url = a1_2,
                        title = a2,
                    }))
                )
                return
            end

            if windowType == "Dialog" then
                a1.webViewService:OpenWindow(a1_2, a2, true, nil, windowType)
                return
            end

            a1.webViewService:OpenWindow(a1_2, a2, true)
        end,
        close = function() -- Line: 101; upvalues: u1 (ref), a1 (val), u2 (ref)
            if not u1 then
                return
            end

            if not a1.isUnifiedWebViewEnabled() then
                a1.browserService:CloseBrowserWindow()
            else
                a1.webViewService:CloseWindow()
            end

            if not u1 then
                return
            end

            u1 = false
            local v1 = u2
            u2 = nil

            if v1 then
                v1()
            end
        end,
        isOpen = function() -- Line: 116; upvalues: u1 (ref)
            return u1
        end,
    }
end

local u13 = nil

return {
    createWebViewWindow = createWebViewWindow,
    getDefault = function() -- Line: 125; upvalues: u13 (ref), createWebViewWindow (val), GetFFlagEnableUnifiedWebViews (val)
        if not u13 then
            u13 = createWebViewWindow({
                webViewService = game:GetService("WebViewService"),
                browserService = game:GetService("BrowserService"),
                isUnifiedWebViewEnabled = GetFFlagEnableUnifiedWebViews,
            })
        end

        return u13
    end,
}