-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.ChatIcon
-- Decompile time: 6.65 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local VRService = game:GetService("VRService")

game:GetService("AppStorageService")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local withStyle = UIBlox.Core.Style.withStyle
local Badge = UIBlox.App.Indicator.Badge
local BadgeStates = UIBlox.App.Indicator.Enum.BadgeStates
local Images = UIBlox.App.ImageSet.Images
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local ChatSelector = require(RobloxGui.Modules.ChatSelector)
local TenFootInterface = require(RobloxGui.Modules.TenFootInterface)
local IconButton = require(script.Parent.IconButton)
local Parent = script.Parent.Parent.Parent
local Analytics = require(Parent.Analytics)
local u83 = require(Parent.Flags.GetFFlagEnableTopBarAnalytics)()
local SetKeepOutArea = require(Parent.Actions.SetKeepOutArea)
local RemoveKeepOutArea = require(Parent.Actions.RemoveKeepOutArea)
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local Constants = require(Parent.Constants)

require(script.Parent.ChatIconFtuxTooltip)

local getExperienceChatVisualConfig = require(CorePackages.Workspace.Packages.ExpChat).getExperienceChatVisualConfig
game:DefineFastInt("InExperienceChatTooltipShowDelayMs", 1000)
game:DefineFastInt("InExperienceChatTooltipDismissDelayMs", 7000)

local GameSettings = UserSettings().GameSettings

local function shouldShowEmptyBadge() -- Line: 40
    return game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.TextChatService
end

local v1 = Roact.PureComponent:extend("ChatIcon")
v1.validateProps = t.strictInterface({
    layoutOrder = t.integer,
    chatVisible = t.boolean,
    unreadMessages = t.integer,
    topBarEnabled = t.boolean,
    chatEnabled = t.boolean,
    setKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
    removeKeepOutArea = if not FFlagTopBarSignalizeKeepOutAreas then t.callback else nil,
})

function v1.init(a1)
    -- Line: 65
    -- upvalues: Roact (val), ChatSelector (val), GameSettings (val), u83 (val), Analytics (val)
    -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), CoreGuiCommon (val)
    a1.buttonRef = Roact.createRef()

    function a1.chatIconActivated()
        -- Line: 68
        -- upvalues: ChatSelector (upval), GameSettings (upval), u83 (upval), Analytics (upval)
        ChatSelector:ToggleVisibility()

        GameSettings.ChatVisible = ChatSelector:GetVisibility()

        if u83 then
            Analytics.default:onChatButtonActivated(GameSettings.ChatVisible)
        end
    end

    if FFlagTopBarSignalizeKeepOutAreas then
        a1.keepOutAreasStore = CoreGuiCommon.Stores.GetKeepOutAreasStore(false)
    end
end

