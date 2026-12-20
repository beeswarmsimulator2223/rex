-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.usePlusReferralFlyoutNewBadge
-- Decompile time: 3.19 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = (script:FindFirstAncestor("FlyoutSidePanel")).Parent
local React = require(Parent.React)

local function getImpressionCount(a1) -- Line: 11; upvalues: AppStorageService (val); types: a1: string
    local success, err = pcall(function() -- Line: 12; upvalues: AppStorageService (upval), a1 (val)
        return AppStorageService:GetItem(a1)
    end)

    if success and typeof(err) == "string" and err ~= "" then
        return tonumber(err) or 0
    end

    return 0
end

local function markSeen(a1) -- Line: 21; upvalues: AppStorageService (val); types: a1: string
    pcall(function() -- Line: 22; upvalues: AppStorageService (upval), a1 (val)
        AppStorageService:SetItem(a1, "1")
        AppStorageService:Flush()
    end)
end

return function(a1, a2) -- Line: 32; upvalues: React (val), AppStorageService (val); types: a1: function, a2: string
    local u5 = React.useState(function() -- Line: 33; upvalues: a2 (val), AppStorageService (upval)
        local u0 = a2
        local success, err = pcall(function() -- Line: 12; upvalues: AppStorageService (upval), u0 (val)
            return AppStorageService:GetItem(u0)
        end)

        return (success
            and not (typeof(err) ~= "string") and not (err == "") and tonumber(err)
            or 0)
            < 1
    end)
    local v1 = {u5, a1, a2}

    return {
        shouldShowNewBadge = u5,
        onActivated = React.useCallback(
            function() -- Line: 37; upvalues: u5 (val), a2 (val), AppStorageService (upval), a1 (val)
                if u5 then
                    local u1 = a2
                    pcall(function() -- Line: 22; upvalues: AppStorageService (upval), u1 (val)
                        AppStorageService:SetItem(u1, "1")
                        AppStorageService:Flush()
                    end)
                end

                a1()
            end,
            v1
        ),
    }
end