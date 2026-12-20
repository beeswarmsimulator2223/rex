-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.usePlusReferralFlyoutBannerBlindness
-- Decompile time: 3.00 ms

local AppStorageService = game:GetService("AppStorageService")
local Parent = (script:FindFirstAncestor("FlyoutSidePanel")).Parent
local React = require(Parent.React)

game:DefineFastInt("PlusReferralFlyoutBannerMaxImpressions", 10)

local function getImpressionCount(a1) -- Line: 9; upvalues: AppStorageService (val); types: a1: string
    local success, err = pcall(function() -- Line: 10; upvalues: AppStorageService (upval), a1 (val)
        return AppStorageService:GetItem(a1)
    end)

    if success and typeof(err) == "string" and err ~= "" then
        return tonumber(err) or 0
    end

    return 0
end

local function incrementImpressionCount(a1) -- Line: 19; upvalues: AppStorageService (val); types: a1: string
    pcall(function() -- Line: 20; upvalues: a1 (val), AppStorageService (upval)
        local u0 = a1
        local success, err = pcall(function() -- Line: 10; upvalues: AppStorageService (upval), u0 (val)
            return AppStorageService:GetItem(u0)
        end)
        local v1 = (success
            and not (typeof(err) ~= "string") and not (err == "") and tonumber(err)
            or 0)
            + 1

        AppStorageService:SetItem(a1, (tostring(v1)))
        AppStorageService:Flush()
    end)
end

return function(a1, a2, a3)
    -- Line: 33
    -- upvalues: React (val), AppStorageService (val)
    -- types: a1: boolean, a2: string, a3: number?
    local v1 = React.useState(function() -- Line: 38; upvalues: a2 (val), AppStorageService (upval)
        local u0 = a2
        local success, err = pcall(function() -- Line: 10; upvalues: AppStorageService (upval), u0 (val)
            return AppStorageService:GetItem(u0)
        end)

        if success and typeof(err) == "string" and err ~= "" then
            return tonumber(err) or 0
        end

        return 0
    end)
    local FastInt = a3 or game:GetFastInt("PlusReferralFlyoutBannerMaxImpressions")
    local v2 = true

    if FastInt ~= 0 then
        v2 = v1 < FastInt
    end

    local u21 = a1 and v2
    local v3 = {u21, a2}

    React.useEffect(
        function() -- Line: 45; upvalues: u21 (val), a2 (val), AppStorageService (upval)
            if u21 then
                local u1 = a2
                pcall(function() -- Line: 20; upvalues: u1 (val), AppStorageService (upval)
                    local u0 = u1
                    local success, err = pcall(function() -- Line: 10; upvalues: AppStorageService (upval), u0 (val)
                        return AppStorageService:GetItem(u0)
                    end)
                    local v1 = (success
                        and not (typeof(err) ~= "string") and not (err == "") and tonumber(err)
                        or 0)
                        + 1

                    AppStorageService:SetItem(u1, (tostring(v1)))
                    AppStorageService:Flush()
                end)
            end
        end,
        v3
    )

    return u21
end