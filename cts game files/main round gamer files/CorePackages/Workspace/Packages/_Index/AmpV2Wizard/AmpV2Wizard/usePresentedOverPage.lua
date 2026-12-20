-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.usePresentedOverPage
-- Decompile time: 1.00 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local React = require(Parent.React)

require(AmpV2Wizard.ComponentRegistry)
require(AmpV2Wizard.Types)

return function(a1, a2, a3) -- Line: 28; upvalues: React (val); types: a3: boolean
    local v1 = React.useRef(nil)

    if a1 ~= nil and a2 ~= nil then
        if a1.behavior ~= nil and a1.behavior.presentsOverPrevious == true then
            return v1.current
        end

        v1.current = if not a3 then nil else {node = a1, component = a2}

        return nil
    end

    return nil
end