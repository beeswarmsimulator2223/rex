-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.PlayerDropDown
-- Decompile time: 16.80 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Otter = require(CorePackages.Packages.Otter)
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useLayoutValues = require(CorePackages.Workspace.Packages.PlayerList).Common.useLayoutValues
local Parent = script.Parent.Parent
local Connection = Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local DropDownButton = require(script.Parent.DropDownButton)
local DropDownPlayerHeader = require(script.Parent.DropDownPlayerHeader)
local FriendDropDownButton = require(script.Parent.FriendDropDownButton)
local LocalPlayer = Players.LocalPlayer
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local onBlockButtonActivated = require(RobloxGui.Modules.Settings.onBlockButtonActivated)
local Images = UIBlox.App.ImageSet.Images
local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local Parent_2 = Parent.Parent
local ClosePlayerDropDown = require(Parent_2.Actions.ClosePlayerDropDown)
local SetPlayerListVisibility = require(Parent_2.Actions.SetPlayerListVisibility)
local FFlagPlayerListReduceRerenders = require(Parent_2.Flags.FFlagPlayerListReduceRerenders)
local UnblockPlayer = require(Parent_2.Thunks.UnblockPlayer)
local RequestFriendship = require(Parent_2.Thunks.RequestFriendship)
local SetPlayerIsBlocked = require(Parent_2.Actions.SetPlayerIsBlocked)
local u133 = Roact.PureComponent:extend("PlayerDropDown")
local FFlagStandardizeSafetyIcon = require(CorePackages.Workspace.Packages.SharedFlags).FFlagStandardizeSafetyIcon
u133.validateProps = t.strictInterface({
    contentsVisible = t.boolean,
    selectedPlayer = t.optional(t.instanceIsA("Player")),
    isVisible = t.boolean,
    playerRelationship = t.optional(
        t.strictInterface({
            isBlocked = t.boolean,
            friendStatus = t.enum(Enum.FriendStatus),
            isFollowing = t.boolean,
            isFollower = t.boolean,
        })
    ),
    inspectMenuEnabled = t.boolean,
    isTenFootInterface = t.boolean,
    isUsingGamepad = t.optional(t.boolean),
    subjectToChinaPolicies = t.boolean,
    preferredTransparency = t.number,
    closeDropDown = t.callback,
    blockPlayerSuccess = t.callback,
    unblockPlayer = t.callback,
    requestFriendship = t.callback,
    setPlayerListVisibility = t.callback,
    focusGuiObject = t.optional(t.callback),
    focusedGuiObject = t.optional(t.instanceIsA("GuiObject")),
    layoutValues = t.optional(t.table),
})
local u184 = {dampingRatio = 1, frequency = 4}

function u133.init(a1) -- Line: 87; upvalues: React (val), Roact (val), Otter (val)
    a1.state = {allVisible = false, contentVisible = false}
    a1.buttonsContainerRef = React.createRef()
    local v1, v2 = Roact.createBinding(1)
    a1.containerScale = v1
    a1.updateContainerScale = v2
    a1.containerScaleMotor = Otter.createSingleMotor(0)

    a1.containerScaleMotor:onStep(function(a1_2) -- Line: 97; upvalues: a1 (val)
        a1.updateContainerScale(a1_2)
    end)

    v1, v2 = Roact.createBinding(1)
    a1.transparency = v1
    a1.updateTransparency = v2
    a1.transparencyMotor = Otter.createSingleMotor(0)

    a1.transparencyMotor:onStep(function(a1_2) -- Line: 103; upvalues: a1 (val)
        a1.updateTransparency(a1_2)

        if not (a1_2 < 0.5) or not a1.props.isVisible or not a1.props.contentsVisible then
            a1:setState({contentVisible = false})
        else
            a1:setState({contentVisible = true})
        end

        a1:setState({allVisible = a1_2 < 1})
    end)

    v1, v2 = Roact.createBinding(1)
    a1.buttonTransparency = v1
    a1.updateButtonTransparency = v2
    a1.buttonTransparencyMotor = Otter.createSingleMotor(0)

    a1.buttonTransparencyMotor:onStep(function(a1_2) -- Line: 121; upvalues: a1 (val)
        a1.updateButtonTransparency(a1_2)
    end)
