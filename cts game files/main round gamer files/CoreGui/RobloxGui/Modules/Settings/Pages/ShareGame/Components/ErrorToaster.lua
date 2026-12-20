-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ErrorToaster
-- Decompile time: 4.50 ms

local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Constants = require(ShareGame.Constants)
local StoppedToastTimer = require(ShareGame.Actions.StoppedToastTimer)
local Theme = require(RobloxGui.Modules.Settings.Theme)
local InviteStatus = Constants.InviteStatus
local u48 = require(ShareGame.getTranslator)()
local v1 = Roact.PureComponent:extend("ErrorToaster")

function v1:restartTimer() -- Line: 26; upvalues: RunService (val)
    if not self.timerConnection then
        self.timerConnection = RunService.RenderStepped:Connect(function() -- Line: 28; upvalues: self (val)
            local failedInvites = self.props.failedInvites

            if #failedInvites == 0 then
                self:stopTimer()
                return
            end

            if failedInvites[#failedInvites].timeStamp + 4 < tick() then
                self:stopTimer()
            end
        end)
    end
end

function v1:stopTimer() -- Line: 47
    if self.timerConnection then
        self.timerConnection:Disconnect()

        self.timerConnection = nil
    end

    self.props.stoppedTimerDispatch()
end

function v1.didUpdate(a1) -- Line: 56
    if #a1.props.failedInvites ~= 0 then
        a1:restartTimer()
    end
end

function v1.render(a1) -- Line: 64; upvalues: Constants (val), InviteStatus (val), Roact (val), Theme (val), u48 (val)
    local deviceLayout = a1.props.deviceLayout
    local failedInvites = a1.props.failedInvites
    local TOAST_HEIGHT = Constants.LayoutSpecific[deviceLayout].TOAST_HEIGHT

    if #failedInvites == 0 then
        return
    end

    local status = failedInvites[#failedInvites].status

    if status == InviteStatus.Moderated then
        return Roact.createElement(
            "ScreenGui",
            {DisplayOrder = 2, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
            {
                ToastFrame = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0.5, 0),
                        BackgroundColor3 = Constants.Color.RED,
                        Position = UDim2.new(0.5, 0, 0, 0),
                        Size = UDim2.new(0.5, 0, 0, TOAST_HEIGHT),
                    },
                    {
                        InnerTextPadding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 6),
                                PaddingRight = UDim.new(0, 6),
                            }
                        ),
                        ToastText = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold"),
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = u48:FormatByKey("Feature.SettingsHub.Label.ModeratedInviteError"),
                                TextColor3 = Constants.Color.WHITE,
                                TextSize = Theme.textSize(16),
                            }
                        ),
                    }
                ),
            }
        )
    end

    if status == InviteStatus.Failed then
        return Roact.createElement(
            "ScreenGui",
            {DisplayOrder = 2, ZIndexBehavior = Enum.ZIndexBehavior.Sibling},
            {
                ToastFrame = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0.5, 0),
                        BackgroundColor3 = Constants.Color.RED,
                        Position = UDim2.new(0.5, 0, 0, 0),
                        Size = UDim2.new(0.5, 0, 0, TOAST_HEIGHT),
                    },
                    {
                        InnerTextPadding = Roact.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, 6),
                                PaddingRight = UDim.new(0, 6),
                            }
                        ),
                        ToastText = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                Font = Theme.font(Enum.Font.SourceSansSemibold, "Semibold"),
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = u48:FormatByKey("Feature.SettingsHub.Label.GameInviteError"),
                                TextColor3 = Constants.Color.WHITE,
                                TextSize = Theme.textSize(16),
                            }
                        ),
                    }
                ),
            }
        )
    end
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 113
        return {
            deviceLayout = a1.DeviceInfo.DeviceLayout,
            failedInvites = a1.Toasts.failedInvites,
        }
    end,
    function(a1) -- Line: 120; upvalues: StoppedToastTimer (val)
        return {
            stoppedTimerDispatch = function() -- Line: 122; upvalues: a1 (val), StoppedToastTimer (upval)
                a1(StoppedToastTimer())
            end,
        }
    end
)(v1)