-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetCharacterStore.createCharacterStore
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 19; upvalues: createSignal (val)
    local v1, u3 = createSignal({})

    local function getKey(a1) -- Line: 23
        return (tostring(a1))
    end

    return {
        getCharacters = v1,
        handleCharacterAdded = function(a1, a2) -- Line: 27; upvalues: u3 (val); types: a2: userdata
            local u4 = tostring(a1)
            u3(function(a1) -- Line: 30; upvalues: u4 (val), a2 (val)
                local v1 = table.clone(a1)
                v1[u4] = a2

                return v1
            end)
        end,
        handlePlayerRemoved = function(a1) -- Line: 37; upvalues: u3 (val)
            local u3_2 = tostring(a1)
            u3(function(a1) -- Line: 40; upvalues: u3_2 (val)
                local v1 = table.clone(a1)
                v1[u3_2] = nil

                return v1
            end)
        end,
    }
end