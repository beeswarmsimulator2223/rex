-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getHasQuestUserAgent
-- Decompile time: 0.60 ms

local HttpService = game:GetService("HttpService")
return function() -- Line: 3; upvalues: HttpService (val)
    return string.find(HttpService:GetUserAgent(), "OculusQuest3Store") ~= nil
end