-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.ExperienceDetailsSheet.Sheet.createExperienceDetailsSheetStore
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.Parent.Types)

local createSignal = Signals.createSignal

return function() -- Line: 26; upvalues: createSignal (val)
    local v1, u3 = createSignal(false)
    local v2, u7 = createSignal(nil)

    return {
        getIsOpen = v1,
        getContext = v2,
        open = function(a1) -- Line: 30; upvalues: u7 (val), u3 (val)
            u7(a1)
            u3(true)
        end,
        close = function() -- Line: 35; upvalues: u3 (val)
            u3(false)
        end,
    }
end