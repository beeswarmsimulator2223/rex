-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Enums.PaymentPlatform
-- Decompile time: 0.89 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local addRawValueMethodToEnum = require(Parent_2.Utility.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Apple = "Apple",
    Google = "Google",
    Amazon = "Amazon",
    Xbox = "Xbox",
    UWP = "UWP",
    Web = "Web",
    Maquettes = "Maquettes",
    Palisades = "Palisades",
}
local v2 = require(Parent.enumerate)(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2