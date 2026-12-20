-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfView.SelfViewTooltipFTUX
-- Decompile time: 2.27 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

CoreGui:WaitForChild("RobloxGui")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Promise = require(CorePackages.Packages.Promise)

return function(a1)
    -- Line: 15
    -- upvalues: React (val), RobloxTranslator (val), CoreGui (val), TooltipOrientation (val), UserInputService (val)
    -- upvalues: Promise (val), withTooltip (val)
    local v1, u5 = React.useState(true)
    local fallbackText = a1.fallbackText

    pcall(function() -- Line: 19; upvalues: fallbackText (ref), RobloxTranslator (upval), a1 (val)
        fallbackText = RobloxTranslator:FormatByKey(a1.translationKey)
    end)

    local v2 = {textAlignment = Enum.TextXAlignment.Left, bodyText = fallbackText}
    local v3 = {
        DisplayOrder = 10,
        active = v1,
        guiTarget = CoreGui,
        preferredOrientation = TooltipOrientation.Left,
    }
    local u16 = nil

    local function v4() -- Line: 35; upvalues: u5 (val), u16 (ref)
        u5(false)

        if u16 then
            u16:Disconnect()

            u16 = nil
        end
    end

    u16 = UserInputService.InputBegan:Connect(function(a1) -- Line: 44; upvalues: u5 (val), u16 (ref)
        local UserInputType = a1.UserInputType

        if UserInputType == Enum.UserInputType.MouseButton1
            or UserInputType == Enum.UserInputType.Touch then
            u5(false)

            if u16 then
                u16:Disconnect()

                u16 = nil
            end
        end
    end)

    ;(Promise.delay(a1.tooltipLifetime)):andThen(function() -- Line: 50; upvalues: u5 (val), u16 (ref)
        u5(false)

        if u16 then
            u16:Disconnect()

            u16 = nil
        end
    end)

    return (withTooltip(
        v2,
        v3,
        function(a1) -- Line: 54; upvalues: React (upval)
            local function v1(a1_2) -- Line: 55; upvalues: a1 (val)
                a1(a1_2)
            end

            return React.createElement(
                "Frame",
                {
                    Visible = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    [React.Change.AbsoluteSize] = v1,
                    [React.Change.AbsolutePosition] = v1,
                }
            )
        end
    ))
end