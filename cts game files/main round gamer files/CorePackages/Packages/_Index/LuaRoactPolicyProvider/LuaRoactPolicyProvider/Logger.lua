-- Script path: game:GetService("CorePackages").Packages._Index.LuaRoactPolicyProvider.LuaRoactPolicyProvider.Logger
-- Decompile time: 0.72 ms

local Parent_2 = script.Parent.Parent
local Lumberyak = require(Parent_2.Lumberyak)

if game:DefineFastFlag("RoactPolicyLoggerName", false) then
    return (Lumberyak.Logger.new(nil, "LuaRoactPolicyProvider"))
end

return (Lumberyak.Logger.new())