function v1.render(a1)
    -- Line: 81
    -- upvalues: withStyle (val), TenFootInterface (val), VRService (val), getExperienceChatVisualConfig (val)
    -- upvalues: Images (val), FFlagTopBarSignalizeKeepOutAreas (val), Constants (val), Roact (val), IconButton (val)
    -- upvalues: Badge (val), BadgeStates (val)
    return withStyle(function(a1_2)
        -- Line: 82
        -- upvalues: a1 (val), TenFootInterface (upval), VRService (upval), getExperienceChatVisualConfig (upval)
        -- upvalues: Images (upval), FFlagTopBarSignalizeKeepOutAreas (upval), Constants (upval), Roact (upval)
        -- upvalues: IconButton (upval), Badge (upval), BadgeStates (upval)
        local topBarEnabled = a1.props.topBarEnabled

        if topBarEnabled then
            topBarEnabled = a1.props.chatEnabled

            if topBarEnabled then
                topBarEnabled = not TenFootInterface:IsEnabled()

                if topBarEnabled then
                    topBarEnabled = not VRService.VREnabled
                end
            end
        end

        local v1 = getExperienceChatVisualConfig()
        local iconSize = v1.iconSize
        local v2 = Images[v1.icon.on]

        if not a1.props.chatVisible then
            v2 = Images[v1.icon.off]
        end

        local function u31(a1_2)
            -- Line: 98
            -- upvalues: topBarEnabled (val), FFlagTopBarSignalizeKeepOutAreas (upval), a1 (upval), Constants (upval)
            if topBarEnabled and a1_2 then
                if FFlagTopBarSignalizeKeepOutAreas then
                    a1.keepOutAreasStore.setKeepOutArea(Constants.ChatIconKeepOutAreaId, a1_2.AbsolutePosition, a1_2.AbsoluteSize)
                    return
                end

                a1.props.setKeepOutArea(Constants.ChatIconKeepOutAreaId, a1_2.AbsolutePosition, a1_2.AbsoluteSize)

                return
            end

            if FFlagTopBarSignalizeKeepOutAreas then
                a1.keepOutAreasStore.removeKeepOutArea(Constants.ChatIconKeepOutAreaId)
                return
            end

            a1.props.removeKeepOutArea(Constants.ChatIconKeepOutAreaId)
        end

        if a1.buttonRef.current then
            u31(a1.buttonRef.current)
        end

        local createElement = Roact.createElement
        local v3 = IconButton
        local v4 = {
            icon = v2,
            iconSize = iconSize,
            onActivated = a1.chatIconActivated,
            [Roact.Change.AbsoluteSize] = u31,
            [Roact.Change.AbsolutePosition] = u31,
        }

        v4[Roact.Ref] = function(a1_2) -- Line: 114; upvalues: a1 (upval), u31 (val)
            if a1_2 then
                a1.buttonRef.current = a1_2
                u31(a1.buttonRef.current)
            end
        end

        local v5 = createElement(v3, v4)
        local createElement_2 = Roact.createElement
        local v6 = {
            Text = "",
            BackgroundTransparency = 1,
            Selectable = false,
            Visible = topBarEnabled,
            Size = UDim2.new(0, 44, 1, 0),
            LayoutOrder = a1.props.layoutOrder,
        }
        local v7 = {Background = v5}
        local createElement_3 = Roact.createElement
        local v8 = {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)}
        local v9 = {}
        local v10 = false

        if 0 < a1.props.unreadMessages then
            local createElement_4 = Roact.createElement
            local v11 = {
                hasShadow = false,
                position = UDim2.fromOffset(18, if not (game:GetService("TextChatService").ChatVersion == Enum.ChatVersion.TextChatService) then 2 else 6),
                anchorPoint = Vector2.new(0, 0),
            }
            local isEmpty = game:GetService("TextChatService").ChatVersion
                == Enum.ChatVersion.TextChatService
                and BadgeStates.isEmpty
                or a1.props.unreadMessages
            v11.value = isEmpty
            v10 = createElement_4(Badge, v11)
        end

        v9.Badge = v10
        v7.BadgeContainer = createElement_3("Frame", v8, v9)

        return createElement_2("TextButton", v6, v7)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 163
        return {
            chatVisible = a1.chat.visible,
            unreadMessages = a1.chat.unreadMessages,
            topBarEnabled = a1.displayOptions.topbarEnabled,
            chatEnabled = a1.coreGuiEnabled[Enum.CoreGuiType.Chat],
        }
    end,
    if not FFlagTopBarSignalizeKeepOutAreas then
        function(a1)
            -- Line: 173
            -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), SetKeepOutArea (val), RemoveKeepOutArea (val)
            if FFlagTopBarSignalizeKeepOutAreas then
                return {}
            end

            return {
                setKeepOutArea = function(a1_2, a2, a3) -- Line: 178; upvalues: a1 (val), SetKeepOutArea (upval)
                    return a1(SetKeepOutArea(a1_2, a2, a3))
                end,
                removeKeepOutArea = function(a1_2) -- Line: 181; upvalues: a1 (val), RemoveKeepOutArea (upval)
                    return a1(RemoveKeepOutArea(a1_2))
                end,
            }
        end
    else
        nil
)(v1)