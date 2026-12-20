-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getHasAmazonUserAgent
-- Decompile time: 2.40 ms

local HttpService = game:GetService("HttpService")
return function() -- Line: 3; upvalues: HttpService (val)
    return string.find(HttpService:GetUserAgent(), "AmazonAppStore")
end