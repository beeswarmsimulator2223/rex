-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.UtilAndTab
-- Decompile time: 12.39 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Constants)
local FrameHeight = Constants.TabRowFormatting.FrameHeight
local TabDropDownWidth = Constants.TabRowFormatting.TabDropDownWidth
local TabOverlapThreshold = Constants.TabRowFormatting.TabOverlapThreshold
local FrameHeight_2 = Constants.UtilityBarFormatting.FrameHeight
local SmallFrameHeight = Constants.UtilityBarFormatting.SmallFrameHeight
local SmallUtilPadding = Constants.UtilityBarFormatting.SmallUtilPadding
local ClientServerButtonWidth = Constants.UtilityBarFormatting.ClientServerButtonWidth
local ClientServerDropDownWidth = Constants.UtilityBarFormatting.ClientServerDropDownWidth
local MainRowPadding = Constants.GeneralFormatting.MainRowPadding
local Parent = script.Parent
local ClientServerButton = require(Parent.ClientServerButton)
local CheckboxContainer = require(Parent.CheckboxContainer)
local TabRowContainer = require(Parent.TabRowContainer)
local SearchBar = require(Parent.SearchBar)
local GetFFlagVoiceDebugConsoleV2 = require(Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local v1 = Roact.Component:extend("UtilAndTab")

function v1.init(a1) -- Line: 30; upvalues: TextService (val), Constants (val), Roact (val)
    local TabBar, TabBar_2, v1
    local v2 = 0
    local v3 = 0

    for k, v in pairs(a1.props.tabList) do
        TabBar = Constants.DefaultFontSize.TabBar
        TabBar_2 = Constants.Font.TabBar
        v1 = Vector2.new(0, 0)
        v2 = v2 + TextService:GetTextSize(k, TabBar, TabBar_2, v1).X
        v3 = v3 + 1
    end

    function a1.showSearchBar() -- Line: 42; upvalues: a1 (val)
        a1:setState({activeSearchTerm = true})
    end

    function a1.cancelInput(a1_2, a2) -- Line: 48; upvalues: a1 (val)
        if a2.UserInputType == Enum.UserInputType.MouseButton1
            or a2.UserInputType == Enum.UserInputType.Touch
                and a2.UserInputState == Enum.UserInputState.End then
            if a1.searchRef.current then
                a1.searchRef.current.Text = ""
            end

            local onSearchTermChanged = a1.props.onSearchTermChanged

            if onSearchTermChanged then
                onSearchTermChanged("")
            end

            a1:setState({activeSearchTerm = false})
        end
    end

    function a1.focusLost(a1_2, a2, a3) -- Line: 69; upvalues: a1 (val)
        if a2 then
            local text = a1_2.text
            local onSearchTermChanged = a1.props.onSearchTermChanged

            if onSearchTermChanged then
                onSearchTermChanged(text)
            end

            local v1 = text ~= ""

            if a1.state.activeSearchTerm ~= v1 then
                a1:setState({activeSearchTerm = v1})
            end
        end
    end

    a1.state = {activeSearchTerm = false, totalTabWidth = v2, totalTabCount = v3}
    a1.utilRef = Roact.createRef()
    a1.searchRef = Roact.createRef()
end

function v1.render(a1)
    -- Line: 95
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val), TabOverlapThreshold (val), Constants (val), SmallFrameHeight (val)
    -- upvalues: FrameHeight_2 (val), Roact (val), ClientServerButtonWidth (val), MainRowPadding (val)
    -- upvalues: SmallUtilPadding (val), TabDropDownWidth (val), ClientServerDropDownWidth (val), TextService (val)
    -- upvalues: TabRowContainer (val), ClientServerButton (val), CheckboxContainer (val), SearchBar (val)
    -- upvalues: FrameHeight (val)
    local v1, v2
    local windowWidth = a1.props.windowWidth
    local formFactor = a1.props.formFactor
    local tabList = a1.props.tabList
    local orderedCheckboxState = a1.props.orderedCheckboxState
    local layoutOrder = a1.props.layoutOrder
    local isClientView = a1.props.isClientView
    local searchTerm = a1.props.searchTerm
    local hideSearch = GetFFlagVoiceDebugConsoleV2() and a1.props.hideSearch
    local onClientButton = a1.props.onClientButton
    local onServerButton = a1.props.onServerButton
    local onCheckboxChanged = a1.props.onCheckboxChanged
    local onSearchTermChanged = a1.props.onSearchTermChanged
    local totalTabWidth = a1.state.totalTabWidth
    local totalTabCount = a1.state.totalTabCount
    local activeSearchTerm = a1.state.activeSearchTerm
    local v3 = (windowWidth - totalTabWidth) / totalTabCount
    local v4 = false

    if v3 < TabOverlapThreshold then
        v4 = windowWidth > 0
    end

    local v5 = not (formFactor ~= Constants.FormFactor.Small) and SmallFrameHeight
        or FrameHeight_2
    local v6 = if formFactor ~= Constants.FormFactor.Small then 7 else 6
    local v7 = a1.props[Roact.Children]
        and math.ceil(#a1.props[Roact.Children] / 5)
        or 1
    local createElement = Roact.createElement
    local v8 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -v6 * ClientServerButtonWidth - MainRowPadding, 0, 0),
        Size = UDim2.new(0, 5 * ClientServerButtonWidth, 0, v5 * v7),
    }
    local v9 = {
        Layout = Roact.createElement(
            "UIGridLayout",
            {
                FillDirectionMaxCells = 5,
                CellPadding = UDim2.new(0, MainRowPadding, 0, 0),
                CellSize = UDim2.new(0, ClientServerButtonWidth, 0, v5),
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Top,
            }
        ),
    }
    local v10 = a1.props[Roact.Children] or {}
    v9[1] = unpack(v10)
    local v11 = createElement("Frame", v8, v9)

    if formFactor ~= Constants.FormFactor.Small and not v4 then
        v1 = onClientButton and onServerButton
        v2 = windowWidth - SmallUtilPadding * 3 - 3 * ClientServerButtonWidth

        if v1 then
            v2 = v2 - ClientServerButtonWidth
        end

        local createElement_3 = Roact.createElement
        local v12 = {
            Size = UDim2.new(1, 0, 0, FrameHeight + FrameHeight_2 * v7 + MainRowPadding),
            BackgroundTransparency = 1,
            LayoutOrder = layoutOrder,
        }
        v12[Roact.Ref] = a1.props.refForParent
        v10 = {
            Tabs = Roact.createElement(
                TabRowContainer,
                {
                    tabList = tabList,
                    windowWidth = windowWidth,
                    frameHeight = FrameHeight,
                    formFactor = formFactor,
                }
            ),
        }
        local createElement_5 = Roact.createElement
        local v13 = {
            Position = UDim2.new(0, 4, 0, FrameHeight + MainRowPadding),
            Size = UDim2.new(1, -8, 0, FrameHeight_2),
            BackgroundTransparency = 1,
        }
        v13[Roact.Ref] = a1.utilRef
        v10.UtilBar = createElement_5(
            "Frame",
            v13,
            {
                MainRow = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                    {
                        UIListLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                FillDirection = Enum.FillDirection.Horizontal,
                                Padding = UDim.new(0, SmallUtilPadding),
                            }
                        ),
                        ClientServerButton = v1
                            and Roact.createElement(
                                ClientServerButton,
                                {
                                    formFactor = formFactor,
                                    isClientView = isClientView,
                                    onClientButton = onClientButton,
                                    onServerButton = onServerButton,
                                }
                            ),
                        FilterCheckboxes = onCheckboxChanged
                            and Roact.createElement(
                                CheckboxContainer,
                                {
                                    orderedCheckboxState = orderedCheckboxState,
                                    frameWidth = v2,
                                    frameHeight = FrameHeight_2,
                                    pos = UDim2.new(0, 2 * ClientServerButtonWidth + MainRowPadding, 0, 0),
                                    onCheckboxChanged = onCheckboxChanged,
                                }
                            ),
                    }
                ),
                SearchBar = onSearchTermChanged
                    and Roact.createElement(
                        SearchBar,
                        {
                            size = UDim2.new(0, 2 * ClientServerButtonWidth, 0, FrameHeight_2),
                            pos = UDim2.new(1, -2 * ClientServerButtonWidth, 0, 0),
                            searchTerm = searchTerm,
                            showClear = activeSearchTerm,
                            textSize = Constants.DefaultFontSize.Search,
                            font = Constants.Font.Search,
                            frameHeight = Constants.UtilityBarFormatting.FrameHeight,
                            refForParent = a1.searchRef,
                            cancelInput = a1.cancelInput,
                            focusLost = a1.focusLost,
                        }
                    ),
                Buttons = v11,
                ExtraContent = if not GetFFlagVoiceDebugConsoleV2() then nil else a1.props.extraContent,
            }
        )

        return createElement_3("Frame", v12, v10)
    end

    v1 = SmallFrameHeight * v7 + SmallUtilPadding

    if activeSearchTerm then
        v1 = v1 + SmallFrameHeight + SmallUtilPadding
    end

    v2 = onClientButton and onServerButton
    v8 = windowWidth - SmallFrameHeight - TabDropDownWidth

    if v2 then
        v8 = v8 - ClientServerDropDownWidth
    end

    v9 = TextService:GetTextSize("Cancel", Constants.DefaultFontSize.UtilBar, Constants.Font.UtilBar, (Vector2.new(0, 0))).X
        + 12
    local createElement_11 = Roact.createElement
    local v14 = {Size = UDim2.new(1, 0, 0, v1), BackgroundTransparency = 1, LayoutOrder = layoutOrder}
    v14[Roact.Ref] = a1.props.refForParent
    local v15 = {}
    local createElement_12 = Roact.createElement
    local v16 = {Size = UDim2.new(1, 0, 0, SmallFrameHeight), BackgroundTransparency = 1}
    v16[Roact.Ref] = a1.utilRef
    local v17 = {}
    local createElement_13 = Roact.createElement
    local v18 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    v17.MainRow = createElement_13(
        "Frame",
        v18,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, SmallUtilPadding),
                }
            ),
            Tabs = Roact.createElement(
                TabRowContainer,
                {
                    layoutOrder = 1,
                    tabList = tabList,
                    windowWidth = windowWidth,
                    frameHeight = SmallFrameHeight,
                    formFactor = formFactor,
                }
            ),
            ClientServerButton = v2
                and Roact.createElement(
                    ClientServerButton,
                    {
                        layoutOrder = 2,
                        frameHeight = SmallFrameHeight,
                        formFactor = formFactor,
                        useDropDown = v4,
                        isClientView = isClientView,
                        onClientButton = onClientButton,
                        onServerButton = onServerButton,
                    }
                ),
            FilterCheckboxes = onCheckboxChanged
                and Roact.createElement(
                    CheckboxContainer,
                    {
                        layoutOrder = 3,
                        orderedCheckboxState = orderedCheckboxState,
                        frameWidth = v8,
                        frameHeight = SmallFrameHeight,
                        pos = UDim2.new(0, 2 * ClientServerButtonWidth + MainRowPadding, 0, 0),
                        onCheckboxChanged = onCheckboxChanged,
                    }
                ),
        }
    )
    local v19 = not hideSearch

    if v19 then
        local createElement_18 = Roact.createElement
        v18 = {
            Size = UDim2.new(0, SmallFrameHeight, 0, SmallFrameHeight),
            Position = UDim2.new(1, -SmallFrameHeight, 0, 0),
            BackgroundTransparency = 1,
            Image = Constants.Image.Search,
            Visible = not activeSearchTerm,
        }
        v18[Roact.Event.Activated] = a1.showSearchBar
        v19 = createElement_18("ImageButton", v18)
    end

    v17.SearchButton = v19
    v17.Buttons = v11
    v17.ExtraContent = if not GetFFlagVoiceDebugConsoleV2() then nil else a1.props.extraContent
    v15.MainFrame = createElement_12("Frame", v16, v17)
    local createElement_19 = Roact.createElement
    v16 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, SmallFrameHeight),
        Position = UDim2.new(0, 0, 0, (SmallFrameHeight + SmallUtilPadding) * v7),
        Visible = activeSearchTerm,
    }
    v17 = {
        SearchBar = Roact.createElement(
            SearchBar,
            {
                size = UDim2.new(1, -v9, 0, SmallFrameHeight),
                searchTerm = searchTerm,
                showClear = activeSearchTerm,
                textSize = Constants.DefaultFontSize.Search,
                font = Constants.Font.Search,
                frameHeight = SmallFrameHeight,
                refForParent = a1.searchRef,
                cancelInput = a1.cancelInput,
                focusLost = a1.focusLost,
            }
        ),
    }
    local createElement_21 = Roact.createElement
    v18 = {
        Size = UDim2.new(0, v9, 1, 0),
        Position = UDim2.new(1, -v9, 0, 0),
        Text = "Cancel",
        TextSize = Constants.DefaultFontSize.UtilBar,
        TextColor3 = Constants.Color.Text,
        Font = Constants.Font.UtilBar,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
    }
    v18[Roact.Event.Activated] = a1.cancelInput
    v17.CancelButton = createElement_21("TextButton", v18)
    v15.SearchBarFrame = createElement_19("Frame", v16, v17)

    return createElement_11("Frame", v14, v15)
end

return v1