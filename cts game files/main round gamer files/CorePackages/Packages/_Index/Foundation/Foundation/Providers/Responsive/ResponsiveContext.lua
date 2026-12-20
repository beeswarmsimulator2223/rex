-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Responsive.ResponsiveContext
-- Decompile time: 1.08 ms

local Foundation = script:FindFirstAncestor("Foundation")
return (require(Foundation.Parent.React)).createContext({
    config = {
        breakpoint = require(Foundation.Utility.Responsive.BreakpointConfig),
        grid = require(Foundation.Utility.Responsive.GridConfig),
    },
})