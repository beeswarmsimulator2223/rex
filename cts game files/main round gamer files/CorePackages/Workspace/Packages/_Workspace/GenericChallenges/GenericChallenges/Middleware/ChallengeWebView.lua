-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.ChallengeWebView
-- Decompile time: 8.76 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeHeaders = require(script.Parent.ChallengeHeaders)
local BuildChallengeWebViewUrl = require(script.Parent.BuildChallengeWebViewUrl)

require(script.Parent.BuildHybridCallback)
require(GenericChallenges.Types.ChallengeParameters)

local GenericType = require(GenericChallenges.Types.GenericType)
local GetFFlagEnableUnifiedWebViews = require(GenericChallenges.Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local FFlagHideChallengeWebViewsUntilDisplayed = require(script.Parent.Flags.FFlagHideChallengeWebViewsUntilDisplayed)
local FFlagReleaseTextBoxFocusOnChallengeOpen = require(script.Parent.Flags.FFlagReleaseTextBoxFocusOnChallengeOpen)
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local WebViewService = if not GetFFlagEnableUnifiedWebViews() then nil else game:GetService("WebViewService")
local EngineFeature = game:GetEngineFeature("WebViewHasHideHeader")
local u78 = game:DefineFastInt("HiddenChallengeWebViewTimeoutSeconds", 3)
local u79 = {}
u79.__index = u79

function u79.new(a1)
    -- Line: 76
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), WebViewService (val), BrowserService (val), ChallengeHeaders (val)
    -- upvalues: FFlagHideChallengeWebViewsUntilDisplayed (val), GenericType (val), BuildChallengeWebViewUrl (val)
    -- upvalues: u79 (val)
    -- types: a1: table
    local v1 = {}

    if not GetFFlagEnableUnifiedWebViews() then
        local browserService = a1.browserService or BrowserService
        v1.browserService = browserService
    else
        local webViewService = a1.webViewService or WebViewService
        v1.webViewService = webViewService
    end

    local v2 = nil

    if a1.rawResponseHeaders ~= nil then
        v2 = ChallengeHeaders.new(a1.rawResponseHeaders)
    end

    local typed = if v2 == nil then nil else v2.challengeType.typed
    local v3 = FFlagHideChallengeWebViewsUntilDisplayed

    if v3 then
        v3 = true

        if typed ~= GenericType.Captcha then
            v3 = true

            if typed ~= GenericType.CaptchaV2 then
                v3 = true

                if typed ~= GenericType.ProofOfWork then
                    v3 = typed == GenericType.Turnstile
                end
            end
        end
    end

    v1.opensVisible = not v3
    v1.visible = v1.opensVisible
    v1.isOpen = false
    v1.openGeneration = 0
    v1.challengeUrl = BuildChallengeWebViewUrl(v2, a1.challengeType, a1.challengeParameters)
    v1.title = a1.title

    if a1.hybridCallback ~= nil then
        v1.hybridCallback = a1.hybridCallback
    end

    if a1.closeCallback ~= nil then
        v1.closeCallback = a1.closeCallback
    end

    if a1.openCallback ~= nil then
        v1.openCallback = a1.openCallback
    end

    v1.hybridCallbackConnection = nil
    v1.modal = false

    if a1.modal ~= nil then
        v1.modal = a1.modal
    end

    return (setmetatable(v1, u79))
end

function u79.setCloseCallback(a1, a2)
    -- Line: 134
    -- upvalues: GetFFlagEnableUnifiedWebViews (val)
    -- types: a1: table, a2: function
    if GetFFlagEnableUnifiedWebViews() then
        function a1.closeCallback() -- Line: 137; upvalues: a1 (val), a2 (val)
            a1.webViewService:CloseWindow()
            a2()
        end

        return
    end

    a1.closeCallback = a2
end

function u79.setOpenCallback(a1, a2) -- Line: 146; types: a1: table, a2: function
    a1.openCallback = a2
end

function u79.setHybridCallback(a1, a2) -- Line: 151
    a1.hybridCallback = a2
end

local function openUnifiedWebView(a1, a2, a3, a4)
    -- Line: 156
    -- upvalues: FFlagHideChallengeWebViewsUntilDisplayed (val), EngineFeature (val)
    -- types: a1: userdata, a2: string, a3: string, a4: boolean
    if FFlagHideChallengeWebViewsUntilDisplayed and EngineFeature and not a4 then
        a1:OpenWindowV2(
            a2,
            {Title = a3, IsVisible = a4}
        )
        return
    end

    a1:OpenWindow(a2, a3, a4)
end

