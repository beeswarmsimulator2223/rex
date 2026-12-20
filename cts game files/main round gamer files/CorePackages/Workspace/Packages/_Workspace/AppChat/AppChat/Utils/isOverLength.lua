-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.isOverLength
-- Decompile time: 0.81 ms

local AppChat = script:FindFirstAncestor("AppChat")
local countChars = require(AppChat.Utils.countChars)
local countUtf16Units = require(AppChat.Utils.countUtf16Units)

return function(a1, a2, a3)
    -- Line: 6
    -- upvalues: countUtf16Units (val), countChars (val)
    -- types: a1: string, a2: number, a3: number
    if #a1 <= math.min(a2, a3) then
        return false
    end

    local v1 = true

    if not (a3 < countUtf16Units(a1)) then
        v1 = a2 < countChars(a1)
    end

    return v1
end