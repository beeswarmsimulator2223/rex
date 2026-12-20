-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Sheet.Types
-- Decompile time: 0.55 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Constants = require(Foundation.Constants)

require(Foundation.Enums.DialogSize)
require(Parent.React)

return {
    nonSelectable = Constants.MODAL.DISABLE_SELECTION,
    isolatedSelectionGroup = Constants.MODAL.TRAP_FOCUS,
}