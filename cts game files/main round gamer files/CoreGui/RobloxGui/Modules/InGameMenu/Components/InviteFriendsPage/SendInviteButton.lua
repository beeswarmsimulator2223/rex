-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.InviteFriendsPage.SendInviteButton
-- Decompile time: 12.03 ms

local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent_3 = script.Parent.Parent.Parent
local InviteStatus = require(Parent_3.Resources.Constants).InviteStatus
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local v1 = Roact.PureComponent:extend("SendInviteButton")
v1.validateProps = t.strictInterface({
    onActivated = t.callback,
    animationBegun = t.callback,
    animationEnded = t.callback,
    userInviteStatus = t.optional(t.string),
})

local function linearTween(a1, a2, a3) -- Line: 47
    local v1 = (a3 - a2) / 30
    return (a1 - a2 / 30) / v1
end

local function isBetweenFrames(a1, a2, a3) -- Line: 52
    local v1 = false

    if a2 / 30 <= a1 then
        v1 = a1 <= a3 / 30
    end

    return v1
end

local u90 = {}

u90[InviteStatus.Pending] = function(a1, a2) -- Line: 57
    a2.sendTransparency(math.sin(6.283185307179586 * a1) * 0.375 + 0.375)
end

u90[InviteStatus.Success] = function(a1, a2, a3) -- Line: 66
    local v1 = false

    if a1 >= 0 then
        v1 = a1 <= 0.13333333333333333
    end

    if v1 then
        v1 = (a1 - 0) / 0.13333333333333333
        a2.sendTransparency(v1)
        a2.successTransparency(1 - v1)
        a2.successSize(0.75 + 0.75 * (1 - v1))

        return
    end

    v1 = false

    if a1 >= 0.13333333333333333 then
        v1 = a1 <= 0.3
    end

    if not v1 then
        a2.successSize(1)
        a3()

        return
    end

    a2.sendTransparency(1)
    a2.successTransparency(0)
    a2.successSize(0.75 + 0.25 * ((a1 - 0.13333333333333333) / 0.16666666666666666))
end

u90[InviteStatus.Failed] = function(a1, a2, a3) -- Line: 97
    local v1 = false

    if a1 >= 0 then
        v1 = a1 <= 0.06666666666666667
    end

    if not v1 then
        v1 = false

        if a1 >= 0.06666666666666667 then
            v1 = a1 <= 1.7333333333333334
        end

        if not v1 then
            v1 = false

            if a1 >= 1.7333333333333334 then
                v1 = a1 <= 1.9
            end

            if not v1 then
                a2.sendTransparency(0)
                a3()
            else
                a2.sendTransparency(1 - (a1 - 1.7333333333333334) / 0.16666666666666666)
            end
        else
            a2.sendTransparency(1)
        end
    else
        a2.sendTransparency((a1 - 0) / 0.13333333333333333)
    end

    v1 = false

    if a1 >= 0 then
        v1 = a1 <= 0.13333333333333333
    end

    if v1 then
        a2.failTransparency(1 - (a1 - 0) / 0.13333333333333333)
        return
    end

    v1 = false

    if a1 >= 0.13333333333333333 then
        v1 = a1 <= 1.4
    end

    if v1 then
        a2.failTransparency(0)

        v1 = a1 - 0.13333333333333333
        a2.failPos(-0.4 * 2.71828182846 ^ (-v1 * 8) * math.sin(v1 * 40))

        return
    end

    v1 = false

    if a1 >= 1.4 then
        v1 = a1 <= 1.5666666666666667
    end

    if not v1 then
        a2.failTransparency(1)
        return
    end

    a2.failPos(0)
    a2.failTransparency((a1 - 1.4) / 0.16666666666666666)
end

