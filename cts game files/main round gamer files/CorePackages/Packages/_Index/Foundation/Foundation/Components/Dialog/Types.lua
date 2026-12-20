-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.Types
-- Decompile time: 0.42 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Constants = require(Foundation.Constants)

require(Foundation.Enums.DialogSize)
require(Foundation.Enums.OnCloseCallbackReason)

return {
    nonSelectable = Constants.MODAL.DISABLE_SELECTION,
    isolatedSelectionGroup = Constants.MODAL.TRAP_FOCUS,
}