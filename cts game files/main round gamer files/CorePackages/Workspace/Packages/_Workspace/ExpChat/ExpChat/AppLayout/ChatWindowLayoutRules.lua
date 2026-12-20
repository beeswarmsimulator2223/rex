-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppLayout.ChatWindowLayoutRules
-- Decompile time: 7.16 ms

local VRService = game:GetService("VRService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local ChatLayoutOffsetsChanged = require(ExpChat.Actions.ChatLayoutOffsetsChanged)
local FIntExpChatRightShiftUnibarOffset = require(ExpChat.Flags.FIntExpChatRightShiftUnibarOffset)
local FIntExpChatRightShiftRobloxIconOffset = require(ExpChat.Flags.FIntExpChatRightShiftRobloxIconOffset)
local Flags = ExpChat.Flags
local FFlagExpChatWindowLayoutRules = require(Flags.FFlagExpChatWindowLayoutRules)
local FFlagExpChatPortraitWidth60IxpEnabled = require(Flags.FFlagExpChatPortraitWidth60IxpEnabled)
local FFlagExpChatPortraitWidth92IxpEnabled = require(Flags.FFlagExpChatPortraitWidth92IxpEnabled)
local FFlagExpChatPortraitWidthLogExposure = require(Flags.FFlagExpChatPortraitWidthLogExposure)
local FFlagExpChatRightShiftRobloxIconIxpEnabled = require(Flags.FFlagExpChatRightShiftRobloxIconIxpEnabled)
local FFlagExpChatRightShiftUnibarIxpEnabled = require(Flags.FFlagExpChatRightShiftUnibarIxpEnabled)
local FFlagExpChatRightShiftLogExposure = require(Flags.FFlagExpChatRightShiftLogExposure)
local logChatWindowLayoutExposure = require(script.Parent.logChatWindowLayoutExposure)

local function isMobilePlatform(a1) -- Line: 62; upvalues: VRService (val)
    local v1 = true

    if a1 ~= Enum.Platform.IOS then
        v1 = a1 == Enum.Platform.Android
    end

    return v1 and not VRService.VREnabled
end

local v1 = {
    WidthScale = 1,
    HeightScale = 1,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Top,
}
local v2 = {
    orientation = "Portrait",
    displaySize = Enum.DisplaySize.Small,
    platform = isMobilePlatform,
    developer = v1,
}
local v3 = {
    orientation = "Landscape",
    displaySize = Enum.DisplaySize.Small,
    platform = isMobilePlatform,
    developer = v1,
}
local u69 = game:DefineFastString("ExpChatPortraitWidthIxpLayer", "User.Communication.ChatOpenedInPortrait.HasChatAccess.UserId")
local u75 = game:DefineFastString("ExpChatRightShiftIxpLayer", "User.Communication.ChatOpenedInLandscape.HasChatAccess.UserId")

local function logPortraitWidthExposure()
    -- Line: 97
    -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatPortraitWidthLogExposure (val)
    -- upvalues: logChatWindowLayoutExposure (val), u69 (val)
    if FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidthLogExposure then
        logChatWindowLayoutExposure(u69)
    end
end

local function logRightShiftExposure()
    -- Line: 103
    -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatRightShiftLogExposure (val)
    -- upvalues: logChatWindowLayoutExposure (val), u75 (val)
    if FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftLogExposure then
        logChatWindowLayoutExposure(u75)
    end
end

return {
    {
        name = "PortraitWidth92",
        match = v2,
        logExposure = logPortraitWidthExposure,
        isActive = function()
            -- Line: 116
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatPortraitWidth92IxpEnabled (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidth92IxpEnabled
        end,
        applyLayout = function(a1) -- Line: 119; upvalues: Config (val), ExpChatShared (val), ChatLayoutOffsetsChanged (val)
            Config.ChatWindowSize = UDim2.fromScale(0.92, Config.ChatWindowSize.Y.Scale)
            local v1 = math.floor(a1.viewportSizeInPoints.X * 0.07999999999999996 / 2)
            local store = ExpChatShared.context.store

            if store then
                store:dispatch(
                    (ChatLayoutOffsetsChanged({HorizontalOffset = v1}))
                )
            end
        end,
    },
    {
        name = "PortraitWidth60",
        match = v2,
        logExposure = logPortraitWidthExposure,
        isActive = function()
            -- Line: 134
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatPortraitWidth60IxpEnabled (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidth60IxpEnabled
        end,
        applyLayout = function() -- Line: 137; upvalues: Config (val)
            Config.ChatWindowSize = UDim2.fromScale(0.6, Config.ChatWindowSize.Y.Scale)
        end,
    },
    {
        name = "PortraitWidthControl",
        match = v2,
        logExposure = logPortraitWidthExposure,
        isActive = function()
            -- Line: 145
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatPortraitWidthLogExposure (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidthLogExposure
        end,
        applyLayout = function() -- Line: 148
        end,
    },
    {
        name = "RightShiftUnibar",
        match = v3,
        logExposure = logRightShiftExposure,
        isActive = function()
            -- Line: 154
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatRightShiftUnibarIxpEnabled (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftUnibarIxpEnabled
        end,
        applyLayout = function()
            -- Line: 157
            -- upvalues: ExpChatShared (val), ChatLayoutOffsetsChanged (val), FIntExpChatRightShiftUnibarOffset (val)
            local store = ExpChatShared.context.store

            if store then
                store:dispatch(
                    (ChatLayoutOffsetsChanged({HorizontalOffset = FIntExpChatRightShiftUnibarOffset}))
                )
            end
        end,
    },
    {
        name = "RightShiftRobloxIcon",
        match = v3,
        logExposure = logRightShiftExposure,
        isActive = function()
            -- Line: 168
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatRightShiftRobloxIconIxpEnabled (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftRobloxIconIxpEnabled
        end,
        applyLayout = function()
            -- Line: 171
            -- upvalues: ExpChatShared (val), ChatLayoutOffsetsChanged (val)
            -- upvalues: FIntExpChatRightShiftRobloxIconOffset (val)
            local store = ExpChatShared.context.store

            if store then
                store:dispatch(
                    (ChatLayoutOffsetsChanged({HorizontalOffset = FIntExpChatRightShiftRobloxIconOffset}))
                )
            end
        end,
    },
    {
        name = "RightShiftControl",
        match = v3,
        logExposure = logRightShiftExposure,
        isActive = function()
            -- Line: 182
            -- upvalues: FFlagExpChatWindowLayoutRules (val), FFlagExpChatRightShiftLogExposure (val)
            return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftLogExposure
        end,
        applyLayout = function() -- Line: 185
        end,
    },
}