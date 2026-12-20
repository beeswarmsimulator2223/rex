-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Chrome.Chrome.UnibarStyle
-- Decompile time: 2.04 ms

local Parent = script:FindFirstAncestor("Chrome").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local u16 = React.createContext({})

local function UnibarStyleConstants() -- Line: 10; upvalues: useTokens (val)
    local v1 = useTokens()
    return {
        ICON_CELL_WIDTH = v1.Size.Size_1100,
        ICON_SIZE = v1.Size.Size_900,
        UNIBAR_ICON_SIZE = v1.Size.Size_800,
        ICON_HIGHLIGHT_SIZE = UDim2.new(0, v1.Size.Size_900, 0, v1.Size.Size_900),
        ICON_DIVIDER_POSITION = UDim2.new(0, v1.Size.Size_50, 0.5, 0),
        ICON_BADGE_OFFSET_X = v1.Gap.XXLarge,
        ICON_BADGE_OFFSET_Y = v1.Gap.Small,
        MEDIUM_ICON_SIZE = v1.Size.Size_700,
        UNIBAR_END_PADDING = v1.Padding.XSmall,
        MENU_SUBMENU_PADDING = v1.Padding.Small,
        UNIBAR_LEFT_MARGIN = v1.Padding.Small,
        SUB_MENU_ROW_HEIGHT = v1.Size.Size_1400,
        SUBMENU_CORNER_RADIUS = v1.Radius.Medium,
        SUBMENU_PADDING_LEFT = v1.Padding.Small,
        SUBMENU_PADDING_RIGHT = v1.Padding.Small,
        SUBMENU_ROW_LABEL_FONT = v1.Typography.TitleLarge,
        SUBMENU_ROW_PADDING = v1.Padding.Small,
        SUBMENU_ROW_CORNER_RADIUS = v1.Radius.Medium,
        SUBMENU_BOTTOM_PADDING = v1.Padding.XLarge,
        CLOSE_BUTTON_FRAME = UDim2.new(0, v1.Size.Size_1100, 0, v1.Size.Size_1100),
        WINDOW_DEFAULT_PADDING = v1.Padding.Small,
    }
end

return {
    Context = u16,
    Provider = function(a1) -- Line: 38; upvalues: React (val), u16 (val), UnibarStyleConstants (val)
        return React.createElement(
            u16.Provider,
            {value = UnibarStyleConstants()},
            a1.children
        )
    end,
    use = function() -- Line: 44; upvalues: React (val), u16 (val)
        local v1 = React.useContext(u16)

        if v1 then
            return v1
        end

        error("attempt to use UnibarStyleContext with no provider. Add `UnibarStyleContext.Provider` to the React tree and try again")
    end,
}