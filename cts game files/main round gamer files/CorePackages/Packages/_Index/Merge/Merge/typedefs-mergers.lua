-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]
-- Decompile time: 1.22 ms

local Parent_2 = script.Parent.Parent
local Object = require(Parent_2.LuauPolyfill).Object
local v1 = {}

Object.assign(v1, (require(script.arguments)))
Object.assign(v1, (require(script.directives)))
Object.assign(v1, (require(script["enum-values"])))
Object.assign(v1, (require(script.enum)))
Object.assign(v1, (require(script.fields)))
Object.assign(v1, (require(script["input-type"])))
Object.assign(v1, (require(script.interface)))
Object.assign(v1, (require(script["merge-named-type-array"])))
Object.assign(v1, (require(script["merge-nodes"])))
Object.assign(v1, (require(script["merge-typedefs"])))
Object.assign(v1, (require(script.scalar)))
Object.assign(v1, (require(script.type)))
Object.assign(v1, (require(script.union)))
Object.assign(v1, (require(script.utils)))

return v1