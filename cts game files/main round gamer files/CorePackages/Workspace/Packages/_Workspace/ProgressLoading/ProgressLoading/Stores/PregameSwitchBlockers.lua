-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Stores.PregameSwitchBlockers
-- Decompile time: 4.39 ms

local Parent = (script:FindFirstAncestor("ProgressLoading")).Parent
local Signals = require(Parent.Signals)
local getIsPregameLoading = require(script.Parent.getIsPregameLoading)
local u16, u17 = Signals.createSignal({})
local v1 = Signals.createComputed(function(a1) -- Line: 19; upvalues: u16 (val)
    return next(u16(a1)) ~= nil
end)

local function noop() -- Line: 23
end

return {
    block = function(a1)
        -- Line: 28
        -- upvalues: getIsPregameLoading (val), noop (val), u16 (val), u17 (val)
        -- types: a1: string
        if not getIsPregameLoading(false) then
            warn((("PregameSwitchBlockers: %* tried to block the switch to the game outside a pre-game load; ignored"):format(a1)))
            return noop
        end

        local u12 = {}
        local v1 = table.clone(u16(false))
        v1[a1] = u12

        u17(v1)

        return function() -- Line: 37; upvalues: u16 (upval), a1 (val), u12 (val), u17 (upval)
            local v1 = u16(false)
            local v2 = v1[a1]

            if v2 == u12 then
                v2 = table.clone(v1)
                v2[a1] = nil

                u17(v2)
            end
        end
    end,
    clear = function() -- Line: 47; upvalues: u16 (val), u17 (val)
        if next(u16(false)) ~= nil then
            u17({})
        end
    end,
    getIsBlocked = v1,
}