-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.PaddedScrollFrame
-- Decompile time: 1.45 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent = script.Parent.Parent
local Assets = require(Parent.Resources.Assets)
local GlobalConfig = require(Parent.GlobalConfig)
local strictInterface = t.strictInterface
local v1 = {
    Size = t.optional(t.UDim2),
    AnchorPoint = t.optional(t.UDim2),
    CanvasSize = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
}
v1[Roact.Children] = (t.optional(t.table))
local u45 = strictInterface(v1)

return function(a1)
    -- Line: 23
    -- upvalues: GlobalConfig (val), u45 (val), withFoundationOrUIBloxStyle (val), Roact (val), Assets (val)
    if GlobalConfig.propValidation then
        assert((u45(a1)))
    end

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 27
            return {
                Theme = {
                    UIEmphasis = {
                        Color = a1.Color.Shift.Shift_400.Color3,
                        Transparency = a1.Color.Shift.Shift_400.Transparency,
                    },
                },
            }
        end,
        function(a1_2) -- Line: 33; upvalues: Roact (upval), Assets (upval), a1 (val)
            return Roact.createElement(
                "ScrollingFrame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ClipsDescendants = false,
                    ScrollBarThickness = 12,
                    ScrollBarImageColor3 = a1_2.Theme.UIEmphasis.Color,
                    ScrollBarImageTransparency = a1_2.Theme.UIEmphasis.Transparency,
                    BottomImage = Assets.Images.ScrollBottom,
                    MidImage = Assets.Images.ScrollMid,
                    TopImage = Assets.Images.ScrollTop,
                    Size = a1.Size,
                    AnchorPoint = a1.AnchorPoint,
                    CanvasSize = a1.CanvasSize,
                    Position = a1.Position,
                },
                a1[Roact.Children]
            )
        end
    )
end