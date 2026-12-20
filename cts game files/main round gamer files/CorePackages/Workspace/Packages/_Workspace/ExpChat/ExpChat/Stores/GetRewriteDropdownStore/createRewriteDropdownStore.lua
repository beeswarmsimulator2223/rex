-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetRewriteDropdownStore.createRewriteDropdownStore
-- Decompile time: 1.18 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 16; upvalues: createSignal (val)
    local v1, u3 = createSignal(nil)
    local v2, v3 = createSignal(nil)

    return {
        getOpenMessageId = v1,
        getComponentId = v2,
        toggleDropdown = function(a1) -- Line: 20; upvalues: u3 (val); types: a1: string
            u3(function(a1_2) -- Line: 21; upvalues: a1 (val)
                if a1_2 == a1 then
                    return nil
                end

                return a1
            end)
        end,
        setComponentId = v3,
    }
end