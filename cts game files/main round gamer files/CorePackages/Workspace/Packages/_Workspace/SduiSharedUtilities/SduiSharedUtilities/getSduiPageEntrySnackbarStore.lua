-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.getSduiPageEntrySnackbarStore
-- Decompile time: 2.73 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local Signals = require(Parent.Signals)

local function createSduiPageEntrySnackbarStore() -- Line: 20; upvalues: Signals (val)
    local u0 = {}
    return {
        getSignal = function(a1) -- Line: 23; upvalues: u0 (val), Signals (upval); types: a1: string
            local v1 = u0[a1]

            if v1 then
                return v1.get
            end

            local v2, v3 = Signals.createSignal(nil)
            u0[a1] = {get = v2, set = v3}

            return v2
        end,
        show = function(a1, a2) -- Line: 37; upvalues: u0 (val), Signals (upval); types: a1: string, a2: table
            local v1 = u0[a1]

            if v1 then
                v1.set(a2)
                return
            end

            local v2, v3 = Signals.createSignal(nil)
            u0[a1] = {get = v2, set = v3}

            v3(a2)
        end,
        hide = function(a1) -- Line: 51; upvalues: u0 (val), Signals (upval); types: a1: string
            local v1 = u0[a1]

            if v1 then
                v1.set(nil)
                return
            end

            local v2, v3 = Signals.createSignal(nil)
            u0[a1] = {get = v2, set = v3}

            v3(nil)
        end,
    }
end

local u10 = nil

return function() -- Line: 74; upvalues: u10 (ref), createSduiPageEntrySnackbarStore (val)
    if u10 == nil then
        u10 = createSduiPageEntrySnackbarStore()
    end

    return u10
end