-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.WheelText
-- Decompile time: 2.18 ms

local CorePackages = game:GetService("CorePackages")
local StarterPlayer = game:GetService("StarterPlayer")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local v1 = Roact.PureComponent:extend("WheelText")

function v1:getWheelText() -- Line: 15; upvalues: StarterPlayer (val), RobloxTranslator (val), Constants (val)
    local currentEmotes = self.props.emotesPage.currentEmotes
    local locale = self.props.locale

    if next(currentEmotes) == nil then
        if StarterPlayer.UserEmotesEnabled then
            return RobloxTranslator:FormatByKeyForLocale(Constants.LocalizationKeys.NoEmotesEquipped, locale)
        end

        return RobloxTranslator:FormatByKeyForLocale(Constants.LocalizationKeys.EmotesDisabled, locale)
    end

    local v1 = currentEmotes[self.props.emotesWheel.focusedSegmentIndex]

    if v1 then
        return v1
    end

    return RobloxTranslator:FormatByKeyForLocale(Constants.LocalizationKeys.SelectAnEmote, locale)
end

function v1.render(a1) -- Line: 37; upvalues: Constants (val), Roact (val)
    local v1 = Constants.Layouts[a1.props.layout]
    return Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextScaled = true,
            ZIndex = 5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(Constants.InnerCircleSizeRatio, -Constants.TextPadding, Constants.InnerCircleSizeRatio, -Constants.TextPadding),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Text = a1:getWheelText(),
            TextSize = v1.MiddleTextSize,
            TextColor3 = Constants.Colors.White,
            Font = v1.MiddleTextFont,
        },
        {
            TextSizeConstraint = Roact.createElement(
                "UITextSizeConstraint",
                {MaxTextSize = v1.MiddleTextSize}
            ),
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 64
        return {
            emotesWheel = a1.emotesWheel,
            emotesPage = a1.emotesPage,
            layout = a1.layout,
            locale = a1.locale,
        }
    end,
    nil
)(v1)