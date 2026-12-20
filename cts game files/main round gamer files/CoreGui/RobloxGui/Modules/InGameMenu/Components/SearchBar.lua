-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SearchBar
-- Decompile time: 9.58 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local Foundation = require(CorePackages.Packages.Foundation)
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local Parent_2 = script.Parent.Parent
local withLocalization = require(Parent_2.Localization.withLocalization)
local u56 = Roact.PureComponent:extend("SearchBar")
u56.validateProps = t.interface({
    size = t.UDim2,
    text = t.optional(t.string),
    onTextChanged = t.optional(t.callback),
    onFocused = t.optional(t.callback),
    onCancelled = t.optional(t.callback),
    onFocusLost = t.optional(t.callback),
    autoCaptureFocus = t.optional(t.boolean),
    zIndex = t.optional(t.number),
    visible = t.optional(t.boolean),
})
u56.defaultProps = {autoCaptureFocus = false, visible = true, size = UDim2.fromScale(1, 1)}

function u56.init(a1) -- Line: 53; upvalues: Roact (val)
    a1.textboxRef = Roact.createRef()

    function a1.onAbsoluteSizeChanged(a1_2) -- Line: 56; upvalues: a1 (val)
        local v1 = false

        if a1.width ~= a1_2.AbsoluteSize.X then
            a1.width = a1_2.AbsoluteSize.X
            v1 = true
        end

        if a1.height ~= a1_2.AbsoluteSize.Y then
            a1.height = a1_2.AbsoluteSize.Y
            v1 = true
        end

        if v1 then
            a1:setState({width = a1.width - 2, height = a1.height - 2})
        end
    end

    function a1.searchTextChanged(a1_2) -- Line: 77; upvalues: a1 (val)
        if a1.props.onTextChanged then
            a1.props.onTextChanged(a1_2.Text)
        end
    end

    function a1.searchBoxFocused(a1_2) -- Line: 83; upvalues: a1 (val)
        if a1.props.onFocused then
            a1.props.onFocused()
        end
    end

    function a1.searchCancel() -- Line: 89; upvalues: a1 (val)
        if a1.props.onCancelled then
            a1.props.onCancelled()
        end
    end

    function a1.onFocusLost() -- Line: 95; upvalues: a1 (val)
        if a1.props.onFocusLost then
            a1.props.onFocusLost()
        end
    end

    function a1.onTextboxTouchTap() -- Line: 101; upvalues: a1 (val)
        if a1.props.onTextboxTouchTap then
            a1.props.onTextboxTouchTap()
        end
    end
end

function u56.willUpdate(a1, a2) -- Line: 108
    if a1.props.autoCaptureFocus and a1.props.visible == false and a2.visible then
        a1:focus()
    end
end

function u56.didMount(a1) -- Line: 114
    if a1.props.autoCaptureFocus and a1.props.visible then
        a1:focus()
    end
end

function u56:focus() -- Line: 120
    if self.textboxRef then
        self.textboxRef.current:CaptureFocus()
    end
end

