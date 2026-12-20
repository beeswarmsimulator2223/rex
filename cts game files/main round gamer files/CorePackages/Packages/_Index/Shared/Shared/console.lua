-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.console
-- Decompile time: 0.68 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.LuauPolyfill).console
local consoleWithStackDev = require(Parent_2.consoleWithStackDev)

if ReactGlobals.__DEV__ then
    return (setmetatable(
        {warn = consoleWithStackDev.warn, error = consoleWithStackDev.error},
        {__index = console}
    ))
end

return console