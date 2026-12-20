-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Divider
-- Decompile time: 1.78 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Parent_2 = script.Parent.Parent
local GlobalConfig = require(Parent_2.GlobalConfig)
local u41 = t.strictInterface({
    Size = t.optional(t.UDim2),
    Position = t.optional(t.UDim2),
    AnchorPoint = t.optional(t.Vector2),
    LayoutOrder = t.optional(t.integer),
    Visible = t.optional(t.boolean),
})

return function(a1)
    -- Line: 22
    -- upvalues: GlobalConfig (val), u41 (val), withFoundationOrUIBloxStyle (val), Roact (val), Cryo (val)
    if GlobalConfig.propValidation then
        assert((u41(a1)))
    end

    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 27
            return {
                Theme = {
                    Divider = {
                        Color = a1.Color.Stroke.Emphasis.Color3,
                        Transparency = a1.Color.Stroke.Emphasis.Transparency,
                    },
                },
            }
        end,
        function(a1_2) -- Line: 33; upvalues: Roact (upval), Cryo (upval), a1 (val)
            return Roact.createElement(
                "Frame",
                Cryo.Dictionary.join(
                    {Size = UDim2.new(1, 0, 0, 1)},
                    a1,
                    {
                        BorderSizePixel = 0,
                        BackgroundColor3 = a1_2.Theme.Divider.Color,
                        BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                    }
                )
            )
        end
    )
end