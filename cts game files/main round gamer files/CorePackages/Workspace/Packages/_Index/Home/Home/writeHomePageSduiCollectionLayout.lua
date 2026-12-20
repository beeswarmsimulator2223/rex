-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.writeHomePageSduiCollectionLayout
-- Decompile time: 1.25 ms

local HttpService = game:GetService("HttpService")
local AppStorageService = game:GetService("AppStorageService")

return function(a1) -- Line: 10; upvalues: HttpService (val), AppStorageService (val); types: a1: table
    local u7 = HttpService:JSONEncode({itemsPerRow = a1.items_per_row, rowsAboveFold = a1.rows_above_fold})
    local success, err = pcall(function() -- Line: 19; upvalues: AppStorageService (upval)
        return AppStorageService:GetItem("HomePageSduiCollectionLayout")
    end)

    if success and err == u7 then
        return
    end

    pcall(function() -- Line: 27; upvalues: AppStorageService (upval), u7 (val)
        AppStorageService:SetItem("HomePageSduiCollectionLayout", u7)
        AppStorageService:Flush()
    end)
end