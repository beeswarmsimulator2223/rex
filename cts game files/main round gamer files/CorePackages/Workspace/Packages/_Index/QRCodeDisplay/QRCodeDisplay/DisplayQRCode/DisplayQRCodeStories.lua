-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.QRCodeDisplay.QRCodeDisplay.DisplayQRCode.DisplayQRCodeStories
-- Decompile time: 1.13 ms

local QRCodeDisplay = script:FindFirstAncestor("QRCodeDisplay")
local Parent = QRCodeDisplay.Parent
local DisplayQRCode = require(script.Parent.DisplayQRCode)
local React = require(Parent.React)
local ECLevels = require(QRCodeDisplay.Common.ECLevels)

return {
    SimpleMatrix = function() -- Line: 8; upvalues: React (val), DisplayQRCode (val), ECLevels (val)
        return React.createElement(
            DisplayQRCode,
            {
                sideLength = 100,
                toEncode = "https://www.bbc.com/news",
                ecLevel = ECLevels.EC_LEVEL_1,
            }
        )
    end,
    LoadingMatrix = function() -- Line: 16; upvalues: React (val), DisplayQRCode (val), ECLevels (val)
        return React.createElement(
            DisplayQRCode,
            {isLoading = true, sideLength = 200, toEncode = "", ecLevel = ECLevels.EC_LEVEL_1}
        )
    end,
    SuperComplexMatrix = function() -- Line: 25; upvalues: React (val), DisplayQRCode (val), ECLevels (val)
        return React.createElement(
            DisplayQRCode,
            {
                sideLength = 400,
                toEncode = "https://ro.blox.com/Ebh5?pid=share&is_retargeting=true&af_dp=roblox%3A%2F%2Fnavigation%2Fshare_links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite&af_web_dp=https%3A%2F%2Fwww.roblox.com%2Fshare-links%3Fcode%3D6e5de960f12ec44797d1d974c76605ff%26type%3DFriendInvite",
                ecLevel = ECLevels.EC_LEVEL_4,
            }
        )
    end,
}