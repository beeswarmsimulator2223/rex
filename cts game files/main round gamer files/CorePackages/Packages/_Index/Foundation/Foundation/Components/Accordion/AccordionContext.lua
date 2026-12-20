-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Accordion.AccordionContext
-- Decompile time: 0.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
return (require(Foundation.Parent.React)).createContext({
    isContained = false,
    testId = "",
    itemSize = (require(Foundation.Enums.InputSize)).Medium,
    chevronPosition = (require(Foundation.Enums.InputPlacement)).End,
})