-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Theme
-- Decompile time: 11.47 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local v1 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()
    and not FFlagResponsiveUnitsDeprecateTenFoot
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local DarkTheme = require(CorePackages.Workspace.Packages.Style).Themes.DarkTheme
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local getIconSize = UIBlox.App.ImageSet.getIconSize
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getUIScale = require(CorePackages.Workspace.Packages.Display).GetDisplayStore(false).getUIScale
local InGameMenu = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.InGameMenu
local v2 = game:DefineFastFlag("IncreaseUtilityRowTextSizeConsole", false)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local u89 = {}
u89[Enum.FontSize.Size14] = Enum.FontSize.Size11
u89[Enum.FontSize.Size18] = Enum.FontSize.Size14
u89[Enum.FontSize.Size24] = Enum.FontSize.Size18
u89[Enum.FontSize.Size36] = Enum.FontSize.Size28
u89[Enum.FontSize.Size48] = Enum.FontSize.Size36
local u104 = Color3.fromRGB(0, 0, 0)
local u108 = AppFonts.default:getDefault()
local u110 = u89[Enum.FontSize.Size24]
local u111 = {}
u111.MenuContainer = {Transparency = 0.2, Color = Color3.new(0, 0, 0)}
u111.IGM_TabSelection = {Transparency = 0, Color = Color3.new(1, 1, 1)}
u111.White = {Transparency = 0, Color = Color3.new(1, 1, 1)}
u111.IGM_Background = {Transparency = 1, Color = Color3.fromRGB(0, 0, 0)}
u111.IGM_Button = {Transparency = 1, Color = Color3.fromRGB(0, 0, 0)}
u111.IGM_ButtonNonInteractable = {Transparency = 0, Color = Color3.fromRGB(100, 100, 100)}
u111.IGM_ButtonHover = {Transparency = 0, Color = Color3.fromRGB(56, 57, 59)}
u111.IGM_Stroke = {Transparency = 0, Color = Color3.new(0.776, 0.776, 0.776)}
u111.IGM_Selected = {Transparency = 0, Color = Color3.fromRGB(217, 217, 217)}
u111.Player_RowSelection = {Transparency = 0.9, Color = Color3.new(0.396, 0.4, 0.408)}
local u172 = {}
u172.Confirmation_Font = {
    TextSize = 28.584000000000003,
    Font = AppFonts.default:getBold(),
    RelativeSize = u89[Enum.FontSize.Size36],
}
u172.Button_Font = {
    TextSize = 17.468,
    Font = AppFonts.default:getMedium(),
    RelativeSize = u89[Enum.FontSize.Size24],
}
local v3 = {}
local v4 = if not v1 then u89[Enum.FontSize.Size18] else u89[Enum.FontSize.Size24]
v3.RelativeSize = v4
u172.Username = v3
u172.DisplayName = {
    RelativeSize = if not v1 then Enum.FontSize.Size18 else Enum.FontSize.Size24,
    Font = AppFonts.default:getMedium(),
}
u172.Settings_Font = {Font = AppFonts.default:getDefault()}
u172.Help_Title_Font = {Font = AppFonts.default:getMedium(), RelativeSize = u89[Enum.FontSize.Size18]}
u172.Help_Text_Font = {
    TextSize = 14.292000000000002,
    Font = AppFonts.default:getDefault(),
    RelativeSize = u89[Enum.FontSize.Size18],
}
u172.Help_Gamepad_Font = {Font = AppFonts.default:getMedium()}
u172.Help_Touch_Font = {Font = AppFonts.default:getBold(), RelativeSize = u89[Enum.FontSize.Size14]}
u172.Game_Settings_Font = {
    Font = AppFonts.default:getDefault(),
    RelativeSize = u89[Enum.FontSize.Size24],
}
u172.Conversation_Details_Font = {TextSize = 12.704, Font = AppFonts.default:getDefault()}
u172.Utility_Text_Font = {TextSize = 17.468, Font = AppFonts.default:getDefault()}
u172.Utility_Text_Small_Font = {TextSize = 12.704, Font = AppFonts.default:getDefault()}
u172.Utility_Row_Small_Font = {TextSize = 12.704, Font = AppFonts.default:getDefault()}
v3 = {Font = AppFonts.default:getMedium()}
v3.TextSize = if not v2 then 12.704 else if not v1 then 12.704 else 19.056
u172.Utility_Row_Font = v3
u172.Back_Button_Font = {TextSize = 19.056, Font = AppFonts.default:getSemibold()}
u172.Semibold_Font = {Font = AppFonts.default:getSemibold()}
u172.Bold_Font = {Font = AppFonts.default:getMedium()}
local v5 = {
    __index = function(a1, a2) -- Line: 163; upvalues: DarkTheme (val)
        return DarkTheme[a2]
    end,
}

setmetatable(u111, v5)

