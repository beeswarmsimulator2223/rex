-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.ChallengeError
-- Decompile time: 1.79 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local Parent = GenericChallenges.Parent
local ErrorKind = require(GenericChallenges.Types.ErrorKind)
local LuauPolyfill = require(Parent.LuauPolyfill)
local u13 = {}
u13.__index = u13

function u13.new(a1, a2) -- Line: 25; upvalues: u13 (val); types: a2: table?
    return (setmetatable(
        {kind = a1, data = a2},
        u13
    ))
end

function u13.match(a1) -- Line: 32; upvalues: LuauPolyfill (val), u13 (val)
    return LuauPolyfill.instanceof(a1, u13)
end

function u13.matchAbandoned(a1) -- Line: 36; upvalues: u13 (val), ErrorKind (val)
    return u13.match(a1) and a1.kind == ErrorKind.Abandoned
end

return u13