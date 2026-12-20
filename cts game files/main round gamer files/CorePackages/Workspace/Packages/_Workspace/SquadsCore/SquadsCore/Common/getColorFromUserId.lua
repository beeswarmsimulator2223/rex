-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Common.getColorFromUserId
-- Decompile time: 1.27 ms

local u0 = {}
u0[1] = (Color3.fromRGB(245, 190, 240))
u0[2] = (Color3.fromRGB(192, 206, 251))
u0[3] = (Color3.fromRGB(145, 223, 188))
u0[4] = (Color3.fromRGB(63, 64, 70))
u0[5] = (Color3.fromRGB(250, 212, 106))

return function(a1) -- Line: 9; upvalues: u0 (val); types: a1: number
    return u0[a1 % #u0 + 1]
end