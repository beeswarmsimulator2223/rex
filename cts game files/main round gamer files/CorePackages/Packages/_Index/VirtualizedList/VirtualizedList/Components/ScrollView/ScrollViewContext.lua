-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollViewContext
-- Decompile time: 0.82 ms

local Parent = script.Parent.Parent.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object
local v1 = {}
local v2 = (require(Parent.React)).createContext(nil)

if _G.__DEV__ then
    v2.displayName = "ScrollViewContext"
end

v1.default = v2
v1.HORIZONTAL = Object.freeze({horizontal = true})
v1.VERTICAL = Object.freeze({horizontal = false})

return v1