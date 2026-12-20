-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditSocialNetworksItem.EditSocialNetworksItem
-- Decompile time: 6.25 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local SocialNetworksInEditProfileIXP = require(EditProfile.Flags.SocialNetworksInEditProfileIXP)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local CallbackInputBox = ((require(Parent.LuaSocialLibrariesDeps)).SocialLibraries.config({})).Components.CallbackInputBox

return function(a1)
    -- Line: 36
    -- upvalues: React (val), useStyle (val), useScreenSize (val), SocialNetworksInEditProfileIXP (val)
    -- upvalues: UserInputService (val), normalizeFontFace (val), ImageSetLabel (val), Images (val)
    -- upvalues: CallbackInputBox (val), IconSize (val)
    -- types: a1: table
    local isVisibilityNoOne
    local u4 = React.useRef(nil)
    local v1 = useStyle()
    local Font = v1.Font
    local Theme = v1.Theme
    local v2 = Font.BaseSize * Font.Body.RelativeSize
    local v3 = useScreenSize()
    local v4 = SocialNetworksInEditProfileIXP.useGetExperimentVariant({isExposureEnabled = true})

    if not v4 then
        isVisibilityNoOne = nil
    else
        isVisibilityNoOne = false

        if v4 == SocialNetworksInEditProfileIXP.Variants.VisibilityFirst then
            isVisibilityNoOne = a1.isVisibilityNoOne
        end
    end

    local useCallback = React.useCallback
    local v5 = {v3, a1.setKeyboardOffset}
    local u34 = useCallback(
        function() -- Line: 50; upvalues: UserInputService (upval), u4 (val), a1 (val)
            if not UserInputService.OnScreenKeyboardVisible then
                a1.setKeyboardOffset(0)
                return
            end

            if u4.current and u4.current:IsFocused() then
                local v1 = UserInputService.OnScreenKeyboardPosition.Y
                    - (u4.current.AbsolutePosition.Y + u4.current.AbsoluteSize.Y)

                if v1 < 0 then
                    a1.setKeyboardOffset(v1)
                    return
                end

                a1.setKeyboardOffset(0)
            end
        end,
        v5
    )
    local v6 = {u34}

    React.useEffect(
        function() -- Line: 66; upvalues: UserInputService (upval), u34 (val), a1 (val), u4 (val)
            local u0 = {}
            local v1 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(u34)
            local PropertyChangedSignal_2 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")
            u0[1] = v1
            u0[2] = PropertyChangedSignal_2:Connect(u34)

            if a1.focusOn then
                task.spawn(function() -- Line: 73; upvalues: u4 (upval)
                    if u4 and u4.current then
                        u4.current:captureFocus()
                    end
                end)
            end

            return function() -- Line: 80; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.layoutOrder,
        Interactable = not isVisibilityNoOne,
    }
    local v7 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
            }
        ),
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = if v4 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityFirst then
                    nil
                else
                    UDim.new(0, 12),
                PaddingBottom = if v4 ~= SocialNetworksInEditProfileIXP.Variants.VisibilityLast then
                    nil
                else
                    UDim.new(0, 12),
            }
        ),
        NetworkLabel = React.createElement(
            "TextLabel",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                RichText = true,
                FontFace = normalizeFontFace(v1.Tokens.Typography.BodyLarge.Font),
                Text = a1.networkTitle,
                TextSize = v2,
                TextColor3 = Theme.TextDefault.Color,
                AutomaticSize = Enum.AutomaticSize.XY,
            }
        ),
    }
    local createElement_5 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, v2 + 20),
        Image = Images["component_assets/circle_21"],
        ImageColor3 = Theme.UIMuted.Color,
        ImageTransparency = Theme.UIMuted.Transparency,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 9, 9),
    }
    local v9 = {}
    local createElement_6 = React.createElement
    local v10 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, v2 + 20),
        Image = Images["component_assets/circle_21_stroke_1"],
        ImageColor3 = Theme.Divider.Color,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 9, 9),
    }
    local v11 = {
        Padding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
        ),
    }
    local createElement_8 = React.createElement
    local v12 = {
        clearButtonDisabled = false,
        captureFocusOnMount = a1.focusOn,
        clearButtonSize = IconSize.Small,
        clearIcon = Images["icons/actions/edit/clear_small"],
        clearIconColor3 = Theme.IconEmphasis.Color,
        clearIconTransparency = if not isVisibilityNoOne then nil else Theme.PlaceHolder.Transparency,
        initialInputText = a1.initialText,
        inputBoxRef = u4,
        inputTextColor3 = Theme.TextDefault.Color,
        inputTextSize = v2,
    }
    local Transparency_2 = if not isVisibilityNoOne then
        Theme.TextDefault.Transparency
    else
        Theme.PlaceHolder.Transparency
    v12.inputTextTransparency = Transparency_2
    v12.inputTextXAlignment = Enum.TextXAlignment.Left
    v12.placeholderText = a1.placeholderText
    v12.placeholderTextColor3 = Theme.TextDefault.Color
    v12.placeholderTextTransparency = if not isVisibilityNoOne then
        nil
    else
        Theme.PlaceHolder.Transparency
    v12.textChangedCallback = a1.textChanged
    v11.TextBox = createElement_8(CallbackInputBox, v12)
    v9.InputBorder = createElement_6(ImageSetLabel, v10, v11)
    v7.InputBackground = createElement_5(ImageSetLabel, v8, v9)

    return createElement("Frame", v6, v7)
end