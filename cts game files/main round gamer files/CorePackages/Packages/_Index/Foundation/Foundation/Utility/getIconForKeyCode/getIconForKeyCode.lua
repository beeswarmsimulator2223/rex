-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getIconForKeyCode.getIconForKeyCode
-- Decompile time: 0.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Enums.InputPlatform)

local KeyCodeIconMappings = require(script.Parent.KeyCodeIconMappings)

return function(a1, a2) -- Line: 19; upvalues: KeyCodeIconMappings (val)
    return KeyCodeIconMappings.getIconForKeyName(a1.Name, a2)
end