function u56.render(a1)
    -- Line: 126
    -- upvalues: withFoundationOrUIBloxStyle (val), withLocalization (val), Roact (val), UserInputService (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Icon (val), IconSize (val), ImageSetLabel (val)
    -- upvalues: Images (val), normalizeFontFace (val)
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 127
            return {
                Tokens = a1,
                Theme = {
                    TextEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                    TextDefault = {
                        Color = a1.Color.Content.Default.Color3,
                        Transparency = a1.Color.Content.Default.Transparency,
                    },
                },
                Font = {
                    BaseSize = 1,
                    Body = {
                        Font = a1.Typography.BodyLarge.Font,
                        RelativeSize = a1.Typography.BodyLarge.FontSize,
                    },
                },
            }
        end,
        function(a1_2)
            -- Line: 148
            -- upvalues: withLocalization (upval), a1 (val), Roact (upval), UserInputService (upval)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconSize (upval)
            -- upvalues: ImageSetLabel (upval), Images (upval), normalizeFontFace (upval)
            return withLocalization({
                search = "CoreScripts.InGameMenu.InviteFriends.Search",
                cancel = "CoreScripts.InGameMenu.Cancel",
            })(function(a1_3)
                -- Line: 152
                -- upvalues: a1_2 (val), a1 (upval), Roact (upval), UserInputService (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconSize (upval)
                -- upvalues: ImageSetLabel (upval), Images (upval), normalizeFontFace (upval)
                local v1 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
                local v2 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
                local v3 = {
                    BackgroundTransparency = 1,
                    GroupTransparency = 0.5,
                    Size = a1.props.size,
                    ZIndex = a1.props.zIndex,
                    Visible = a1.props.visible,
                }
                local Ref = Roact.Ref
                local forwardRef = a1.props.forwardRef or Roact.createRef()
                v3[Ref] = forwardRef
                local PasswordShown = if UserInputService:GetPlatform() ~= Enum.Platform.Android then
                    Enum.TextInputType.NoSuggestions
                else
                    Enum.TextInputType.PasswordShown
                local createElement = Roact.createElement
                local v4 = {
                    SearchPanelLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 9),
                        }
                    ),
                }
                local createElement_3 = Roact.createElement
                local v5 = {
                    Size = UDim2.new(1, -66, 0, 38),
                    BackgroundColor3 = Color3.fromRGB(136, 136, 136),
                    BackgroundTransparency = 0.8,
                }
                v5[Roact.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
                local v6 = {
                    BorderRadius = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 4)}
                    ),
                }
                local createElement_5 = Roact.createElement
                local v7 = {
                    BackgroundTransparency = 0,
                    Size = UDim2.fromOffset(a1.state.width, a1.state.height),
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    Position = UDim2.fromOffset(1, 1),
                }
                local v8 = {
                    SearchContainerLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 10),
                        }
                    ),
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, 12),
                            PaddingRight = UDim.new(0, 12),
                        }
                    ),
                    BorderRadius = Roact.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, 4)}
                    ),
                }
                local v9 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                    Roact.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Image = Images["icons/common/search_small"],
                            Size = UDim2.fromOffset(18, 18),
                        }
                    )
                else
                    Roact.createElement(
                        Icon,
                        {
                            name = "icons/common/search_small",
                            LayoutOrder = 1,
                            size = IconSize.Medium,
                        }
                    )
                v8.SearchImage = v9
                local createElement_11 = Roact.createElement
                local v10 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -28, 0, 20),
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                    Text = a1.props.text or "",
                    TextInputType = PasswordShown,
                    TextSize = v2,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = a1_3.search,
                    PlaceholderColor3 = a1_2.Theme.TextDefault.Color,
                    ClearTextOnFocus = false,
                    ClipsDescendants = true,
                }
                v10[Roact.Change.Text] = a1.searchTextChanged
                v10[Roact.Event.Focused] = a1.searchBoxFocused
                v10[Roact.Event.FocusLost] = a1.onFocusLost
                v10[Roact.Ref] = a1.textboxRef
                v10[Roact.Event.TouchTap] = a1.onTextboxTouchTap
                v8.SearchInput = createElement_11("TextBox", v10)
                v6.SearchContainer = createElement_5("Frame", v7, v8)
                v4.SearchBorder = createElement_3("Frame", v5, v6)
                local createElement_12 = Roact.createElement
                v5 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(57, 20),
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.BodyLarge.Font),
                    TextSize = v1,
                    Text = a1_3.cancel,
                    TextColor3 = a1_2.Theme.TextEmphasis.Color,
                }
                v5[Roact.Event.Activated] = a1.searchCancel
                v4.CancelButton = createElement_12("TextButton", v5)

                return createElement("CanvasGroup", v3, v4)
            end)
        end
    )
end

return Roact.forwardRef(function(a1, a2) -- Line: 270; upvalues: Roact (val), u56 (val), Cryo (val)
    return Roact.createElement(
        u56,
        Cryo.Dictionary.join(
            a1,
            {forwardRef = a2}
        )
    )
end)