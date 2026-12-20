-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCodeFromMatrix.DisplayQRCodeFromMatrixStories
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("QRCodeDisplay").Parent
local DisplayQRCodeFromMatrix = require(script.Parent.DisplayQRCodeFromMatrix)
local React = require(Parent.React)
local QRCode = require(Parent.QRCode)

return {
    SimpleMatrix = function() -- Line: 9; upvalues: React (val), DisplayQRCodeFromMatrix (val)
        return React.createElement(
            DisplayQRCodeFromMatrix,
            {sideLength = 100, qrCodeMatrix = {{1, 0}, {1, 0}}}
        )
    end,
    ComplexMatrix = function() -- Line: 16; upvalues: QRCode (val), React (val), DisplayQRCodeFromMatrix (val)
        local v1
        _, v1 = QRCode.qrcode("https://www.bbc.com/news", 4)

        return React.createElement(
            DisplayQRCodeFromMatrix,
            {sideLength = 200, qrCodeMatrix = v1}
        )
    end,
    SuperComplexMatrix = function() -- Line: 24; upvalues: QRCode (val), React (val), DisplayQRCodeFromMatrix (val)
        local v1
        _, v1 = QRCode.qrcode("https://ro.blox.com/Ebh5?pid=share&is_retargeting=true&af_dp=roblox%3A%2F%2Fnavigation%2Fshare_links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite&af_web_dp=https%3A%2F%2Fwww.roblox.com%2Fshare-links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite", 2)

        return React.createElement(
            DisplayQRCodeFromMatrix,
            {sideLength = 400, qrCodeMatrix = v1}
        )
    end,
    CustomisedMatrix = function() -- Line: 35; upvalues: QRCode (val), React (val), DisplayQRCodeFromMatrix (val)
        local v1
        _, v1 = QRCode.qrcode("https://ro.blox.com/Ebh5?pid=share&is_retargeting=true&af_dp=roblox%3A%2F%2Fnavigation%2Fshare_links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite&af_web_dp=https%3A%2F%2Fwww.roblox.com%2Fshare-links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite", 4)

        return React.createElement(
            DisplayQRCodeFromMatrix,
            {
                sideLength = 200,
                qrCodeMatrix = v1,
                pixelColor3 = Color3.new(1, 0, 1),
                backgroundColor3 = Color3.new(0, 1, 0),
            }
        )
    end,
    ReallySmallSideLength = function() -- Line: 48; upvalues: QRCode (val), React (val), DisplayQRCodeFromMatrix (val)
        local v1
        _, v1 = QRCode.qrcode("https://ro.blox.com/Ebh5?pid=share&is_retargeting=true&af_dp=roblox%3A%2F%2Fnavigation%2Fshare_links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite&af_web_dp=https%3A%2F%2Fwww.roblox.com%2Fshare-links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite", 4)

        return React.createElement(
            DisplayQRCodeFromMatrix,
            {sideLength = 1, qrCodeMatrix = v1}
        )
    end,
}