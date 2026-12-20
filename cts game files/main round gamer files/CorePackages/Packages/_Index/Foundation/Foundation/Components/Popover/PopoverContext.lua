-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.PopoverContext
-- Decompile time: 1.38 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Logger = require(Foundation.Utility.Logger)
local React = require(Parent.React)

require(Foundation.Utility.Plugin.StudioUri)
require(Foundation.Components.Types)

return React.createContext({
    isOpen = false,
    testId = "",
    setAnchor = function(a1) -- Line: 13; upvalues: Logger (val)
        Logger:warning("No PopoverProvider found for Popover")
    end,
    setAnchorUri = function(a1) -- Line: 17; upvalues: Logger (val)
        Logger:warning("No PopoverProvider found for Popover")
    end,
})