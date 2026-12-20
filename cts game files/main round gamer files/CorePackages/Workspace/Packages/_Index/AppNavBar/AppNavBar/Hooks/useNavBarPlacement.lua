-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppNavBar.AppNavBar.Hooks.useNavBarPlacement
-- Decompile time: 2.09 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local useDeviceOrientation = (require(Parent.RobloxAppHooks)).useDeviceOrientation
local DeviceOrientationMode = (require(Parent.RobloxAppEnums)).DeviceOrientationMode
local UserInputService = require(Parent.MockableProxyServices).UserInputService
local Placement = require(Parent_2.Enum.Placement)
local Mocks = require(Parent_2.Mocks)

return function()
    -- Line: 17
    -- upvalues: useDeviceOrientation (val), DeviceOrientationMode (val), React (val), UserInputService (val)
    -- upvalues: Mocks (val), Placement (val)
    local v1 = useDeviceOrientation() == DeviceOrientationMode.Portrait
    local v2, u11 = React.useState(UserInputService.TouchEnabled)

    React.useEffect(
        function() -- Line: 22; upvalues: u11 (val), UserInputService (upval)
            u11(UserInputService.TouchEnabled)

            local u12 = (UserInputService:GetPropertyChangedSignal("TouchEnabled")):Connect(function()
                -- Line: 24
                -- upvalues: u11 (upval), UserInputService (upval)
                u11(UserInputService.TouchEnabled)
            end)

            return function() -- Line: 27; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        {}
    )

    if Mocks.navBarPlacement ~= nil then
        return Mocks.navBarPlacement
    end

    if v2 and v1 then
        return Placement.Bottom
    end

    return Placement.Left
end