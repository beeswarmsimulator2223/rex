-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Utils.ExecuteJavaScriptInWebView
-- Decompile time: 0.37 ms

local BrowserService = game:GetService("BrowserService")
return {
    Execute = function(a1, a2) -- Line: 5; upvalues: BrowserService (val); types: a1: string, a2: string
        BrowserService:ExecuteJavaScript("(function() { CoreRobloxUtilities.hybridResponseService.injectNativeResponse(" .. a1 .. ", " .. a2 .. "); })();")
    end,
}