local u314 = {
    SETTINGS_SHIELD = "IGM_Background",
    SETTINGS_SHIELD_TRANSPARENCY = "IGM_Background",
    SELECTION_TEXT_COLOR_NORMAL = "White",
    SELECTION_TEXT_COLOR_HIGHLIGHTED = "White",
    HubBarContainer = "IGM_Background",
    HubBarContainerTransparency = "IGM_Background",
    HubBarContainerHover = "IGM_Background",
    DarkenBackground = "Overlay",
    PlayerRowFrame = "BackgroundDefault",
    PlayerRowSelection = "Player_RowSelection",
    TabSelection = "IGM_TabSelection",
    DefaultButton = "IGM_Button",
    DefaultButtonHover = "IGM_ButtonHover",
    DefaultButtonStroke = "SecondaryDefault",
    WhiteButtonText = "SecondaryContent",
    MenuContainer = "BackgroundUIContrast",
    ControlInputText = "SystemPrimaryDefault",
    ControlInputStroke = "Divider",
    ControlInputBackground = "BackgroundDefault",
    ControlInputFocusedStroke = "IGM_TabSelection",
    InputActionBackground = "BackgroundUIDefault",
    IconButton = "UIDefault",
    IconButtonHover = "BackgroundOnHover",
    ImageButton = "Divider",
    RowFrameBackground = "BackgroundDefault",
    DropdownListBg = "BackgroundUIDefault",
    DropdownListFocusBg = "UIDefault",
    SELECTED_COLOR = "IGM_Selected",
    NON_SELECTED_COLOR = "BackgroundUIDefault",
    NotInteractableSelection = "UIEmphasis",
    Confirmation = "Confirmation_Font",
    Button = "Button_Font",
    SettingsHub = "Settings_Font",
    HelpTitle = "Help_Title_Font",
    HelpText = "Help_Text_Font",
    HelpGamepad = "Help_Gamepad_Font",
    HelpTouch = "Help_Touch_Font",
    GameSettings = "Game_Settings_Font",
    ConversationDetails = "Conversation_Details_Font",
    UtilityText = "Utility_Text_Font",
    UtilityRow = "Utility_Row_Font",
    UtilityRowSmall = "Utility_Row_Small_Font",
    UtilityTextSmall = "Utility_Text_Small_Font",
    BackButton = "Back_Button_Font",
    Semibold = "Semibold_Font",
    Bold = "Bold_Font",
    ShareLinkTitle = "Utility_Text_Font",
    ButtonNonInteractable = "IGM_ButtonNonInteractable",
}

local function getViewportSize() -- Line: 235
    if _G.__TESTEZ_RUNNING_TEST__ then
        return Vector2.new(1024, 1024)
    end

    if not workspace.CurrentCamera then
        return nil
    end

    if workspace.CurrentCamera.ViewportSize ~= Vector2.new(0, 0)
        and workspace.CurrentCamera.ViewportSize ~= Vector2.new(1, 1) then
        return workspace.CurrentCamera.ViewportSize
    end

    return nil
end

local u365 = getViewportSize()
local TouchEnabled = u365

if TouchEnabled then
    TouchEnabled = UserInputService.TouchEnabled

    if TouchEnabled then
        TouchEnabled = true

        if not (u365.Y < 500) then
            TouchEnabled = u365.X < 700
        end
    end
end

local u380 = {}
u380.PaddingTop = UDim.new(0, 0)
u380.PaddingLeft = UDim.new(0, InGameMenu.HubPaddingX)
u380.PaddingRight = UDim.new(0, InGameMenu.HubPaddingX)
u380.PaddingBottom = UDim.new(0, InGameMenu.HubPaddingBottom)
local u402 = {}
u402.PaddingTop = UDim.new(0, 0)
u402.PaddingLeft = UDim.new(0, 12)
u402.PaddingRight = UDim.new(0, 12)
u402.PaddingBottom = UDim.new(0, 12)
local u419 = {}
u419.AnchorPoint = Vector2.new(0.5, 0.5)
u419.Position = UDim2.new(0.5, 0, 0.5, 10)
u419.Size = UDim2.new(0, 0, 0, 0)
u419.AutomaticSize = Enum.AutomaticSize.XY
local u437 = {}
u437.AnchorPoint = Vector2.new(0.5, 1)
u437.Position = UDim2.new(0.5, 0, 1, 8)
u437.Size = UDim2.new(0, 0, 0, 0)
u437.AutomaticSize = Enum.AutomaticSize.XY

