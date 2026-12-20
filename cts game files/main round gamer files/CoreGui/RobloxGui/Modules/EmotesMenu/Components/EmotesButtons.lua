-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.EmotesButtons
-- Decompile time: 6.33 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local Thunks = Parent.Thunks
local Utility = Parent.Utility
local Constants = require(Parent.Constants)
local GetSegmentFromPosition = require(Utility.GetSegmentFromPosition)
local FocusSegment = require(Actions.FocusSegment)
local HideMenu = require(Actions.HideMenu)
local PlayEmote = require(Thunks.PlayEmote)
local v1 = Roact.PureComponent:extend("EmotesButtons")

local function positionInsideOuterCircle(a1, a2) -- Line: 24; upvalues: Constants (val)
    local v1 = a1.AbsoluteSize.X / 2
    local v2 = v1 * Constants.InnerCircleSizeRatio
    local v3 = false

    if v2 < a2.Magnitude then
        v3 = a2.Magnitude < v1
    end

    return v3
end

local function getSegmentFromInput(a1, a2) -- Line: 31; upvalues: Constants (val), GetSegmentFromPosition (val)
    local v1 = (Vector2.new(a2.Position.X, a2.Position.Y)) - a1.AbsolutePosition
        - a1.AbsoluteSize / 2
    v1 = Vector2.new(v1.X, -v1.Y)
    local v2 = a1.AbsoluteSize.X / 2
    local v3 = v2 * Constants.InnerCircleSizeRatio
    local v4 = false

    if v3 < v1.Magnitude then
        v4 = v1.Magnitude < v2
    end

    if not v4 then
        return 0
    end

    return GetSegmentFromPosition(v1)
end

local function getRandomAssetId(a1) -- Line: 47
    if #a1 == 0 then
        return
    end

    return a1[math.random(1, #a1)]
end

local function getEmoteImage(a1) -- Line: 56; upvalues: Constants (val)
    return Constants.EmotesImage:format(a1)
end

function v1.render(a1) -- Line: 60; upvalues: Constants (val), Roact (val), getSegmentFromInput (val)
    local createElement_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
    local v16 = {}

    for k, v in pairs(a1.props.emotesPage.currentEmotes) do
        v15 = a1.props.emotesPage.emotesInfo[v]

        if Constants.EmotesPerPage < k then
            warn("EmotesMenu: Number of emotes in page exceeds max emotes per page")
            break
        end

        v1 = 360 / Constants.EmotesPerPage * (k - 1) + Constants.SegmentsStartRotation
        v2 = Constants.InnerCircleSizeRatio / 2
        v3 = (1 - Constants.InnerCircleSizeRatio) / 2 - Constants.SlotNumberSize
            - Constants.ImageOutsidePadding
        v4 = v3 / 2 + Constants.SlotNumberSize - Constants.ImageOutsidePadding / 2
        v5 = math.cos((math.rad(v1)))
        v6 = v2 * v5
        v7 = v4 * v5
        v8 = math.sin((math.rad(v1)))
        v9 = v2 * v8
        v10 = v4 * v8
        v11 = 0.5 + v9 + v10
        v12 = Constants.EmotesImage:format(if #v15 ~= 0 then v15[math.random(1, #v15)] else nil)
        createElement_2 = Roact.createElement
        v13 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Image = v12,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5 + v6 + v7, 0, v11, 0),
            Size = UDim2.new(v3, 0, v3, 0),
        }
        v14 = {
            AsspectRatioConstraint = Roact.createElement(
                "UIAspectRatioConstraint",
                {AspectRatio = 1}
            ),
        }
        v16[k] = (createElement_2("ImageLabel", v13, v14))
    end

    local createElement = Roact.createElement
    local v17 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        Text = "",
    }

    v17[Roact.Event.InputChanged] = function(a1_2, a2) -- Line: 117; upvalues: getSegmentFromInput (upval), a1 (val)
        local UserInputType = a2.UserInputType

        if UserInputType ~= Enum.UserInputType.MouseMovement
            and UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        local v1 = getSegmentFromInput(a1_2, a2)

        if v1 == a1.props.emotesWheel.focusedSegmentIndex then
            return
        end

        if a1.props.emotesPage.currentEmotes[v1] then
            a1.props.focusSegment(v1)
            return
        end

        a1.props.focusSegment(0)
    end

    v17[Roact.Event.Activated] = function(a1_2, a2) -- Line: 135; upvalues: getSegmentFromInput (upval), a1 (val)
        local v1 = getSegmentFromInput(a1_2, a2)

        if v1 == 0 then
            a1.props.hideMenu()
            return
        end

        local v2 = a1.props.emotesPage.currentEmotes[v1]

        if not v2 then
            return
        end

        local v3 = a1.props.emotesPage.emotesInfo[v2]

        if not v3 then
            return
        end

        a1.props.playEmote(v2, v1, if #v3 ~= 0 then v3[math.random(1, #v3)] else nil)
    end

    v17[Roact.Event.MouseLeave] = function() -- Line: 156; upvalues: a1 (val)
        a1.props.focusSegment(0)
    end

    return createElement("TextButton", v17, v16)
end

return RoactRodux.connect(
    function(a1) -- Line: 162
        return {
            displayOptions = a1.displayOptions,
            emotesPage = a1.emotesPage,
            emotesWheel = a1.emotesWheel,
        }
    end,
    function(a1) -- Line: 170; upvalues: PlayEmote (val), FocusSegment (val), HideMenu (val)
        return {
            playEmote = function(a1_2, a2, a3) -- Line: 172; upvalues: a1 (val), PlayEmote (upval)
                return a1(PlayEmote(a1_2, a2, a3))
            end,
            focusSegment = function(a1_2) -- Line: 176; upvalues: a1 (val), FocusSegment (upval)
                return a1(FocusSegment(a1_2))
            end,
            hideMenu = function() -- Line: 180; upvalues: a1 (val), HideMenu (upval)
                return a1(HideMenu())
            end,
        }
    end
)(v1)