end

function u133:createFriendButton(a2) -- Line: 126; upvalues: Roact (val), FriendDropDownButton (val)
    return Roact.createElement(
        FriendDropDownButton,
        {
            layoutOrder = 1,
            playerRelationship = a2,
            selectedPlayer = self.props.selectedPlayer,
            dropDownOpen = self.props.isVisible,
            requestFriendship = self.props.requestFriendship,
            contentVisible = self.state.contentVisible,
            isUsingGamepad = self.props.isUsingGamepad,
        }
    )
end

function u133:createBlockButton(a2)
    -- Line: 139
    -- upvalues: RobloxTranslator (val), Images (val), Roact (val), DropDownButton (val), onBlockButtonActivated (val)
    local selectedPlayer = self.props.selectedPlayer
    local v1 = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Block")
    local v2 = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.UnBlock")
    local v3 = Images["icons/actions/block"]
    local createElement = Roact.createElement
    local v4 = {
        layoutOrder = 4,
        lastButton = false,
        forceShowOptions = false,
        contentVisible = self.state.contentVisible,
        buttonTransparency = self.buttonTransparency,
    }
    v4.text = a2.isBlocked and v2 or v1
    v4.icon = v3

    function v4.onActivated()
        -- Line: 153
        -- upvalues: a2 (val), self (val), selectedPlayer (val), onBlockButtonActivated (upval)
        if a2.isBlocked then
            self.props.unblockPlayer(selectedPlayer)
            return
        end

        onBlockButtonActivated(
            selectedPlayer,
            nil,
            self.__componentName,
            {
                onBlockingSuccess = function() -- Line: 158; upvalues: self (upval), selectedPlayer (upval)
                    self.props.blockPlayerSuccess(selectedPlayer)
                end,
                onBlockingModalClose = function() -- Line: 161; upvalues: self (upval)
                    if self.props.isUsingGamepad then
                        self.props.focusGuiObject(self.buttonsContainerRef.current)
                    end
                end,
            }
        )
    end

    return createElement(DropDownButton, v4)
end

function u133:createReportButton()
    -- Line: 172
    -- upvalues: FFlagStandardizeSafetyIcon (val), Images (val), Roact (val), DropDownButton (val)
    -- upvalues: RobloxTranslator (val), isNewInGameMenuEnabled (val), RobloxGui (val)
    local selectedPlayer = self.props.selectedPlayer
    return Roact.createElement(
        DropDownButton,
        {
            layoutOrder = 5,
            lastButton = true,
            forceShowOptions = false,
            contentVisible = self.state.contentVisible,
            buttonTransparency = self.buttonTransparency,
            text = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Report"),
            icon = if not FFlagStandardizeSafetyIcon then Images["icons/actions/feedback"] else "Flag",
            onActivated = function()
                -- Line: 187
                -- upvalues: isNewInGameMenuEnabled (upval), RobloxGui (upval), selectedPlayer (val), self (val)
                if isNewInGameMenuEnabled() then
                    require(RobloxGui.Modules.InGameMenuInit).openReportDialog(selectedPlayer, self.__componentName)
                    return
                end

                ;(require(RobloxGui.Modules.Settings.Pages.ReportAbuseMenuContainerPage)):ReportPlayer(selectedPlayer, self.__componentName)
                self.props.closeDropDown()
            end,
        }
    )
end

function u133:createInspectButton()
    -- Line: 201
    -- upvalues: Images (val), Roact (val), DropDownButton (val), RobloxTranslator (val), LocalPlayer (val)
    -- upvalues: GuiService (val)
    local selectedPlayer = self.props.selectedPlayer
    return Roact.createElement(
        DropDownButton,
        {
            layoutOrder = 3,
            forceShowOptions = false,
            contentVisible = self.state.contentVisible,
            buttonTransparency = self.buttonTransparency,
            text = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Examine"),
            icon = Images["icons/actions/zoomIn"],
            lastButton = selectedPlayer == LocalPlayer,
            onActivated = function() -- Line: 213; upvalues: GuiService (upval), selectedPlayer (val), self (val)
                GuiService:InspectPlayerFromUserIdWithCtx(selectedPlayer.UserId, "leaderBoard")
                self.props.closeDropDown()
                self.props.setPlayerListVisibility(false)
            end,
        }
    )
