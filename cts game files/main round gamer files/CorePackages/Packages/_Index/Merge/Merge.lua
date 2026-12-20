-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge
-- Decompile time: 0.63 ms

local Parent = script.Parent
local Object = require(Parent.LuauPolyfill).Object
local v1 = {}

Object.assign(v1, (require(script["merge-resolvers"])))
Object.assign(v1, (require(script["typedefs-mergers"])))
Object.assign(v1, (require(script.extensions)))

return v1