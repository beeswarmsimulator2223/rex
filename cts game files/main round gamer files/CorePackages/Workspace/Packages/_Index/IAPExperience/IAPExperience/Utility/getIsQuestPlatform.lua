-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.getIsQuestPlatform
-- Decompile time: 0.45 ms

local HttpService = game:GetService("HttpService")
return function() -- Line: 4; upvalues: HttpService (val)
    return string.find(HttpService:GetUserAgent(), "OculusQuest3Store") ~= nil
end