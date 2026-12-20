-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCode.DisplayQRCode
-- Decompile time: 0.59 ms

local QRCodeDisplay = script:FindFirstAncestor("QRCodeDisplay")
local Parent = QRCodeDisplay.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local DisplayQRCodeFromMatrix = require(script.Parent.Parent.DisplayQRCodeFromMatrix.DisplayQRCodeFromMatrix)

require(QRCodeDisplay.Common.ECLevels)

local useQRCode = require(script.Parent.useQRCode)

return function(a1)
    -- Line: 21
    -- upvalues: useQRCode (val), React (val), DisplayQRCodeFromMatrix (val), Dash (val)
    -- types: a1: table
    return React.createElement(
        DisplayQRCodeFromMatrix,
        Dash.join(
            a1,
            {qrCodeMatrix = useQRCode(a1)}
        )
    )
end