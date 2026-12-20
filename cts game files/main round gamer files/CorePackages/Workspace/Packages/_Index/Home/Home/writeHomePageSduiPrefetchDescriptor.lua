-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.writeHomePageSduiPrefetchDescriptor
-- Decompile time: 0.73 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return function(a1) -- Line: 9; upvalues: HttpService (val), AppStorageService (val); types: a1: table
    local u5 = HttpService:JSONEncode({enabledCapabilities = a1})
    local success, err = pcall(function() -- Line: 15; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("HomePageSduiCapabilities")
    end)

    if success and err == u5 then
        return
    end

    pcall(function() -- Line: 23; upvalues: AppStorageService (upval), u5 (val)
        AppStorageService:SetItem("HomePageSduiCapabilities", u5)
        AppStorageService:Flush()
    end)
end