-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.useDialog
-- Decompile time: 0.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.DialogSize)

local DialogContext = require(script.Parent.DialogContext)

return function() -- Line: 23; upvalues: React (val), DialogContext (val)
    return React.useContext(DialogContext)
end