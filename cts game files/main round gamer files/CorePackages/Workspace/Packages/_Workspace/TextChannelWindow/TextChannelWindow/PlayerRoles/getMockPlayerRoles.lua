-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.PlayerRoles.getMockPlayerRoles
-- Decompile time: 2.97 ms

require(script.Parent.IdentityRoleTypes)

local u5 = {}
local v1 = {
    {displayText = "Staff", color = Color3.fromHex("F5CD30")},
    {displayText = "Fireman", color = Color3.fromHex("C4281C")},
}
local v2 = {{displayText = "VIP", color = Color3.fromHex("0D69AC")}}
local v3 = {
    {displayText = "Ultimate Monsters", color = Color3.fromHex("393B3D")},
    {displayText = "Shadow Ninja yolos", color = Color3.fromHex("393B3D")},
}
local v4 = {
    {displayText = "VIP", color = Color3.fromHex("0D69AC")},
    {displayText = "CCCCCCCCCCCCCCCC", color = Color3.fromHex("4B974B")},
}
u5[1] = v1
u5[2] = v2
u5[3] = v3
u5[4] = v4

return function(a1) -- Line: 33; upvalues: u5 (val); types: a1: userdata
    local TextSource = a1.TextSource

    if TextSource == nil then
        return {}
    end

    return u5[TextSource.UserId % #u5 + 1]
end