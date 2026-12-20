-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamPromptsBannerSlot
-- Decompile time: 0.68 ms

local function EmptyBanner() -- Line: 3
    return nil
end

local u1 = EmptyBanner

return {
    set = function(a1) -- Line: 10; upvalues: u1 (ref), EmptyBanner (val)
        u1 = a1 or EmptyBanner
    end,
    get = function() -- Line: 13; upvalues: u1 (ref)
        return u1
    end,
}