-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.renderSettingsDivider
-- Decompile time: 3.10 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local Parent_2 = script.Parent.Parent
local InExperienceMenuReact = require(Parent_2.InExperienceMenuReact)
local Create = (require(CorePackages.Workspace.Packages.AppCommonLib)).Create
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal
local View = Foundation.View
local Divider = Foundation.Divider
local DividerOrientation = Foundation.Enums.DividerOrientation
local useTokens = Foundation.Hooks.useTokens

local function DividerContainer()
    -- Line: 23
    -- upvalues: useTokens (val), React (val), View (val), Divider (val), DividerOrientation (val)
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "auto-xy",
            padding = {
                left = UDim.new(0, 10),
                top = UDim.new(0, v1.Padding.XSmall),
                bottom = UDim.new(0, v1.Padding.Large),
            },
        },
        {
            Divider = React.createElement(
                Divider,
                {orientation = DividerOrientation.Horizontal}
            ),
        }
    )
end

return function(a1)
    -- Line: 39
    -- upvalues: Create (val), SettingsShowSignal (val), ReactRoblox (val), React (val), InExperienceMenuReact (val)
    -- upvalues: DividerContainer (val)
    -- types: a1: table
    local u12 = Create("Frame")({
        Name = "DividerWrapper",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.layoutOrder,
        Parent = a1.parent,
    })
    local u13 = nil

    SettingsShowSignal:connect(function(a1_2)
        -- Line: 50
        -- upvalues: u13 (ref), u12 (val), a1 (val), ReactRoblox (upval), React (upval), InExperienceMenuReact (upval)
        -- upvalues: DividerContainer (upval)
        if a1_2 then
            u12.Parent = a1.parent
            u13 = ReactRoblox.createRoot(u12)

            u13:render(
                (React.createElement(
                    InExperienceMenuReact,
                    nil,
                    {DividerContainer = React.createElement(DividerContainer)}
                ))
            )

            return
        end

        if u13 then
            u13:unmount()

            u13 = nil
            u12.Parent = nil
        end
    end)

    return u12
end