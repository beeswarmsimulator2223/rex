-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.writeHomePageSduiPrefetchClientCapabilities
-- Decompile time: 0.71 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return function(a1) -- Line: 9; upvalues: HttpService (val), AppStorageService (val)
    local u8 = HttpService:JSONEncode({clientCapabilities = a1:jsonEncode()})
    local success, err = pcall(function() -- Line: 15; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("HomePageSduiCapabilities")
    end)

    if success and err == u8 then
        return
    end

    pcall(function() -- Line: 23; upvalues: AppStorageService (upval), u8 (val)
        AppStorageService:SetItem("HomePageSduiCapabilities", u8)
        AppStorageService:Flush()
    end)
end