local function releaseFocusedTextBox() -- Line: 167; upvalues: UserInputService (val)
    local FocusedTextBox = UserInputService:GetFocusedTextBox()

    if FocusedTextBox then
        FocusedTextBox:ReleaseFocus()
    end
end

local function mutateUnifiedWebViewVisibility(a1, a2, a3, a4)
    -- Line: 174
    -- types: a1: userdata, a2: string, a3: string, a4: boolean
    a1:MutateWindow(a2, a3, a4, "")
end

function u79:setVisible(a2)
    -- Line: 183
    -- upvalues: FFlagReleaseTextBoxFocusOnChallengeOpen (val), UserInputService (val)
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), HttpService (val)
    -- types: self: table, a2: boolean
    if self.visible ~= a2 and self.isOpen then
        self.visible = a2

        if FFlagReleaseTextBoxFocusOnChallengeOpen and a2 then
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox then
                FocusedTextBox:ReleaseFocus()
            end
        end

        if GetFFlagEnableUnifiedWebViews() then
            self.webViewService:MutateWindow(self.challengeUrl, self.title, a2, "")
            return
        end

        self.browserService:SendCommand(
            (HttpService:JSONEncode({command = "config", visible = a2}))
        )
    end
end

function u79.open(a1)
    -- Line: 204
    -- upvalues: GetFFlagEnableUnifiedWebViews (val), FFlagReleaseTextBoxFocusOnChallengeOpen (val)
    -- upvalues: UserInputService (val), openUnifiedWebView (val), HttpService (val), u78 (val)
    assert(a1.hybridCallback ~= nil, "hybrid callback has not been initialized")

    if a1.openCallback ~= nil then
        a1.openCallback()
    end

    if not GetFFlagEnableUnifiedWebViews() then
        a1.hybridCallbackConnection = a1.browserService.JavaScriptCallback:Connect(a1.hybridCallback)
    else
        a1.hybridCallbackConnection = a1.webViewService.OnJavaScriptCall:Connect(a1.hybridCallback)
    end

    local closeCallback = a1.closeCallback

    if not a1.opensVisible then
        function closeCallback() -- Line: 217; upvalues: a1 (val)
            a1.isOpen = false
            a1.visible = a1.opensVisible

            if a1.closeCallback ~= nil then
                a1.closeCallback()
            end
        end
    end

    if closeCallback ~= nil then
        if not GetFFlagEnableUnifiedWebViews() then
            a1.closeCallbackConnection = a1.browserService.BrowserWindowClosed:Connect(closeCallback)
        else
            a1.closeCallbackConnection = a1.webViewService.OnWindowClosed:Connect(closeCallback)
        end
    end

    assert(0 < (string.len(a1.challengeUrl)), "challenge url must have been constructed")
    assert(a1.hybridCallbackConnection ~= nil, "hybrid callback connection should be initialized")

    if FFlagReleaseTextBoxFocusOnChallengeOpen and a1.visible then
        local FocusedTextBox = UserInputService:GetFocusedTextBox()

        if FocusedTextBox then
            FocusedTextBox:ReleaseFocus()
        end
    end

    a1.isOpen = true
    a1.openGeneration = a1.openGeneration + 1

    if not GetFFlagEnableUnifiedWebViews() then
        a1.browserService:SendCommand(
            (HttpService:JSONEncode({
                command = "open",
                isGenericWebview = true,
                enableOverlayReplacement = true,
                url = a1.challengeUrl,
                title = a1.title,
                visible = a1.visible,
                modal = a1.modal,
            }))
        )
    else
        openUnifiedWebView(a1.webViewService, a1.challengeUrl, a1.title, a1.visible)
    end

    if not a1.visible then
        local v1 = u78

        if v1 <= 0 then
            v1 = 3
        end

        local openGeneration = a1.openGeneration
        task.delay(
            v1,
            function() -- Line: 262; upvalues: a1 (val), openGeneration (val)
                if a1.isOpen and a1.openGeneration == openGeneration and not a1.visible then
                    a1:setVisible(true)
                end
            end
        )
    end
end

function u79.close(a1) -- Line: 270; upvalues: GetFFlagEnableUnifiedWebViews (val)
    a1.isOpen = false
    a1.visible = a1.opensVisible

    if a1.hybridCallbackConnection ~= nil then
        a1.hybridCallbackConnection:Disconnect()
    end

    if not GetFFlagEnableUnifiedWebViews() then
        a1.browserService:CloseBrowserWindow()
    else
        a1.webViewService:CloseWindow()
    end

    if a1.closeCallbackConnection ~= nil then
        a1.closeCallbackConnection:Disconnect()
    end
end

return u79