function v1.init(a1, a2) -- Line: 154; upvalues: Roact (val), InviteStatus (val)
    local v1, v2 = Roact.createBinding(0)
    local v3, v4 = Roact.createBinding(1)
    local v5, v6 = Roact.createBinding(1)
    local v7, v8 = Roact.createBinding(1)
    local v9, v10 = Roact.createBinding(0)
    a1.bindings = {
        sendTransparency = v1,
        successTransparency = v3,
        failTransparency = v5,
        successSize = v7:map(function(a1) -- Line: 166
            return UDim2.new(a1, 0, a1, 0)
        end),
        successScale = v7,
        failPos = v9:map(function(a1) -- Line: 170
            return UDim2.new(a1, 0, 0, 0)
        end),
    }
    a1.updateBindings = {
        sendTransparency = v2,
        successTransparency = v4,
        failTransparency = v6,
        successSize = v8,
        failPos = v10,
    }

    if a2.userInviteStatus == InviteStatus.Success then
        v4(0)
        v2(1)
    end
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 189
    -- upvalues: withFoundationOrUIBloxStyle (val), Roact (val), CursorType (val), InviteStatus (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), Icon (val), IconName (val), IconVariant (val)
    -- upvalues: IconSize (val), ImageSetLabel (val), Images (val)
    local props = self.props
    return withFoundationOrUIBloxStyle(
        function(a1) -- Line: 192
            return {
                Theme = {
                    IconEmphasis = {
                        Color = a1.Color.Content.Emphasis.Color3,
                        Transparency = a1.Color.Content.Emphasis.Transparency,
                    },
                },
                IconSize = a1.Size.Size_800,
            }
        end,
        function(a1)
            -- Line: 199
            -- upvalues: Roact (upval), a2 (val), CursorType (upval), props (val), InviteStatus (upval), self (val)
            -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), Icon (upval), IconName (upval)
            -- upvalues: IconVariant (upval), IconSize (upval), ImageSetLabel (upval), Images (upval)
            local createElement = Roact.createElement
            local v1 = {
                Selectable = false,
                Size = UDim2.new(0, 36, 0, 36),
                BackgroundTransparency = 1,
                Text = "",
                SelectionImageObject = a2(CursorType.InputFields),
            }

            v1[Roact.Event.Activated] = function()
                -- Line: 207
                -- upvalues: props (upval), InviteStatus (upval), self (upval)
                local v1 = props.userInviteStatus == InviteStatus.Pending
                local v2 = props.userInviteStatus == InviteStatus.Success

                if not self.renderSteppedConnection and not v1 and not v2 then
                    props.onActivated()
                end
            end

            local v2 = {}
            local v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = Images["icons/actions/friends/friendInvite"],
                        Size = UDim2.new(1, 0, 1, 0),
                        ImageColor3 = a1.Theme.IconEmphasis.Color,
                        ImageTransparency = self.bindings.sendTransparency,
                    }
                )
            else
                Roact.createElement(
                    Icon,
                    {
                        name = IconName.PersonArrowFromBottomRight,
                        variant = IconVariant.Regular,
                        size = IconSize.XXLarge,
                        style = self.bindings.sendTransparency:map(function(a1_2) -- Line: 220; upvalues: a1 (val)
                            return {
                                Color3 = a1.Theme.IconEmphasis.Color,
                                Transparency = a1_2,
                            }
                        end),
                    }
                )
            v2.SendLabel = v3
            v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = Images["icons/status/success"],
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        ImageColor3 = a1.Theme.IconEmphasis.Color,
                        ImageTransparency = self.bindings.successTransparency,
                        Size = self.bindings.successSize,
                    }
                )
            else
                Roact.createElement(
                    Icon,
                    {
                        name = IconName.CheckLarge,
                        variant = IconVariant.Filled,
                        size = self.bindings.successScale:map(function(a1_2) -- Line: 236; upvalues: a1 (val)
                            return a1.IconSize * a1_2
                        end),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        style = self.bindings.successTransparency:map(function(a1_2) -- Line: 241; upvalues: a1 (val)
                            return {
                                Color3 = a1.Theme.IconEmphasis.Color,
                                Transparency = a1_2,
                            }
                        end),
                    }
                )
            v2.SuccessLabel = v3
            v3 = if not FFlagCoreUiMigrateUIBloxToFoundation then
                Roact.createElement(
                    ImageSetLabel,
                    {
                        BackgroundTransparency = 1,
                        Image = Images["icons/status/alert"],
                        Size = UDim2.new(1, 0, 1, 0),
                        ImageColor3 = a1.Theme.IconEmphasis.Color,
                        ImageTransparency = self.bindings.failTransparency,
                        Position = self.bindings.failPos,
                    }
                )
            else
                Roact.createElement(
                    Icon,
                    {
                        name = IconName.TriangleExclamation,
                        variant = IconVariant.Filled,
                        size = IconSize.XXLarge,
                        style = self.bindings.failTransparency:map(function(a1_2) -- Line: 260; upvalues: a1 (val)
                            return {
                                Color3 = a1.Theme.IconEmphasis.Color,
                                Transparency = a1_2,
                            }
                        end),
                        Position = self.bindings.failPos,
                    }
                )
            v2.FailLabel = v3

            return createElement("TextButton", v1, v2)
        end
    )
end

function v1.render(a1) -- Line: 278; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 279; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

function v1.didUpdate(a1, a2) -- Line: 284; upvalues: u90 (val)
    if a1.props.userInviteStatus and a1.props.userInviteStatus ~= a2.userInviteStatus then
        a1:playAnimation(u90[a1.props.userInviteStatus])
    end
end

function v1.didMount(a1) -- Line: 290; upvalues: u90 (val)
    if a1.props.userInviteStatus then
        a1:playAnimation(u90[a1.props.userInviteStatus])
    end
end

function v1:playAnimation(a2) -- Line: 296; upvalues: RunService (val)
    self.animationStartTime = tick()
    self.animationFunction = a2

    if not self.renderSteppedConnection then
        self.renderSteppedConnection = RunService.RenderStepped:Connect(function() -- Line: 301; upvalues: self (val)
            self.animationFunction(
                tick() - self.animationStartTime,
                self.updateBindings,
                function() -- Line: 302; upvalues: self (upval)
                    self:stopAnimation()
                end
            )
        end)
        self.props.animationBegun()
    end
end

function v1:stopAnimation() -- Line: 310
    if self.renderSteppedConnection then
        self.renderSteppedConnection:Disconnect()

        self.renderSteppedConnection = nil
        self.props.animationEnded()
    end
end

function v1.willUnmount(a1) -- Line: 318
    a1:stopAnimation()
end

return v1