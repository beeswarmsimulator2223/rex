-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.core
-- Decompile time: 1.00 ms

local v1 = {}
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Object = require(Parent.LuauPolyfill).Object
local invariant_3 = (require(Parent_2.jsutils.invariant)).invariant
local DEV = require(Parent_2.utilities).DEV

invariant_3(typeof(DEV) == "boolean", (tostring(DEV)))

v1.empty = require(script.empty).empty
v1.from = require(script.from).from
v1.split = require(script.split).split
v1.concat = require(script.concat).concat
v1.execute = require(script.execute).execute
v1.ApolloLink = require(script.ApolloLink).ApolloLink

Object.assign(v1, (require(script.types)))

return v1