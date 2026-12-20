-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatTranslationFTUX.ChatTranslationFTUX
-- Decompile time: 8.36 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local Timer = require(ExpChat.Timer)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Localization = require(ExpChat.Localization)
local FFlagExpChatUnmountTranslationFTUX = require(ExpChat.Flags.FFlagExpChatUnmountTranslationFTUX)
local GameSettings = (UserSettings()).GameSettings
local v1 = Roact.Component:extend("ChatTranslationFTUX")
v1.defaultProps = {timer = Timer.new(10)}
local u47 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local u52 = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
local u53 = {dampingRatio = 1, frequency = 2}

if game:GetEngineFeature("TextChatServiceSettingsSaved") then
    GameSettings.ChatTranslationFTUXShown = true
end

function v1.init(a1) -- Line: 37; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(1)
    a1.transparency = v1
    a1.updateTransparency = v2
    a1.transparencyMotor = Otter.createSingleMotor(1)

    a1.transparencyMotor:onStep(a1.updateTransparency)
end

function v1.render(a1)
    -- Line: 43
    -- upvalues: FFlagExpChatUnmountTranslationFTUX (val), Roact (val), ImageSetLabel (val), Images (val), u47 (val)
    -- upvalues: u52 (val)
    if FFlagExpChatUnmountTranslationFTUX and a1.state.isDismissed then
        return nil
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = UDim2.new(0, 10, 0, 20),
        Size = UDim2.new(0.25, 0, 0, 0),
    }
    local v2 = {
        BubbleTail = Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                ZIndex = 100,
                Size = UDim2.new(0, 15, 0, 10),
                ImageTransparency = a1.transparency,
                ImageColor3 = Color3.new(0.5, 0.5, 0.5),
                Image = Images["component_assets/triangleUp_16"],
                Position = UDim2.new(0, 15, 0, -10),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        Active = true,
        BackgroundTransparency = a1.transparency,
        BackgroundColor3 = Color3.new(0.5, 0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.XY,
        ZIndex = 100,
        Style = Enum.FrameStyle.Custom,
    }

    v3[Roact.Event.TouchTap] = function() -- Line: 69; upvalues: a1 (val)
        a1:fadeOut()
    end

    v3[Roact.Event.InputEnded] = function(a1_2, a2) -- Line: 72; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1 then
            a1:fadeOut()
        end
    end

    v2.BubbleBody = createElement_3(
        "Frame",
        v3,
        {
            RoundCorners = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 5)}
            ),
            SizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(300, 400)}
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingRight = UDim.new(0, 10),
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10),
                }
            ),
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 10),
                }
            ),
            Title = Roact.createElement(
                "TextLabel",
                {
                    TextSize = 16,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    ZIndex = 101,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    Text = if a1.props.FTUXTitle == "" then
                        "Chat translation is on for supported languages"
                    else
                        a1.props.FTUXTitle,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextTransparency = a1.transparency,
                    FontFace = u47,
                    TextColor3 = Color3.new(1, 1, 1),
                }
            ),
            Body = Roact.createElement(
                "TextLabel",
                {
                    TextSize = 16,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    ZIndex = 101,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    Text = if a1.props.FTUXBody == "" then
                        "Messages you send and receive will be translated automatically"
                    else
                        a1.props.FTUXBody,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextTransparency = a1.transparency,
                    FontFace = u52,
                    TextColor3 = Color3.new(1, 1, 1),
                }
            ),
        }
    )

    return createElement("Frame", v1, v2)
end

function v1:fadeOut() -- Line: 133; upvalues: FFlagExpChatUnmountTranslationFTUX (val), Otter (val), u53 (val)
    if not self.isFadingOut then
        self.isFadingOut = true

        if FFlagExpChatUnmountTranslationFTUX then
            self.transparencyMotor:onComplete(function() -- Line: 138; upvalues: self (val)
                self:setState({isDismissed = true})
            end)
        end

        self.transparencyMotor:setGoal(
            ((function(a1) -- Line: 143; upvalues: Otter (upval), u53 (upval)
                return Otter.spring(a1, u53)
            end)(1))
        )
    end
end

function v1.didMount(a1) -- Line: 150; upvalues: Otter (val), u53 (val)
    a1.transparencyMotor:setGoal(
        ((function(a1) -- Line: 151; upvalues: Otter (upval), u53 (upval)
            return Otter.spring(a1, u53)
        end)(0))
    )

    ;(a1.props.timer:start()):andThen(function() -- Line: 157; upvalues: a1 (val)
        a1:fadeOut()
    end)
end

function v1.willUnmount(a1) -- Line: 162
    a1.transparencyMotor:destroy()
end

return Localization.connect(function() -- Line: 166
    return {
        FTUXTitle = "CoreScripts.TextChat.ChatTranslation.FTUX.TitleNew",
        FTUXBody = "CoreScripts.TextChat.ChatTranslation.FTUX.BodyNew",
    }
end)(v1)