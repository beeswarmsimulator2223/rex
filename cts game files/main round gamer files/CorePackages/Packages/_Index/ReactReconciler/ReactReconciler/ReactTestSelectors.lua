-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactTestSelectors
-- Decompile time: 1.06 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.LuauPolyfill)

local supportsTestSelectors = require(script.Parent.ReactFiberHostConfig).supportsTestSelectors
local v1 = {}
local u13 = {}

function v1.onCommitRoot() -- Line: 512; upvalues: supportsTestSelectors (val), u13 (val)
    if supportsTestSelectors then
        for i, j in u13 do
            j()
        end
    end
end

return v1