end

function u133.render(a1)
    -- Line: 221
    -- upvalues: WithLayoutValues (val), Roact (val), DropDownPlayerHeader (val), LocalPlayer (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 222
        -- upvalues: a1 (val), Roact (upval), DropDownPlayerHeader (upval), LocalPlayer (upval)
        local layoutValues = a1.props.layoutValues
        local selectedPlayer = a1.props.selectedPlayer

        if selectedPlayer and not a1.props.isTenFootInterface then
            local v1 = {
                UIScale = Roact.createElement(
                    "UIScale",
                    {Scale = a1.containerScale}
                ),
            }
            v1.UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, layoutValues.DropDownButtonPadding),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            )
            v1.PlayerHeader = Roact.createElement(
                DropDownPlayerHeader,
                {
                    player = a1.props.selectedPlayer,
                    contentVisible = a1.state.contentVisible,
                    transparency = a1.transparency,
                }
            )
            local v2 = 4 * layoutValues.DropDownButtonSizeY + layoutValues.DropDownHeaderSizeY
            local v3 = layoutValues.DropDownButtonPadding + layoutValues.DropDownHeaderSizeY
            local playerRelationship = a1.props.playerRelationship

            if selectedPlayer ~= LocalPlayer then
                if not playerRelationship.isBlocked then
                    v1.FriendButton = a1:createFriendButton(playerRelationship)
                    v3 = v3 + layoutValues.DropDownButtonPadding + layoutValues.DropDownButtonSizeY
                end

                v1.BlockButton = a1:createBlockButton(playerRelationship)
                v3 = v3 + layoutValues.DropDownButtonPadding + layoutValues.DropDownButtonSizeY
                v1.ReportButton = a1:createReportButton()
                v3 = v3 + layoutValues.DropDownButtonPadding + layoutValues.DropDownButtonSizeY
            end

            if a1.props.inspectMenuEnabled then
                v1.InspectButton = a1:createInspectButton()
                v3 = v3 + layoutValues.DropDownButtonPadding + layoutValues.DropDownButtonSizeY
            end

            v3 = v3 - layoutValues.DropDownButtonPadding
            local createElement_4 = Roact.createElement
            local v4 = {
                LayoutOrder = a1.props.layoutOrder,
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Selectable = false,
                Modal = false,
                Visible = a1.state.allVisible,
                AutoButtonColor = false,
                Active = a1.props.isVisible,
                Image = "",
                SelectionGroup = true,
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            }
            v4[Roact.Event.Activated] = a1.props.closeDropDown
            v4[Roact.Ref] = a1.imageButtonRef
            local v5 = {}
            local createElement_5 = Roact.createElement
            local v6 = {
                LayoutOrder = a1.props.layoutOrder,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0.5, -v2 / 2),
                Size = UDim2.new(0, layoutValues.PlayerDropDownSizeXMobile, 0, v3),
                BackgroundTransparency = 1,
                ClipsDescendants = true,
            }
            v6[Roact.Ref] = a1.buttonsContainerRef
            v5.Container = createElement_5("Frame", v6, v1)

            return createElement_4("ImageButton", v4, v5)
        end

        return nil
    end)
end

function u133:getScale() -- Line: 305
    if self.props.isVisible and self.props.contentsVisible then
        return 1
    end

    return 1.25
end

function u133:getTransparency() -- Line: 312
    if self.props.isVisible and self.props.contentsVisible then
        return 0
    end

    return 1
end

function u133:getButtonTransparency() -- Line: 319
    if self.props.isVisible and self.props.contentsVisible then
        return self.props.preferredTransparency * 0.3
    end

    return 1
end

