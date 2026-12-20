-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.ODPTiltedCardsArt
-- Decompile time: 2.37 ms

local Parent = script:FindFirstAncestor("AmpV2Wizard").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local u19 = Vector2.new(50, -16)
local u23 = Vector2.new(-50, 16)

local function renderCard(a1) -- Line: 36; upvalues: React (val), View (val); types: a1: table
    return React.createElement(
        View,
        {
            tag = "col align-x-center align-y-center anchor-center-center stroke-standard stroke-default radius-large bg-surface-0",
            Size = UDim2.fromOffset(112, 112),
            Position = UDim2.new(0.5, a1.offset.X, 0.5, a1.offset.Y),
            Rotation = a1.rotation,
            ZIndex = a1.zIndex,
        },
        {Glyph = a1.glyph}
    )
end

return function(a1)
    -- Line: 49
    -- upvalues: React (val), View (val), renderCard (val), u19 (val), Icon (val), IconName (val), u23 (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-full-0",
            testId = "amp-v2-wizard-tilted-cards-art",
            Size = UDim2.new(1, 0, 0, 200),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            ShieldCard = renderCard({
                rotation = 15,
                zIndex = 1,
                offset = u19,
                glyph = React.createElement(
                    Icon,
                    {size = 64, tag = "content-emphasis", name = IconName.ShieldCheck}
                ),
            }),
            PeopleCard = renderCard({
                rotation = -15,
                zIndex = 2,
                offset = u23,
                glyph = React.createElement(
                    Icon,
                    {
                        size = 64,
                        tag = "content-emphasis",
                        name = IconName.PersonWithSmallerPerson,
                    }
                ),
            }),
        }
    )
end