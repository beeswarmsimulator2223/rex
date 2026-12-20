-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Accordion.useAccordion
-- Decompile time: 0.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.InputPlacement)
require(Foundation.Enums.InputSize)
require(Foundation.Components.Types)

local AccordionContext = require(script.Parent.AccordionContext)

return function() -- Line: 26; upvalues: React (val), AccordionContext (val)
    return React.useContext(AccordionContext)
end