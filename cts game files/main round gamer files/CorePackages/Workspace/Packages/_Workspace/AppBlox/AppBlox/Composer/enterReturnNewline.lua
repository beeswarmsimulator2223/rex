-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.Composer.enterReturnNewline
-- Decompile time: 5.37 ms

local UserInputService = game:GetService("UserInputService")
local v1 = {}

local function defaultIsKeyDown(a1) -- Line: 8; upvalues: UserInputService (val)
    return UserInputService:IsKeyDown(a1)
end

function v1.isPlainReturnHeld(a1) -- Line: 13; upvalues: defaultIsKeyDown (val); types: a1: function?
    local v1 = if a1 == nil then defaultIsKeyDown else a1

    if not v1(Enum.KeyCode.LeftShift) and not v1(Enum.KeyCode.RightShift) then
        return v1(Enum.KeyCode.Return) or v1(Enum.KeyCode.KeypadEnter)
    end

    return false
end

function v1.findInsertedNewline(a1, a2, a3) -- Line: 25; types: a1: string, a2: string, a3: number?
    local v1

    if #a2 ~= #a1 + 1 then
        return nil
    end

    local function removingAt(a1_2) -- Line: 29; upvalues: a2 (val), a1 (val); types: a1_2: number
        local v1 = false

        if string.sub(a2, a1_2, a1_2) == "\n" then
            v1 = (string.sub(a2, 1, a1_2 - 1)) .. string.sub(a2, a1_2 + 1) == a1
        end

        return v1
    end

    if a3 ~= nil and a3 > 1 then
        local v2 = a3 - 1
        v1 = false

        if string.sub(a2, v2, v2) == "\n" then
            v1 = (string.sub(a2, 1, v2 - 1)) .. string.sub(a2, v2 + 1) == a1
        end

        if v1 then
            return a3 - 1
        end
    end

    v1 = 1

    while v1 <= #a1 do
        if (string.byte(a1, v1)) ~= string.byte(a2, v1) then
            break
        end

        v1 = v1 + 1
    end

    if string.sub(a2, v1, v1) ~= "\n"
        or (string.sub(a2, v1 + 1)) ~= string.sub(a1, v1) then
        return nil
    end

    return v1
end

return v1