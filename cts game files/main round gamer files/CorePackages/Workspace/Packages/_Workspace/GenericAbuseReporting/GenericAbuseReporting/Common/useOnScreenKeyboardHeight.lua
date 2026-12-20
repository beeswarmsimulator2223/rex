-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.useOnScreenKeyboardHeight
-- Decompile time: 2.98 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local React = require(Parent.React)
local FFlagAbuseReportCenteredDialogs = require(GenericAbuseReporting.Flags.FFlagAbuseReportCenteredDialogs)
local UserInputService = game:GetService("UserInputService")

return function(a1)
    -- Line: 16
    -- upvalues: React (val), FFlagAbuseReportCenteredDialogs (val), UserInputService (val)
    -- types: a1: boolean?
    local v1, u5 = React.useState(false)
    local v2, u10 = React.useState(0)
    local v3, u15 = React.useState(0)
    local v4 = {a1}

    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: FFlagAbuseReportCenteredDialogs (upval), a1 (val), u5 (val), u10 (val), u15 (val)
            -- upvalues: UserInputService (upval)
            if FFlagAbuseReportCenteredDialogs and a1 == false then
                u5(false)
                u10(0)
                u15(0)

                return nil
            end

            local function updateKeyboardState()
                -- Line: 29
                -- upvalues: UserInputService (upval), u5 (upval), u10 (upval), u15 (upval)
                local OnScreenKeyboardVisible = UserInputService.OnScreenKeyboardVisible
                local Y = UserInputService.OnScreenKeyboardSize.Y
                local Y_2 = UserInputService.OnScreenKeyboardPosition.Y

                u5(OnScreenKeyboardVisible)
                u10(if not OnScreenKeyboardVisible then 0 else Y)
                u15(if not OnScreenKeyboardVisible then 0 else Y_2)
            end

            local OnScreenKeyboardVisible = UserInputService.OnScreenKeyboardVisible
            local Y = UserInputService.OnScreenKeyboardSize.Y
            local Y_2 = UserInputService.OnScreenKeyboardPosition.Y

            u5(OnScreenKeyboardVisible)
            u10(if not OnScreenKeyboardVisible then 0 else Y)
            u15(if not OnScreenKeyboardVisible then 0 else Y_2)

            local u48 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(updateKeyboardState)
            local u57 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")):Connect(updateKeyboardState)
            local u66 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(updateKeyboardState)

            return function() -- Line: 47; upvalues: u48 (val), u57 (val), u66 (val)
                if u48 then
                    u48:Disconnect()
                end

                if u57 then
                    u57:Disconnect()
                end

                if u66 then
                    u66:Disconnect()
                end
            end
        end,
        v4
    )

    return {isKeyboardShowing = v1, onScreenKeyboardHeight = v2, keyboardPositionY = v3}
end