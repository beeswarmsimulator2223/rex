-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.ListSearchWidget
-- Decompile time: 11.50 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local AppFonts = require(Parent.Style).AppFonts
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local RoactServices_3 = (require(Parent.RoactServices)).RoactServices
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking
local UIBlox = require(Parent.UIBlox)
local withLocalization = require(Parent.Localization).withLocalization
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local SearchBar = require(AuthCommon.Components.SearchBar)
local WindowedListFrame = require(AuthCommon.Components.WindowedListFrame)
local Colors = require(Parent.Style).Colors
local Otter = require(Parent.Otter)
local v1 = Roact.PureComponent:extend("ListSearchWidget")
local Flint = Colors.Flint
local Obsidian = Colors.Obsidian
local White = Colors.White

function v1.init(a1)
    -- Line: 40
    -- upvalues: Roact (val), ImageSetLabel (val), GetImageData (val), Flint (val), ImageSetButton (val)
    a1.state = {fullLoad = false, visible = false, filteredList = a1.props.List}
    a1.visibility = 0
    a1.visibilityTarget = 0
    a1.baseFrameRef = Roact.createRef()

    function a1.getWidgetPosition() -- Line: 51; upvalues: a1 (val)
        return UDim2.new(0.5, 0, 2 - a1.visibility, 10)
    end

    function a1.searchTextChanged(a1_2) -- Line: 55; upvalues: a1 (val)
        local v1 = string.lower(a1_2.Text)

        if v1 == "" then
            if a1.state.filteredList == a1.props.List then
                return
            end

            a1:setState({filteredList = a1.props.List})

            return
        end

        local v2 = {}

        for i, v in ipairs(a1.props.List) do
            if string.find(string.lower(v.localizedName), v1, 1, true) then
                table.insert(v2, v)
            end
        end

        a1:setState({filteredList = v2})
    end

    function a1.renderWidgetBackground(a1_2)
        -- Line: 76
        -- upvalues: Roact (upval), ImageSetLabel (upval), GetImageData (upval), Flint (upval), a1 (val)
        -- upvalues: ImageSetButton (upval)
        local v1, v2
        local v3 = 1.4 * a1_2.closeButtonSize

        if not a1_2.isWideScreen then
            local v4 = a1_2.closeButtonSize + 20
            local createElement_5 = Roact.createElement
            v1 = {
                Size = UDim2.new(1, 0, 1, 10),
                Position = a1_2.Position,
                AnchorPoint = Vector2.new(0.5, 1),
                BackgroundColor3 = Flint,
                Visible = a1_2.Visible,
            }
            v1[Roact.Ref] = a1.baseFrameRef
            local v5 = {
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingTop = UDim.new(0, 40),
                        PaddingLeft = UDim.new(0, 20),
                        PaddingRight = UDim.new(0, 20),
                        PaddingBottom = UDim.new(0, 10),
                    }
                ),
            }
            local createElement_7 = Roact.createElement
            v2 = ImageSetButton
            local v6 = {
                Size = UDim2.new(0, a1_2.closeButtonSize, 0, a1_2.closeButtonSize),
                Image = GetImageData("LuaApp/icons/GameDetails/navigation/close")
                    or "LuaApp/icons/GameDetails/navigation/close",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.21, 0),
            }
            v6[Roact.Event.Activated] = a1_2.CloseCallback
            v5.CloseButton = createElement_7(v2, v6)
            v5.ContentWrapper = Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, -v4),
                    Position = UDim2.new(0, 0, 0, v4),
                },
                a1_2.contents
            )

            return createElement_5("Frame", v1, v5)
        end

        local createElement = Roact.createElement
        local v7 = ImageSetLabel
        local v8 = {
            Size = UDim2.new(1, 0, 1, -v3 + 10),
            Position = a1_2.Position,
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundTransparency = 1,
            Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
            ImageColor3 = Flint,
            BorderSizePixel = 0,
            ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(8, 8, 9, 9),
            Visible = a1_2.Visible,
        }
        v8[Roact.Ref] = a1.baseFrameRef
        v1 = {}
        local createElement_2 = Roact.createElement
        local v9 = ImageSetButton
        v2 = {
            Size = UDim2.new(0, a1_2.closeButtonSize, 0, a1_2.closeButtonSize),
            AnchorPoint = Vector2.new(0, 1),
            Image = GetImageData("LuaApp/icons/GameDetails/navigation/close")
                or "LuaApp/icons/GameDetails/navigation/close",
            BackgroundTransparency = 1,
        }
        v2[Roact.Event.Activated] = a1_2.CloseCallback
        v1.CloseButton = createElement_2(v9, v2)
        v1.UISizeConstraint = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(600, (1 / 0))}
        )
        v1.ContentWrapper = Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -80, 1, -50),
                Position = UDim2.new(0, 40, 0, 40),
            },
            a1_2.contents
        )

        return createElement(v7, v8, v1)
    end
end

