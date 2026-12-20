-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Components.renderSettingsHeader
-- Decompile time: 4.00 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local Localization = require(CorePackages.Workspace.Packages.Localization)
local SettingReactView = require(CorePackages.Workspace.Packages.SettingReactView)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local Parent_2 = script.Parent.Parent
local InExperienceMenuReact = require(Parent_2.InExperienceMenuReact)
local Create = (require(CorePackages.Workspace.Packages.AppCommonLib)).Create
local useLocalization = Localization.Hooks.useLocalization
local HeaderText = SettingReactView.HeaderText
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function HeaderTextContainer(a1)
    -- Line: 26
    -- upvalues: useLocalization (val), useTokens (val), React (val), View (val), HeaderText (val)
    return React.createElement(
        View,
        {
            tag = "auto-xy",
            padding = {
                left = UDim.new(0, 10),
                bottom = UDim.new(0, (useTokens()).Padding.Small),
            },
        },
        {
            Text = React.createElement(
                HeaderText,
                {text = (useLocalization({headerText = a1.text})).headerText}
            ),
        }
    )
end

return function(a1)
    -- Line: 44
    -- upvalues: Create (val), SettingsShowSignal (val), ReactRoblox (val), React (val), InExperienceMenuReact (val)
    -- upvalues: HeaderTextContainer (val)
    -- types: a1: table
    local u12 = Create("Frame")({
        Name = "HeaderWrapper",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.layoutOrder,
        Parent = a1.parent,
    })
    local u13 = nil

    SettingsShowSignal:connect(function(a1_2)
        -- Line: 55
        -- upvalues: u13 (ref), u12 (val), a1 (val), ReactRoblox (upval), React (upval), InExperienceMenuReact (upval)
        -- upvalues: HeaderTextContainer (upval)
        if a1_2 then
            u12.Parent = a1.parent
            u13 = ReactRoblox.createRoot(u12)

            u13:render(
                (React.createElement(
                    InExperienceMenuReact,
                    nil,
                    {
                        HeaderTextContainer = React.createElement(
                            HeaderTextContainer,
                            {text = a1.headerText}
                        ),
                    }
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