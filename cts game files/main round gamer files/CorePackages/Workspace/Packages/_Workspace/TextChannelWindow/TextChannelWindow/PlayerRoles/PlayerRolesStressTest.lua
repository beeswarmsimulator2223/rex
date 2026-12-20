-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.PlayerRoles.PlayerRolesStressTest
-- Decompile time: 4.95 ms

require(script.Parent.IdentityRoleTypes)

local u8 = string.rep("A", 40)
local u9 = {}
local v1 = {displayText = "VIP", color = Color3.fromHex("0D69AC")}
local v2 = {displayText = "CCCCCCCCCCCCCCCC", color = Color3.fromHex("4B974B")}
local v3 = {displayText = "Shadow Ninja yolos", color = Color3.fromHex("393B3D")}
local v4 = {displayText = "<b>Boss</b> & \"Co\"", color = Color3.fromHex("F5CD30")}
local v5 = {displayText = string.rep("W", 48), color = Color3.fromHex("C4281C")}
local v6 = {displayText = "管理员", color = Color3.fromHex("6E3CBE")}
local v7 = {displayText = "مشرف", color = Color3.fromHex("00A2FF")}
local v8 = {displayText = "🔥 On Fire 🔥", color = Color3.fromHex("FF8800")}
local v9 = {displayText = "X", color = Color3.fromHex("FFFFFF")}
local v10 = {displayText = "Night", color = Color3.fromHex("000000")}
local v11 = {displayText = "  padded  ", color = Color3.fromHex("808080")}
local v12 = {displayText = "Tab\tNew\nLine", color = Color3.fromHex("393B3D")}
local v13 = {displayText = "Модератор Р", color = Color3.fromHex("393B3D")}
u9[1] = v1
u9[2] = v2
u9[3] = v3
u9[4] = v4
u9[5] = v5
u9[6] = v6
u9[7] = v7
u9[8] = v8
u9[9] = v9
u9[10] = v10
u9[11] = v11
u9[12] = v12
u9[13] = v13
local u66 = {}
v2 = {displayText = "Ultimate Monsters", color = Color3.fromHex("393B3D")}
v3 = {displayText = "Shadow Ninja yolos", color = Color3.fromHex("393B3D")}
u66[1] = v2
u66[2] = v3

local function withName(a1, a2) -- Line: 44; types: a1: string, a2: string
    local v1 = string.match(a1, "^(<font[^>]*>)")

    if v1 then
        return (("%*%*:</font>"):format(v1, a2))
    end

    return (("%*:"):format(a2))
end

return {
    LONG_NAME = u8,
    formatPrefix = function(a1) -- Line: 52; upvalues: u8 (val); types: a1: string
        local v1 = string.match(a1, "^(<font[^>]*>)")

        if v1 then
            return (("%*%*:</font>"):format(v1, u8))
        end

        return (("%*:"):format(u8))
    end,
    getRoles = function() -- Line: 56; upvalues: u9 (val)
        return u9
    end,
    getReferenceRoles = function() -- Line: 60; upvalues: u66 (val)
        return u66
    end,
}