return {
    DefaultScrollBarThickness = 1,
    DefaultStokeThickness = 1,
    TabHeaderIconPadding = 5,
    ExtraPageBottomPaddingMobile = 48,
    ButtonHeight = 36,
    LargeButtonHeight = 48,
    SelectorArrowButtonWidth = 32,
    platformNameTextSize = 18,
    DefaultCornerRadius = UDim.new(0, 8),
    MenuContainerCornerRadius = UDim.new(0, 10),
    AlwaysShowBottomBar = function() -- Line: 291; upvalues: TouchEnabled (ref)
        return not TouchEnabled
    end,
    UseInspectAndBuyPanel = function() -- Line: 295; upvalues: TouchEnabled (ref)
        return TouchEnabled
    end,
    HubPadding = function() -- Line: 298; upvalues: getViewportSize (val), UserInputService (val), u402 (val), u380 (val)
        local function v1() -- Line: 300; upvalues: getViewportSize (upval), UserInputService (upval)
            local v1 = getViewportSize()
            local TouchEnabled = v1

            if TouchEnabled then
                TouchEnabled = UserInputService.TouchEnabled

                if TouchEnabled then
                    TouchEnabled = true

                    if not (v1.Y < 500) then
                        TouchEnabled = v1.X < 700
                    end
                end
            end

            return TouchEnabled
        end

        local v2 = getViewportSize()
        local TouchEnabled = v2

        if TouchEnabled then
            TouchEnabled = UserInputService.TouchEnabled

            if TouchEnabled then
                TouchEnabled = true

                if not (v2.Y < 500) then
                    TouchEnabled = v2.X < 700
                end
            end
        end

        if TouchEnabled then
            return u402
        end

        return u380
    end,
    MenuContainerPosition = function(a1) -- Line: 313; upvalues: isInExperienceUIVREnabled (val), TouchEnabled (ref), u437 (val), u419 (val)
        if isInExperienceUIVREnabled and a1 then
            local v1 = a1:getMenuContainerPositionOverride()

            if v1 then
                return v1
            end
        end

        if TouchEnabled then
            return u437
        end

        return u419
    end,
    Images = Images,
    getIconSize = getIconSize,
    IconSize = IconSize,
    SHIELD_INACTIVE_POSITION = UDim2.new(0, 0, 1, 36),
    viewportResized = function() -- Line: 334; upvalues: u365 (ref), getViewportSize (val), TouchEnabled (ref), UserInputService (val)
        u365 = getViewportSize()
        local TouchEnabled_2 = u365

        if TouchEnabled_2 then
            TouchEnabled_2 = UserInputService.TouchEnabled

            if TouchEnabled_2 then
                TouchEnabled_2 = true

                if not (u365.Y < 500) then
                    TouchEnabled_2 = u365.X < 700
                end
            end
        end

        TouchEnabled = TouchEnabled_2
    end,
    color = function(a1, a2) -- Line: 340; upvalues: u314 (val), u111 (val), u104 (val); types: a1: string, a2: userdata?
        local v1 = u314[a1] or a1

        if u111[v1] then
            return u111[v1].Color
        end

        return a2 or u104
    end,
    transparency = function(a1, a2) -- Line: 344; upvalues: u314 (val), u111 (val); types: a1: string, a2: number?
        local v1 = u314[a1] or a1

        if u111[v1] then
            return u111[v1].Transparency
        end

        return a2 or 0
    end,
    font = function(a1, a2) -- Line: 348; upvalues: u108 (val), u314 (val), u172 (val); types: a2: string?
        if not a2 then
            return u108
        end

        local v1 = u314[a2] or a2

        if u172[v1] then
            return u172[v1].Font
        end

        return a1 or u108
    end,
    fontSize = function(a1, a2) -- Line: 355; upvalues: u89 (val), u314 (val), u172 (val), u110 (val); types: a2: string?
        if not a2 then
            return u89[a1]
        end

        local v1 = u314[a2] or a2

        if u172[v1] then
            return u172[v1].RelativeSize
        end

        return a1 or u110
    end,
    textSize = function(a1, a2)
        -- Line: 362
        -- upvalues: getUIScale (val), TouchEnabled (ref), u314 (val), u172 (val)
        -- types: a1: number, a2: string?
        local v1 = getUIScale(false)

        if not a2 then
            return a1 * 0.794 * v1
        end

        local v2 = if not TouchEnabled then
            if not TouchEnabled then a2 else if a2 ~= "UtilityText" then a2 else "UtilityTextSmall"
        else
            if a2 ~= "UtilityRow" then
                if not TouchEnabled then a2 else if a2 ~= "UtilityText" then a2 else "UtilityTextSmall"
            else
                "UtilityRowSmall"
        v2 = u314[v2] or v2

        if a1 ~= nil then
            if u172[v2] and u172[v2].TextSize then
                return u172[v2].TextSize * v1
            end

            return a1 * 0.794 * v1
        end

        if u172[v2] and u172[v2].TextSize then
            return u172[v2].TextSize
        end

        return a1 * 0.794 or 19
    end,
    hydrateLabel = function(a1, a2, a3) -- Line: 383; upvalues: u314 (val), u111 (val), u172 (val); types: a2: string, a3: string
        local v1
        local v2 = u314[a2] or a2

        if u111[v2] then
            v1 = u111[v2]
            a1.TextColor3 = v1.Color
            a1.TextTransparency = v1.Transparency
        end

        if u172[a3] then
            v1 = u172[v2]
            a1.Font = v1.RelativeSize * 19.2
            a1.TextSize = v1.TextSize
        end
    end,
    platformNameIconSize = UDim2.fromOffset(36, 36),
    selectionCursor = u111.SelectionCursor,
}