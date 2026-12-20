-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Components.SearchBar
-- Decompile time: 7.61 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local RoactGamepad = require(Parent.RoactGamepad)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local wasLastInputGamepad = require(Parent.RoactUtils).wasLastInputGamepad
local AXCommon = require(Parent.AXCommon)
local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useStyle = UIBlox.Core.Style.useStyle
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Focusable = RoactGamepad.Focusable
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest
local u66 = game:DefineFastFlag("AXFixConditionalUseRefSearchBar", false)
local FFlagAXEnableInventorySearch = (require(Parent.AvatarExperienceFlags)).FFlagAXEnableInventorySearch
local u71 = {clear = Images["icons/actions/edit/clear_small"], search = Images["icons/common/search_small"]}
local u74 = {cancelButtonText = "Feature.Catalog.Action.Cancel", placeholder = "Feature.Catalog.Search.Placeholder"}

local function mapTokens(a1) -- Line: 42
    return {
        borderRadius = a1.Radius.Medium,
        cancelButtonPadding = a1.Size.Size_200,
        defaultHeight = a1.Size.Size_1000,
        font = a1.Typography.BodyLarge.Font,
        iconAndTextInputMargin = a1.Size.Size_400,
        iconOffsetX = a1.Size.Size_300,
        iconSize = a1.Size.Size_400,
        inputAndCancelButtonMargin = a1.Size.Size_200,
        inputBackgroundColor = a1.Color.Surface.Surface_100.Color3,
        textIconColor = a1.Color.Content.Emphasis.Color3,
        textIconTransparency = a1.Color.Content.Emphasis.Transparency,
        textSize = a1.Typography.BodyLarge.FontSize,
    }
end

