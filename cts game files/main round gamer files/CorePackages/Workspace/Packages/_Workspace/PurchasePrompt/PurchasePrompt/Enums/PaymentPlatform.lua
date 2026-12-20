-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Enums.PaymentPlatform
-- Decompile time: 0.84 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local enumerate = (require(Parent.PurchasePromptDeps)).enumerate
local addRawValueMethodToEnum = require(PurchasePrompt.Utils.addRawValueMethodToEnum)
local v1 = {
    None = "None",
    Apple = "Apple",
    Google = "Google",
    Amazon = "Amazon",
    Xbox = "Xbox",
    UWP = "UWP",
    Midas = "Midas",
    Web = "Web",
    Maquettes = "Maquettes",
    Palisades = "Palisades",
    Microsoft = "Microsoft",
    MilkyWay = "MilkyWay",
    Pioneer = "Pioneer",
}
local v2 = enumerate(script.Name, v1)

addRawValueMethodToEnum(v2, v1)

return v2