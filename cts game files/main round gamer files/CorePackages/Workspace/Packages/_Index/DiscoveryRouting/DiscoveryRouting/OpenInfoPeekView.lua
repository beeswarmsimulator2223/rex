-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryRouting.DiscoveryRouting.OpenInfoPeekView
-- Decompile time: 1.53 ms

local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local DeviceType = RobloxAppEnums.DeviceType
local getDeviceType = require(Parent.AppCommonLib).getDeviceType
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local FFlagUseSignalsForDeviceOrientation = SharedFlags.FFlagUseSignalsForDeviceOrientation
local GetDeviceOrientationStore = if not FFlagUseSignalsForDeviceOrientation then
    nil
else
    require(Parent.DeviceOrientationStore).GetDeviceOrientationStore

return function(a1, a2)
    -- Line: 18
    -- upvalues: FFlagUseSignalsForDeviceOrientation (val), GetDeviceOrientationStore (val), getDeviceType (val)
    -- upvalues: DeviceType (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val)
    -- types: a1: string, a2: string
    return function(a1_2)
        -- Line: 19
        -- upvalues: FFlagUseSignalsForDeviceOrientation (upval), GetDeviceOrientationStore (upval)
        -- upvalues: getDeviceType (upval), DeviceType (upval), AppPage (upval), a1 (val), a2 (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
        local DeviceOrientation = if not FFlagUseSignalsForDeviceOrientation then
            a1_2:getState().DeviceOrientation
        else
            GetDeviceOrientationStore(false).getDeviceOrientation(false)
        local v1 = getDeviceType(DeviceOrientation)

        if v1 ~= DeviceType.Phone and v1 ~= DeviceType.Tablet then
            return
        end

        local v2 = {name = AppPage.InfoPeekView, extraProps = {title = a1, body = a2}}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v2))
            return
        end

        a1_2:dispatch((NavigateDown(v2)))
    end
end