-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createUiStateStore
-- Decompile time: 1.33 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 34; upvalues: createSignal (val)
    local v1, v2 = createSignal(0)
    local v3, u7 = createSignal(nil)
    local u8 = nil
    local v4, v5 = createSignal(false)

    return {
        getLastMeasuredGridWidth = v1,
        setLastMeasuredGridWidth = v2,
        getPreviewAnimationRequest = v3,
        setPreviewAnimationRequest = function(a1, a2) -- Line: 58; upvalues: u8 (ref), u7 (val)
            u8 = a2
            u7(a1)
        end,
        clearPreviewAnimationRequest = function(a1) -- Line: 62; upvalues: u8 (ref), u7 (val)
            if u8 == a1 then
                u8 = nil
                u7(nil)
            end
        end,
        getIsRespawnDialogOpen = v4,
        setIsRespawnDialogOpen = v5,
    }
end