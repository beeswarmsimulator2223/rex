-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCode.useQRCode
-- Decompile time: 1.14 ms

local QRCodeDisplay = script:FindFirstAncestor("QRCodeDisplay")
local Parent = QRCodeDisplay.Parent
local React = require(Parent.React)
local QRCode = require(Parent.QRCode)
local ecToNumber = require(script.Parent.ecToNumber)

require(QRCodeDisplay.Common.ECLevels)

return function(a1) -- Line: 8; upvalues: React (val), QRCode (val), ecToNumber (val); types: a1: table
    return React.useMemo(
        function() -- Line: 9; upvalues: QRCode (upval), a1 (val), ecToNumber (upval)
            local v1
            _, v1 = QRCode.qrcode(a1.toEncode, ecToNumber(a1.ecLevel))

            return v1
        end,
        {a1.toEncode, a1.ecLevel}
    )
end