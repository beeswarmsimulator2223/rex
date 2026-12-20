-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PlayerMoreButton
-- Decompile time: 2.02 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local withStyle = UIBlox.Core.Style.withStyle
local Parent = script.Parent.Parent
local FFlagLuaMenuPerfImprovements = require(Parent.Flags.FFlagLuaMenuPerfImprovements)
local Assets = require(Parent.Resources.Assets)
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local v1 = Roact.PureComponent:extend("MoreButton")
local strictInterface = t.strictInterface
local v2 = {onActivated = t.callback, LayoutOrder = t.integer}
v2.userId = FFlagLuaMenuPerfImprovements and t.number or nil
v1.validateProps = strictInterface(v2)

function v1.init(a1) -- Line: 25; upvalues: FFlagLuaMenuPerfImprovements (val)
    if FFlagLuaMenuPerfImprovements then
        function a1.onActivated() -- Line: 27; upvalues: a1 (val)
            a1.props.onActivated(a1.props.userId)
        end
    end
end

function v1.render(a1)
    -- Line: 33
    -- upvalues: withStyle (val), FFlagLuaMenuPerfImprovements (val), Roact (val), ImageSetButton (val), Assets (val)
    return withStyle(function(a1_2)
        -- Line: 34
        -- upvalues: a1 (val), FFlagLuaMenuPerfImprovements (upval), Roact (upval), ImageSetButton (upval)
        -- upvalues: Assets (upval)
        local onActivated = a1.props.onActivated

        if FFlagLuaMenuPerfImprovements then
            onActivated = a1.props.onActivated and a1.onActivated or nil
        end

        return Roact.createElement(
            ImageSetButton,
            {
                Size = UDim2.new(0, 36, 0, 36),
                BackgroundTransparency = 1,
                Image = Assets.Images.MoreActions,
                ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                LayoutOrder = a1.props.LayoutOrder,
                [Roact.Event.Activated] = onActivated,
            }
        )
    end)
end

return v1