return React.forwardRef(function(a1, a2)
    -- Line: 78
    -- upvalues: useLocalization (val), u74 (val), useDesignTokens (val), mapTokens (val)
    -- upvalues: FFlagAXEnableInventorySearch (val), useStyle (val), useSelectionCursor (val), CursorKind (val)
    -- upvalues: React (val), AXRecentlyViewedSearchItemsIXPTest (val), u66 (val), wasLastInputGamepad (val)
    -- upvalues: FlexLayout (val), ImageSetLabel (val), u71 (val), Focusable (val), normalizeFontFace (val)
    -- upvalues: ImageSetButton (val)
    -- types: a1: table
    local u55, v1
    local v2 = useLocalization(u74)
    local v3 = useDesignTokens(mapTokens)
    local Theme = if not FFlagAXEnableInventorySearch then nil else useStyle().Theme
    local UIDefault = if not FFlagAXEnableInventorySearch then
        nil
    else
        if not Theme then
            nil
        else
            if not a1.useTopBarInputBackground then nil else Theme.UIDefault
    local v4 = useSelectionCursor(CursorKind.InputFields)
    local v5 = useSelectionCursor(CursorKind.RoundedRect)
    local v6 = useSelectionCursor(CursorKind.RoundedRectNoInset)
    local v7, u42 = React.useState(a1.text and a1.text ~= "")

    if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        u55 = a2
    elseif not u66 then
        u55 = a2

        if not u55 then
            u55 = React.useRef(nil)
        end
    else
        u55 = a2
    end

    local v8 = React.useRef(nil)
    local v9 = React.useRef(nil)
    local u69 = React.useRef(false)
    local height = a1.height or v3.defaultHeight
    local placeholder = a1.placeholder or v2.placeholder
    local v10 = v3.iconSize + 2 * v3.iconOffsetX
    local v11 = -v10
    local v12 = v11 + (if not v7 then 0 else -v10)
    v11 = -(v3.iconSize + v3.iconOffsetX)
    local useEffect = React.useEffect
    local v13 = {a1.autofocus}

    useEffect(
        function() -- Line: 109; upvalues: a1 (val), u66 (upval), u55 (val), u69 (val), wasLastInputGamepad (upval)
            if a1.autofocus
                and (if not u66 then true else u55)
                and u55.current
                and not u69.current
                and not wasLastInputGamepad() then
                u69.current = true
                u55.current:CaptureFocus()
            end
        end,
        v13
    )

    local function v14() -- Line: 127; upvalues: u66 (upval), u55 (val), a1 (val)
        if (if not u66 then true else u55) and u55.current then
            if a1.onClear then
                a1.onClear(u55.current.Text or "")
            end

            u55.current.Text = ""
            u55.current:CaptureFocus()
        end
    end

    local function v15(a1_2) -- Line: 138; upvalues: a1 (val), u42 (val)
        if a1.onChange then
            a1.onChange(a1_2.Text or "")
        end

        u42(a1_2.Text ~= "")
    end

    function v13(a1_2) -- Line: 146; upvalues: a1 (val)
        if a1.onFocus then
            a1.onFocus(a1_2)
        end
    end

    local function v16(a1_2, a2, a3) -- Line: 152; upvalues: a1 (val)
        if a2 and a1.onSubmit then
            a1.onSubmit(a1_2.Text or "")
        end
    end

    local function v17(a1_2) -- Line: 160; upvalues: a1 (val)
        if a1.onSubmit then
            a1.onSubmit(a1_2.Text or "")
        end
    end

    local createElement = React.createElement
    local v18 = {margin = v3.inputAndCancelButtonMargin}
    local createElement_2 = React.createElement
    local v19 = {BorderSizePixel = 0}
    local Color = if not FFlagAXEnableInventorySearch then
        v3.inputBackgroundColor
    else
        if not UIDefault then v3.inputBackgroundColor else UIDefault.Color
    v19.BackgroundColor3 = Color
    v19.BackgroundTransparency = if not FFlagAXEnableInventorySearch then
        0
    else
        if not UIDefault then 0 else UIDefault.Transparency
    v19.Size = UDim2.new(1, 0, 0, height)
    local v20 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, v3.borderRadius)}
        ),
    }
    v20.SearchIcon = React.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Image = u71.search,
            ImageColor3 = v3.textIconColor,
            ImageTransparency = v3.textIconTransparency,
            Position = UDim2.new(0, v3.iconOffsetX, 0.5, 0),
            Size = UDim2.fromOffset(v3.iconSize, v3.iconSize),
        }
    )
    v20.SearchBox = React.createElement(
        Focusable.TextBox,
        {
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            ClipsDescendants = true,
            FontFace = normalizeFontFace(v3.font),
            OverlayNativeInput = true,
            PlaceholderColor3 = v3.textIconColor,
            PlaceholderText = placeholder,
            Position = UDim2.new(0, v10, 0.5, 0),
            ReturnKeyType = Enum.ReturnKeyType.Search,
            RichText = false,
            Size = UDim2.new(1, v12, 1, 0),
            Text = a1.text or "",
            TextColor3 = v3.textIconColor,
            TextInputType = Enum.TextInputType.NoSuggestions,
            TextSize = v3.textSize,
            TextTransparency = v3.textIconTransparency,
            TextWrapped = false,
            TextXAlignment = Enum.TextXAlignment.Left,
            [React.Change.Text] = v15,
            [React.Event.Focused] = v13,
            [React.Event.FocusLost] = v16,
            [React.Event.ReturnPressedFromOnScreenKeyboard] = v17,
            [React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_TextBox",
            ["ref"] = u55,
            ["SelectionImageObject"] = v4,
            ["NextSelectionDown"] = a1.nextSelectionDown,
            ["NextSelectionUp"] = a1.nextSelectionUp,
            ["NextSelectionRight"] = if not v7 then if not a1.showCancelButton then nil else v9 else v8,
        }
    )
    v20.ClearSearchButton = v7
        and React.createElement(
            Focusable[ImageSetButton],
            {
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Image = u71.clear,
                ImageColor3 = v3.textIconColor,
                ImageTransparency = v3.textIconTransparency,
                Position = UDim2.new(1, v11, 0.5, 0),
                Size = UDim2.fromOffset(v3.iconSize, v3.iconSize),
                [React.Event.Activated] = v14,
                [React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_ClearButton",
                ["SelectionImageObject"] = v5,
                ["NextSelectionDown"] = a1.nextSelectionDown,
                ["NextSelectionUp"] = a1.nextSelectionUp,
                ["NextSelectionLeft"] = u55,
                ["NextSelectionRight"] = if not a1.showCancelButton then nil else v9,
            }
        )
    v18.flexSlot = createElement_2("Frame", v19, v20)

    if not a1.showCancelButton then
        v1 = nil
    else
        local createElement_7 = React.createElement
        local TextButton = Focusable.TextButton
        v19 = {
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            FontFace = normalizeFontFace(v3.font),
            Size = UDim2.new(0, 0, 0, height),
            Text = v2.cancelButtonText,
            TextColor3 = v3.textIconColor,
            TextSize = v3.textSize,
            TextTransparency = v3.textIconTransparency,
            TextXAlignment = Enum.TextXAlignment.Center,
        }
        v19[React.Event.Activated] = a1.onCancel
        v19[React.Tag] = "data-testid=AvatarExperienceSearch_SearchBar_CancelButton"
        v19.SelectionImageObject = v6
        v19.NextSelectionDown = a1.nextSelectionDown
        v19.NextSelectionUp = a1.nextSelectionUp
        v19.NextSelectionLeft = if not v7 then u55 else v8
        v1 = createElement_7(
            TextButton,
            v19,
            {
                Padding = React.createElement(
                    "UIPadding",
                    {
                        PaddingRight = UDim.new(0, v3.cancelButtonPadding),
                        PaddingLeft = UDim.new(0, v3.cancelButtonPadding),
                    }
                ),
            }
        )
    end

    v18.rigidSlot = v1

    return createElement(FlexLayout, v18)
end)