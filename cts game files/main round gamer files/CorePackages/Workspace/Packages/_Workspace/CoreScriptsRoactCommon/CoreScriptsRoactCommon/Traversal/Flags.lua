-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.Flags
-- Decompile time: 0.80 ms

local v1 = game:DefineFastFlag("UseLocalTraversalHistory699v1", false)
local v2 = game:DefineFastFlag("UseTeleportTraversalHistory699v1", false)
local v3 = v1 or v2

return {
    FFlagAddTraversalBackButton = game:DefineFastFlag("AddTraversalBackButton699v1", false) and v3,
    FFlagAddTraversalBackButtonAnimation = game:DefineFastFlag("AddTraversalBackButtonAnimation699v1", false) and v3,
    FFlagAddTraversalHistory = game:DefineFastFlag("AddTraversalHistory699v1", false) and v3,
    FFlagUseLocalTraversalHistory = v1,
    FFlagUseTeleportTraversalHistory = v2,
    FIntMaximumTraversalHistoryItemsFetch = game:DefineFastInt("MaximumTraversalHistoryItemsFetch", 20),
    FFlagTraversalExpPagePaddingFixes = game:DefineFastFlag("TraversalExpPagePaddingFixes709", false),
}