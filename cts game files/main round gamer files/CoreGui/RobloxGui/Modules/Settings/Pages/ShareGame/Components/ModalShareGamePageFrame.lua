-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ModalShareGamePageFrame
-- Decompile time: 10.62 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Modules = CoreGui.RobloxGui.Modules
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ShareGame = Modules.Settings.Pages.ShareGame
local Constants = require(ShareGame.Constants)
local GameInviteEvents = require(CorePackages.Workspace.Packages.GameInvite).GameInviteEvents
local Header = require(ShareGame.Components.Header)
local ConversationList = require(ShareGame.Components.ConversationList)
local ErrorToaster = require(ShareGame.Components.ErrorToaster)
local BackButton = require(ShareGame.Components.BackButton)
local Text = require(CorePackages.Workspace.Packages.AppCommonLib).Text
local Theme = require(RobloxGui.Modules.Settings.Theme)
local GetFFlagEnableNewInviteMenu = require(Modules.Flags.GetFFlagEnableNewInviteMenu)
local GetFFlagEnableNewInviteSendEndpoint = require(Modules.Flags.GetFFlagEnableNewInviteSendEndpoint)
local u74 = UDim.new(0.8, 320)
local u78 = UDim.new(0.7, 500)
local u82 = UDim.new(0.8, 440)
local u87 = Color3.fromRGB(41, 41, 41)
local v1 = Roact.PureComponent:extend("ModalShareGamePageFrame")
v1.defaultProps = {isVisible = true}

function v1.init(a1) -- Line: 53; upvalues: Constants (val), Theme (val), Text (val), Roact (val)
    a1.state = {promptMessageFitsFrame = true}

    function a1.onCustomTextAreaSizeChange(a1_2)
        -- Line: 58
        -- upvalues: a1 (val), Constants (upval), Theme (upval), Text (upval)
        local deviceLayout = a1.props.deviceLayout
        local v1 = Constants.LayoutSpecific[deviceLayout]
        local promptMessage = a1.props.promptMessage
        local v2 = Theme.textSize(v1.PAGE_TITLE_TEXT_SIZE)

        a1:setState({
            promptMessageFitsFrame = promptMessage
                and (Text.GetTextWidth(promptMessage, Theme.font(Enum.Font.SourceSans), v2))
                    < a1_2.AbsoluteSize.X,
        })
    end

    a1.customTextAreaRef = Roact.createRef()

    function a1.onClosePage() -- Line: 71; upvalues: a1 (val)
        a1.props.closePage()

        if a1.props.onAfterClosePage then
            a1.props.onAfterClosePage()
        end
    end
end

function v1.didMount(a1)
    -- Line: 79
    -- upvalues: GetFFlagEnableNewInviteMenu (val), GetFFlagEnableNewInviteSendEndpoint (val), Constants (val)
    -- upvalues: GameInviteEvents (val)
    if GetFFlagEnableNewInviteMenu() and a1.customTextAreaRef.current then
        a1.onCustomTextAreaSizeChange(a1.customTextAreaRef.current)
    end

    if GetFFlagEnableNewInviteSendEndpoint()
        and a1.props.promptMessage
        and a1.props.analytics then
        a1.props.analytics:sendEvent(Constants.Triggers.DeveloperMultiple, GameInviteEvents.CustomTextShown)
    end
end

