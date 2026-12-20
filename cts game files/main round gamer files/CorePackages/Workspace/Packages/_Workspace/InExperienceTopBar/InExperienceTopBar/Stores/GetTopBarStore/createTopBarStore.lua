-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceTopBar.InExperienceTopBar.Stores.GetTopBarStore.createTopBarStore
-- Decompile time: 2.06 ms

local StarterGui = game:GetService("StarterGui")
local Parent = (script:FindFirstAncestor("InExperienceTopBar")).Parent
local createSignal = require(Parent.Signals).createSignal

return function() -- Line: 12; upvalues: createSignal (val), StarterGui (val)
    local u2, u3 = createSignal(true)
    StarterGui:RegisterSetCore(
        "TopbarEnabled",
        function(a1) -- Line: 15; upvalues: u3 (val)
            if type(a1) == "boolean" then
                u3(a1)
                return
            end

            error("SetCore TopbarEnabled argument must be a boolean", 2)
        end
    )

    StarterGui:RegisterGetCore(
        "TopbarEnabled",
        function() -- Line: 23; upvalues: u2 (val)
            return u2(false)
        end
    )

    return {getTopBarCoreGuiEnabled = u2}
end