function v1.didMount(a1) -- Line: 141; upvalues: Otter (val)
    a1.motor = Otter.createSingleMotor(a1.visibility)
    a1.motor:onStep(function(a1_2) -- Line: 143; upvalues: a1 (val)
        a1.visibility = a1_2

        if a1.baseFrameRef.current then
            a1.baseFrameRef.current.Position = a1.getWidgetPosition()
            a1.baseFrameRef.current.Parent.BackgroundTransparency = 1 - 0.5 * a1.visibility
        end

        if a1_2 == 0 and a1.state.visible then
            a1:setState({visible = false})
            return
        end

        if a1_2 == 1 and not a1.state.fullLoad then
            a1:setState({fullLoad = true})
        end
    end)
end

function v1.willUnmount(a1) -- Line: 162
    if a1.motor then
        a1.motor:destroy()
    end
end

v1.defaultProps = {SearchPlaceholder = "Feature.Chat.Label.SearchWord"}

function v1.render(a1)
    -- Line: 172
    -- upvalues: FormFactor (val), withLocalization (val), Roact (val), AppFonts (val), White (val), SearchBar (val)
    -- upvalues: Obsidian (val), Flint (val), WindowedListFrame (val)
    local u6 = a1.props.formFactor == FormFactor.WIDE
    local u13 = 27
    local u14 = 14
    local u15 = 24
    local u16 = 24
    local u17 = u14 + 36

    if u6 then
        u13 = 48
        u14 = 18
        u15 = 30
        u16 = 24
        u17 = u14 + 48
    end

    local u19 = u14 * 2.4
    local u22 = u19 + 40 + u16
    local u28 = a1.props.VisibilityTarget == 1

    return (withLocalization({heading = a1.props.Heading, search = a1.props.SearchPlaceholder})(function(a1_2)
        -- Line: 197
        -- upvalues: u28 (val), Roact (upval), a1 (val), u6 (val), u13 (ref), u16 (ref), AppFonts (upval), White (upval)
        -- upvalues: SearchBar (upval), u19 (val), Obsidian (upval), Flint (upval), u15 (ref), u14 (ref)
        -- upvalues: WindowedListFrame (upval), u22 (val), u17 (ref)
        local v1 = nil

        if u28 then
            v1 = false
        end

        return Roact.createElement(
            if not u28 then "Frame" else "TextButton",
            {
                BorderSizePixel = 0,
                AutoButtonColor = v1,
                Text = if not u28 then nil else "",
                BackgroundColor3 = Color3.new(0, 0, 0),
                BackgroundTransparency = 1 - 0.5 * a1.visibility,
                Size = UDim2.new(1, 0, 1, 0),
            },
            {
                Roact.createElement(
                    a1.renderWidgetBackground,
                    {
                        isWideScreen = u6,
                        closeButtonSize = u13,
                        Position = a1.getWidgetPosition(),
                        CloseCallback = a1.props.CloseCallback,
                        Visible = a1.state.visible,
                        contents = {
                            Heading = Roact.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    Text = a1_2.heading,
                                    Size = UDim2.new(1, 0, 0, u16),
                                    TextSize = u16,
                                    Font = AppFonts.default:getBold(),
                                    TextColor3 = White,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                            SearchBar = Roact.createElement(
                                SearchBar,
                                {
                                    Text = "",
                                    Size = UDim2.new(1, 0, 0, u19),
                                    Position = UDim2.new(0, 0, 0, u16 + 20),
                                    ImageColor3 = Obsidian,
                                    PlaceholderText = a1_2.search,
                                    PlaceholderColor3 = Flint,
                                    IconSize = u15,
                                    TextSize = u14,
                                    TextColor3 = White,
                                    TextChanged = a1.searchTextChanged,
                                }
                            ),
                            ListFrame = Roact.createElement(
                                WindowedListFrame,
                                {
                                    List = a1.state.filteredList,
                                    ScrollingFrameOffset = u22,
                                    TextSize = u14,
                                    ButtonSizeY = u17,
                                    ListButton = a1.props.ListButton,
                                    ListButtonProps = {
                                        TextSize = u14,
                                        SelectionCallback = a1.props.SelectionCallback,
                                    },
                                }
                            ),
                        },
                    }
                ),
            }
        )
    end))
end

function v1.didUpdate(a1, a2) -- Line: 255; upvalues: Otter (val)
    if a1.visibilityTarget ~= a1.props.VisibilityTarget and a1.motor then
        a1.visibilityTarget = a1.props.VisibilityTarget
        a1.motor:setGoal(
            Otter.spring(a1.visibilityTarget),
            {frequency = 3}
        )

        if 0 < a1.visibilityTarget and not a1.state.visible then
            a1:setState({visible = true})
        end
    end

    if a2.List ~= a1.props.List
        or a1.props.VisibilityTarget == 1 and a2.VisibilityTarget ~= 1 then
        a1:setState({filteredList = a1.props.List})
    end
end

v1 = RoactRodux.connect(function(a1, a2) -- Line: 277
    return {formFactor = a1.FormFactor}
end)(v1)

return RoactServices_3.connect({networking = RoactNetworking})(v1)