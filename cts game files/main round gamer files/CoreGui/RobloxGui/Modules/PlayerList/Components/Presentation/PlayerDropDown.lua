-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.PlayerDropDown
-- Decompile time: 14.30 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Otter = require(CorePackages.Packages.Otter)
local UIBlox = require(CorePackages.Packages.UIBlox)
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
local FFlagPlayerListReduceRerenders = require(Parent_2.Flags.FFlagPlayerListReduceRerenders)
local UnblockPlayer = require(Parent_2.Thunks.UnblockPlayer)
local RequestFriendship = require(Parent_2.Thunks.RequestFriendship)
local SetPlayerIsBlocked = require(Parent_2.Actions.SetPlayerIsBlocked)
local v1 = Roact.PureComponent:extend("PlayerDropDown")
local FFlagStandardizeSafetyIcon = require(CorePackages.Workspace.Packages.SharedFlags).FFlagStandardizeSafetyIcon
v1.validateProps = t.strictInterface({
    positionY = t.number,
    minPositionBoundY = t.number,
    maxPositionBoundY = t.number,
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
    subjectToChinaPolicies = t.boolean,
    closeDropDown = t.callback,
    blockPlayerSuccess = t.callback,
    unblockPlayer = t.callback,
    requestFriendship = t.callback,
})

function v1.init(a1) -- Line: 72; upvalues: Roact (val), Otter (val)
    a1.innerFrameRef = Roact.createRef()
    a1.motorOptions = {dampingRatio = 1, frequency = 4}
    a1.motor = Otter.createSingleMotor(1)

    a1.motor:onStep(function(a1_2) -- Line: 82; upvalues: a1 (val)
        local current = a1.innerFrameRef.current

        if current then
            if a1_2 ~= 1 then
                current.Visible = true
            else
                current.Visible = false
            end

            current.Position = UDim2.new(a1_2, 0, 0, 0)
        end
    end)

    a1.dropDownPosition = 0
end

function v1:createFriendButton(a2) -- Line: 98; upvalues: Roact (val), FriendDropDownButton (val)
    return Roact.createElement(
        FriendDropDownButton,
        {
            layoutOrder = 1,
            contentVisible = true,
            playerRelationship = a2,
            selectedPlayer = self.props.selectedPlayer,
            dropDownOpen = self.props.isVisible,
            requestFriendship = self.props.requestFriendship,
        }
    )
end

function v1:createBlockButton(a2)
    -- Line: 110
    -- upvalues: RobloxTranslator (val), Images (val), Roact (val), DropDownButton (val), onBlockButtonActivated (val)
    local selectedPlayer = self.props.selectedPlayer
    return Roact.createElement(
        DropDownButton,
        {
            layoutOrder = 4,
            lastButton = false,
            forceShowOptions = false,
            text = a2.isBlocked and (RobloxTranslator:FormatByKey("InGame.PlayerDropDown.UnBlock"))
                or (RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Block")),
            icon = Images["icons/actions/block"],
            onActivated = function()
                -- Line: 122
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
                        onBlockingSuccess = function() -- Line: 127; upvalues: self (upval), selectedPlayer (upval)
                            self.props.blockPlayerSuccess(selectedPlayer)
                        end,
                    }
                )
            end,
        }
    )
end

