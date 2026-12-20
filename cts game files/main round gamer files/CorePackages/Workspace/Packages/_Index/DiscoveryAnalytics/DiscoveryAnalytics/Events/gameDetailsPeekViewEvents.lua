-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.gameDetailsPeekViewEvents
-- Decompile time: 1.61 ms

local Players = game:GetService("Players")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local ArgCheck = require(Parent.ArgCheck)
local FFlagLuaAppEdpBottomSheetPeekViewEvents = (require(Parent.SharedFlags)).FFlagLuaAppEdpBottomSheetPeekViewEvents

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 8
    -- upvalues: ArgCheck (val), FFlagLuaAppEdpBottomSheetPeekViewEvents (val), Players (val), LocalizationService (val)
    -- types: a6: string?
    ArgCheck.isType(a2, "string", "eventName")
    ArgCheck.isType(a3, "string", "universeId")
    ArgCheck.isType(a4, "string", "source")
    ArgCheck.isType(a5, "number", "index")

    if FFlagLuaAppEdpBottomSheetPeekViewEvents and a6 ~= nil then
        ArgCheck.isType(a6, "string", "surface")
    end

    if Players.LocalPlayer then
        a1:setRBXEventStream(
            "GameDetailsPeekView",
            a2,
            {
                uid = tostring(Players.LocalPlayer.UserId),
                locale = LocalizationService.RobloxLocaleId,
                universeId = a3,
                source = a4,
                index = a5,
                surface = if not FFlagLuaAppEdpBottomSheetPeekViewEvents then nil else a6,
            }
        )
    end
end