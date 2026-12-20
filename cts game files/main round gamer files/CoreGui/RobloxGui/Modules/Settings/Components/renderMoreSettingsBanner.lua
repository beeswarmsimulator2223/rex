-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.renderMoreSettingsBanner
-- Decompile time: 2.33 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local Parent_2 = script.Parent.Parent
local InExperienceMenuReact = require(Parent_2.InExperienceMenuReact)
local MoreSettingsBanner = require(script.Parent.MoreSettingsBanner)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal

return function(a1)
    -- Line: 21
    -- upvalues: isPioneerLaunch (val), Create (val), SettingsShowSignal (val), ReactRoblox (val), React (val)
    -- upvalues: InExperienceMenuReact (val), MoreSettingsBanner (val)
    -- types: a1: table
    local isPioneerLaunch_2 = a1.isPioneerLaunch or isPioneerLaunch

    if not isPioneerLaunch_2() then
        return nil
    end

    local u19 = Create("Frame")({
        Name = "MoreSettingsBannerWrapper",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.layoutOrder,
        Parent = a1.parent,
    })
    local u20 = nil

    SettingsShowSignal:connect(function(a1_2)
        -- Line: 37
        -- upvalues: u20 (ref), u19 (val), a1 (val), ReactRoblox (upval), React (upval), InExperienceMenuReact (upval)
        -- upvalues: MoreSettingsBanner (upval)
        if a1_2 then
            u19.Parent = a1.parent
            u20 = ReactRoblox.createRoot(u19)

            u20:render(
                (React.createElement(
                    InExperienceMenuReact,
                    nil,
                    {MoreSettingsBanner = React.createElement(MoreSettingsBanner)}
                ))
            )

            return
        end

        if u20 then
            u20:unmount()

            u20 = nil
            u19.Parent = nil
        end
    end)

    return u19
end