function u133.didUpdate(a1, a2, a3) -- Line: 326; upvalues: Otter (val), u184 (val)
    a1.containerScaleMotor:setGoal((Otter.spring(a1:getScale(), u184)))
    a1.transparencyMotor:setGoal((Otter.spring(a1:getTransparency(), u184)))
    a1.buttonTransparencyMotor:setGoal((Otter.spring(a1:getButtonTransparency(), u184)))

    if a1.props.isUsingGamepad then
        if a3.contentVisible ~= a1.state.contentVisible then
            if a1.state.contentVisible and a1.buttonsContainerRef.current then
                a1.props.focusGuiObject(a1.buttonsContainerRef.current)
            end
        elseif not a1.props.focusedGuiObject
            and a1.state.contentVisible
            and a1.buttonsContainerRef.current then
            a1.props.focusGuiObject(a1.buttonsContainerRef.current)
        end
    end
end

function u133.didMount(a1) -- Line: 338
end

function u133.willUnmount(a1) -- Line: 340
    a1.transparencyMotor:destroy()
    a1.containerScaleMotor:destroy()
    a1.buttonTransparencyMotor:destroy()

    a1.transparencyMotor = nil
    a1.containerScaleMotor = nil
    a1.buttonTransparencyMotor = nil
end

local function mapStateToProps(a1) -- Line: 350
    local selectedPlayer = a1.playerDropDown.selectedPlayer
    local isVisible = a1.playerDropDown.isVisible and a1.displayOptions.isVisible

    return {
        selectedPlayer = selectedPlayer,
        isVisible = isVisible,
        playerRelationship = selectedPlayer and a1.playerRelationship[selectedPlayer.UserId],
        inspectMenuEnabled = a1.displayOptions.inspectMenuEnabled,
        isTenFootInterface = a1.displayOptions.isTenFootInterface,
        isUsingGamepad = a1.displayOptions.isUsingGamepad,
        subjectToChinaPolicies = a1.displayOptions.subjectToChinaPolicies,
        preferredTransparency = a1.settings.preferredTransparency,
    }
end

local function mapDispatchToProps(a1)
    -- Line: 367
    -- upvalues: ClosePlayerDropDown (val), SetPlayerListVisibility (val), SetPlayerIsBlocked (val), UnblockPlayer (val)
    -- upvalues: RequestFriendship (val)
    return {
        closeDropDown = function() -- Line: 369; upvalues: a1 (val), ClosePlayerDropDown (upval)
            return a1(ClosePlayerDropDown())
        end,
        setPlayerListVisibility = function(a1_2) -- Line: 373; upvalues: a1 (val), SetPlayerListVisibility (upval)
            return a1(SetPlayerListVisibility(a1_2))
        end,
        blockPlayerSuccess = function(a1_2) -- Line: 377; upvalues: a1 (val), SetPlayerIsBlocked (upval)
            a1(SetPlayerIsBlocked(a1_2, true))
        end,
        unblockPlayer = function(a1_2) -- Line: 381; upvalues: a1 (val), UnblockPlayer (upval)
            return a1(UnblockPlayer(a1_2))
        end,
        requestFriendship = function(a1_2, a2) -- Line: 385; upvalues: a1 (val), RequestFriendship (upval)
            return a1(RequestFriendship(a1_2))
        end,
    }
end

local function PlayerDropDownWrapper(a1)
    -- Line: 391
    -- upvalues: useLayoutValues (val), ReactFocusNavigation (val), Roact (val), u133 (val), Cryo (val)
    return Roact.createElement(
        u133,
        Cryo.Dictionary.join(
            a1,
            {
                focusGuiObject = ReactFocusNavigation.useFocusGuiObject(),
                focusedGuiObject = ReactFocusNavigation.useFocusedGuiObject(),
                layoutValues = useLayoutValues(),
            }
        )
    )
end

if FFlagPlayerListReduceRerenders then
    return React.memo(RoactRodux.connect(mapStateToProps, mapDispatchToProps)(PlayerDropDownWrapper))
end

return RoactRodux.connect(mapStateToProps, mapDispatchToProps)(PlayerDropDownWrapper)