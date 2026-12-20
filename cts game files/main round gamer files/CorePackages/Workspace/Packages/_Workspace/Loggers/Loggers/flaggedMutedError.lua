-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Loggers.Loggers.flaggedMutedError
-- Decompile time: 1.56 ms

local mutedError = require(script.Parent.mutedError)
game:DefineFastString("SuppressMutedErrorKeys", "")

local function getFStringSuppressMutedErrorKeys() -- Line: 32
    return game:GetFastString("SuppressMutedErrorKeys")
end

local u12 = ""
local u13 = {}

local function shouldSuppressMutedError(a1) -- Line: 39; upvalues: u12 (ref), u13 (ref); types: a1: string
    local FastString = game:GetFastString("SuppressMutedErrorKeys")

    if FastString ~= u12 then
        u12 = FastString
        u13 = {}

        for i, j in (FastString:split(",")) do
            u13[j] = true
        end
    end

    return u13[a1] or false
end

return function(a1, a2, a3)
    -- Line: 53
    -- upvalues: shouldSuppressMutedError (val), mutedError (val)
    -- types: a1: string, a2: string
    if not shouldSuppressMutedError(a1) then
        mutedError(a2, a3)
    end
end