function v1.render(a1)
    -- Line: 92
    -- upvalues: GetFFlagEnableNewInviteMenu (val), u82 (val), u74 (val), Constants (val), u78 (val), Theme (val)
    -- upvalues: Roact (val), u87 (val), CoreGui (val), ErrorToaster (val), Header (val), BackButton (val)
    -- upvalues: ConversationList (val)
    local v1
    local analytics = a1.props.analytics
    local deviceLayout = a1.props.deviceLayout
    local zIndex = a1.props.zIndex
    local searchAreaActive = a1.props.searchAreaActive
    local searchText = a1.props.searchText
    local isVisible = a1.props.isVisible
    local v2 = GetFFlagEnableNewInviteMenu()
    local deviceInfo = v2
        and a1.props.deviceInfo
            and a1.props.deviceInfo.DeviceLayout
                == Constants.DeviceLayout.PHONE_LANDSCAPE
    local v3 = Vector2.new(0.5, 0.5)
    local v4 = UDim2.new((if not v2 then u74 else u82).Scale, 0, u78.Scale, 0)
    local v5 = Vector2.new(v1.Offset, u78.Offset)
    local v6 = UDim2.new(0.5, 0, 0.425, 0)

    if deviceInfo then
        v3 = Vector2.new(0.5, 1)
        v4 = UDim2.new(v1.Scale, 0, 1, 0)
        v5 = Vector2.new(v1.Offset, (1 / 0))
        v6 = UDim2.new(0.5, 0, 1, 4)
    end

    local v7 = Constants.LayoutSpecific[deviceLayout]
    local promptMessage = a1.props.promptMessage
    local v8 = Theme.textSize(v7.PAGE_TITLE_TEXT_SIZE)
    local promptMessageFitsFrame = v2 and promptMessage and a1.state.promptMessageFitsFrame
    local v9 = if not promptMessageFitsFrame then 10 else v8 + 10
    local createElement = Roact.createElement
    local v10 = {
        BackgroundTransparency = 1,
        Image = "rbxasset://textures/ui/LuaChat/9-slice/btn-control-sm.png",
        ImageTransparency = 0.1,
        AnchorPoint = v3,
        ImageColor3 = u87,
        Modal = isVisible,
        Position = v6,
        Size = v4,
        ScaleType = Enum.ScaleType.Slice,
    }
    v10.SliceCenter = Rect.new(Vector2.new(3, 3), Vector2.new(3, 3))
    local v11 = {
        sizeConstraint = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = v5}
        ),
    }
    v11.uiPadding2 = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, 15),
            PaddingRight = UDim.new(0, 15),
            PaddingBottom = UDim.new(0, 15),
        }
    )
    local createElement_4 = Roact.createElement
    local v12 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        ZIndex = zIndex,
    }
    local v13 = {
        toasterPortal = Roact.createElement(
            Roact.Portal,
            {target = CoreGui},
            {Toaster = Roact.createElement(ErrorToaster)}
        ),
    }
    v13.Layout = Roact.createElement(
        "UIListLayout",
        {SortOrder = Enum.SortOrder.LayoutOrder}
    )
    v13.Padding = if not v2 then
        nil
    else
        Roact.createElement(
            "UIPadding",
            {PaddingTop = UDim.new(0, 10)}
        )
    local createElement_8 = Roact.createElement
    local v14 = {
        layoutOrder = 0,
        toggleSearchIcon = true,
        deviceLayout = deviceLayout,
        size = UDim2.new(1, 0, 0, if not v2 then 60 else 40),
        zIndex = zIndex,
        closePage = a1.onClosePage,
        searchAreaActive = searchAreaActive,
        iconType = BackButton.IconType.Cross,
    }
    v13.Header = createElement_8(Header, v14)
    local v15 = v2

    if v15 then
        local createElement_9 = Roact.createElement
        v14 = {
            Size = UDim2.new(1, 0, 0, v9),
            TextYAlignment = Enum.TextYAlignment.Top,
            TextSize = v8,
            TextColor3 = Constants.Color.WHITE,
            Font = Theme.font(Enum.Font.SourceSans),
            BackgroundTransparency = 1,
            Text = if not promptMessageFitsFrame then "" else promptMessage,
        }
        v14[Roact.Change.AbsoluteSize] = a1.onCustomTextAreaSizeChange
        v14[Roact.Ref] = a1.customTextAreaRef
        v15 = createElement_9("TextLabel", v14)
    end

    v13.CustomText = v15
    v13.ConversationList = Roact.createElement(
        ConversationList,
        {
            topPadding = 10,
            layoutOrder = 1,
            entryHeight = 62,
            entryPadding = 18,
            analytics = analytics,
            size = UDim2.new(1, 0, 1, -(if not v2 then 60 else 40 + v9)),
            zIndex = zIndex,
            searchText = searchText,
            isVisible = isVisible,
            trigger = Constants.Triggers.DeveloperMultiple,
            inviteMessageId = a1.props.inviteMessageId,
            launchData = a1.props.launchData,
        }
    )
    v11.content = createElement_4("Frame", v12, v13)

    return createElement("ImageButton", v10, v11)
end

return (RoactRodux.connect(function(a1) -- Line: 211
    return {deviceInfo = a1.DeviceInfo}
end)(v1))