function v1:createReportButton()
    -- Line: 136
    -- upvalues: FFlagStandardizeSafetyIcon (val), Images (val), Roact (val), DropDownButton (val)
    -- upvalues: RobloxTranslator (val), isNewInGameMenuEnabled (val), RobloxGui (val)
    local selectedPlayer = self.props.selectedPlayer
    return Roact.createElement(
        DropDownButton,
        {
            layoutOrder = 5,
            lastButton = true,
            forceShowOptions = false,
            text = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Report"),
            icon = if not FFlagStandardizeSafetyIcon then Images["icons/actions/feedback"] else "Flag",
            onActivated = function()
                -- Line: 149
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

function v1:createInspectButton()
    -- Line: 163
    -- upvalues: Images (val), Roact (val), DropDownButton (val), RobloxTranslator (val), LocalPlayer (val)
    -- upvalues: GuiService (val)
    local selectedPlayer = self.props.selectedPlayer
    return Roact.createElement(
        DropDownButton,
        {
            layoutOrder = 3,
            forceShowOptions = false,
            text = RobloxTranslator:FormatByKey("InGame.PlayerDropDown.Examine"),
            icon = Images["icons/actions/zoomIn"],
            lastButton = selectedPlayer == LocalPlayer,
            onActivated = function() -- Line: 173; upvalues: GuiService (upval), selectedPlayer (val), self (val)
                GuiService:InspectPlayerFromUserIdWithCtx(selectedPlayer.UserId, "leaderBoard")
                self.props.closeDropDown()
            end,
        }
    )
end

function v1.render(a1)
    -- Line: 180
    -- upvalues: WithLayoutValues (val), Roact (val), DropDownPlayerHeader (val), LocalPlayer (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 181
        -- upvalues: a1 (val), Roact (upval), DropDownPlayerHeader (upval), LocalPlayer (upval)
        local selectedPlayer = a1.props.selectedPlayer

        if selectedPlayer and not a1.props.isTenFootInterface then
            local v1 = {
                UIListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        Padding = UDim.new(0, a1_2.DropDownButtonPadding),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
            v1.PlayerHeader = Roact.createElement(
                DropDownPlayerHeader,
                {player = a1.props.selectedPlayer}
            )
            local v2 = a1_2.DropDownButtonPadding + a1_2.DropDownHeaderSizeY
            local playerRelationship = a1.props.playerRelationship

            if selectedPlayer ~= LocalPlayer then
                if not playerRelationship.isBlocked then
                    v1.FriendButton = a1:createFriendButton(playerRelationship)
                    v2 = v2 + a1_2.DropDownButtonPadding + a1_2.DropDownButtonSizeY
                end

                v1.BlockButton = a1:createBlockButton(playerRelationship)
                v2 = v2 + a1_2.DropDownButtonPadding + a1_2.DropDownButtonSizeY
                v1.ReportButton = a1:createReportButton()
                v2 = v2 + a1_2.DropDownButtonPadding + a1_2.DropDownButtonSizeY
            end

            if a1.props.inspectMenuEnabled then
                v1.InspectButton = a1:createInspectButton()
                v2 = v2 + a1_2.DropDownButtonPadding + a1_2.DropDownButtonSizeY
            end

            v2 = v2 - a1_2.DropDownButtonPadding
            local v3 = a1.dropDownPosition
                + (a1_2.DropDownHeaderBackgroundSize - a1_2.DropDownHeaderSizeY)

            if a1.props.maxPositionBoundY < v3 + v2 then
                v3 = v3 - (v3 + v2 - a1.props.maxPositionBoundY)
            elseif v3 < a1.props.minPositionBoundY then
                v3 = v3 + (a1.props.minPositionBoundY - v3)
            end

            local createElement_3 = Roact.createElement
            local v4 = {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                LayoutOrder = a1.props.layoutOrder,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(0, 0, 0, v3),
                Size = UDim2.new(0, a1_2.PlayerDropDownSizeX + a1_2.PlayerDropDownOffset, 0, v2),
            }
            local v5 = {}
            local createElement_4 = Roact.createElement
            local v6 = {
                Size = UDim2.new(1, -a1_2.PlayerDropDownOffset, 1, 0),
                BackgroundTransparency = 1,
                ClipsDescendants = true,
            }
            v6[Roact.Ref] = a1.innerFrameRef
            v5.InnerFrame = createElement_4("Frame", v6, v1)

            return createElement_3("Frame", v4, v5)
        end

        return nil
    end)
end

function v1:getDropDownPosition() -- Line: 255
    if self.props.isVisible and self.props.contentsVisible then
        return 0
    end

    return 1
end

function v1.didMount(a1) -- Line: 262; upvalues: Otter (val)
    local v1 = a1:getDropDownPosition()
    a1.motor:start()
    a1.motor:setGoal((Otter.spring(v1, a1.motorOptions)))
end

function v1.willUpdate(a1, a2, a3) -- Line: 268
    a1.dropDownPosition = a2.positionY
end

function v1.didUpdate(a1, a2, a3) -- Line: 272; upvalues: Otter (val)
    if a2.selectedPlayer ~= a1.props.selectedPlayer then
        a1.motor:setGoal((Otter.instant(1)))
        a1.motor:step(0)
    end

    a1.motor:setGoal((Otter.spring(a1:getDropDownPosition(), a1.motorOptions)))
end

function v1.willUnmount(a1) -- Line: 282
    a1.motor:destroy()
end

local function mapStateToProps(a1) -- Line: 286
    local selectedPlayer = a1.playerDropDown.selectedPlayer
    local isVisible = a1.playerDropDown.isVisible and a1.displayOptions.isVisible

    return {
        selectedPlayer = selectedPlayer,
        isVisible = isVisible,
        playerRelationship = selectedPlayer and a1.playerRelationship[selectedPlayer.UserId],
        inspectMenuEnabled = a1.displayOptions.inspectMenuEnabled,
        isTenFootInterface = a1.displayOptions.isTenFootInterface,
        subjectToChinaPolicies = a1.displayOptions.subjectToChinaPolicies,
    }
end

local function mapDispatchToProps(a1)
    -- Line: 300
    -- upvalues: ClosePlayerDropDown (val), SetPlayerIsBlocked (val), UnblockPlayer (val), RequestFriendship (val)
    return {
        closeDropDown = function() -- Line: 302; upvalues: a1 (val), ClosePlayerDropDown (upval)
            return a1(ClosePlayerDropDown())
        end,
        blockPlayerSuccess = function(a1_2) -- Line: 306; upvalues: a1 (val), SetPlayerIsBlocked (upval)
            a1(SetPlayerIsBlocked(a1_2, true))
        end,
        unblockPlayer = function(a1_2) -- Line: 310; upvalues: a1 (val), UnblockPlayer (upval)
            return a1(UnblockPlayer(a1_2))
        end,
        requestFriendship = function(a1_2, a2) -- Line: 314; upvalues: a1 (val), RequestFriendship (upval)
            return a1(RequestFriendship(a1_2))
        end,
    }
end

if FFlagPlayerListReduceRerenders then
    return React.memo(RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v1))
end

return RoactRodux.UNSTABLE_connect2(mapStateToProps, mapDispatchToProps)(v1)