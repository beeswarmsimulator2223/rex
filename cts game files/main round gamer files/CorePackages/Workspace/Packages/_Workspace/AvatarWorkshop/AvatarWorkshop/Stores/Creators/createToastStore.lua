-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Creators.createToastStore
-- Decompile time: 1.99 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
require(Parent.Foundation)

local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 33; upvalues: createSignal (val)
    local u2, u3 = createSignal(nil)
    local u6, u7 = createSignal(nil)
    local u8 = 0

    return {
        getToast = u2,
        getToastId = u6,
        show = function(a1) -- Line: 39; upvalues: u2 (val), u8 (ref), u3 (val), u7 (val); types: a1: table
            local v1 = u2(false)
            u8 = u8 + 1
            local v2 = u8

            u3(a1)
            u7(v2)

            if v1 and v1.onDismiss then
                v1.onDismiss()
            end

            return v2
        end,
        dismiss = function(a1) -- Line: 51; upvalues: u6 (val), u3 (val), u7 (val); types: a1: number
            if u6(false) == a1 then
                u3(nil)
                u7(nil)
            end
        end,
        expire = function(a1) -- Line: 58; upvalues: u2 (val), u6 (val), u3 (val), u7 (val); types: a1: number
            local v1 = u2(false)

            if u6(false) == a1 and v1 ~= nil then
                if u6(false) == a1 then
                    u3(nil)
                    u7(nil)
                end

                if v1.onDismiss then
                    v1.onDismiss()
                end
            end
        end,
    }
end