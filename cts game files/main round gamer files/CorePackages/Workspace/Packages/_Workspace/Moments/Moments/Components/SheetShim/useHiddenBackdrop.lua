-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SheetShim.useHiddenBackdrop
-- Decompile time: 1.35 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)

require(script.Parent.getSheetStructure)

return function(a1, a2) -- Line: 12; upvalues: React (val); types: a2: boolean
    local v1 = {a1, a2}
    React.useLayoutEffect(
        function() -- Line: 13; upvalues: a1 (val), a2 (val)
            local backdrop

            if (if a1 == nil then nil else if not a2 then nil else a1.backdrop) == nil then
                return nil
            end

            local UIGradient = Instance.new("UIGradient")
            UIGradient.Transparency = NumberSequence.new(1)
            UIGradient.Parent = backdrop

            return function() -- Line: 22; upvalues: UIGradient (val)
                UIGradient:Destroy()
            end
        end,
        v1
    )
end