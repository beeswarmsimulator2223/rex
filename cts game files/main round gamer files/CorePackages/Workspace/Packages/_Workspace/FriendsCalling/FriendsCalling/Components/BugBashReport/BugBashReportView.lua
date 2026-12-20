-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Components.BugBashReport.BugBashReportView
-- Decompile time: 14.22 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local GuiService = game:GetService("GuiService")
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FFlagFriendsCallingBugBashReportInChat = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)

require(Parent.ReactFocusNavigation)

local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Checkbox = Foundation.Checkbox
local InputSize = Foundation.Enums.InputSize
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local View = Foundation.View
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local u45 = Vector2.new(420, 560)
local u46 = {}
u46[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u46[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack

local function renderParticipants(a1)
    -- Line: 56
    -- upvalues: React (val), Text (val), Checkbox (val), InputSize (val), View (val)
    -- types: a1: table
    local v1

    if #a1.participants == 0 then
        return React.createElement(
            Text,
            {
                tag = "auto-xy text-body-medium content-muted",
                LayoutOrder = 2,
                Text = if a1.recentCallCount ~= 0 then "No one listed in the recent calls" else "No recent calls",
            }
        )
    end

    local v2 = {}

    for i, j in a1.participants do
        v1 = ("Participant%*"):format(j.userId)
        v2[v1] = (React.createElement(
            Checkbox,
            {
                label = j.label,
                hint = j.hint,
                isChecked = j.isChecked,
                onActivated = j.onToggled,
                size = InputSize.Small,
                testId = ("friends-calling-bug-bash-participant-%*"):format(j.userId),
                LayoutOrder = i,
            }
        ))
    end

    return React.createElement(
        View,
        {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2},
        v2
    )
end

local function renderForm(a1)
    -- Line: 84
    -- upvalues: React (val), Text (val), TextArea (val), View (val), renderParticipants (val), Button (val)
    -- upvalues: ButtonVariant (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        React.Fragment,
        nil,
        {
            Summary = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                    LayoutOrder = 2,
                    Text = ("Sends your last %* calls and your last 2 client logs to Backtrace."):format(a1.recentCallCount),
                }
            ),
            Description = React.createElement(
                TextArea,
                {
                    label = "What went wrong?",
                    placeholder = "What you did, what you expected, and what happened",
                    numLines = 4,
                    testId = "friends-calling-bug-bash-description",
                    LayoutOrder = 3,
                    text = a1.description,
                    onChanged = a1.onDescriptionChanged,
                    width = UDim.new(1, 0),
                }
            ),
            Participants = React.createElement(
                View,
                {tag = "col gap-small size-full-0 auto-y", LayoutOrder = 4},
                {
                    Heading = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-title-small content-emphasis",
                            Text = "Who had trouble?",
                            LayoutOrder = 1,
                        }
                    ),
                    List = renderParticipants(a1),
                }
            ),
            Error = if not a1.errorText then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-system-alert",
                        LayoutOrder = 5,
                        Text = a1.errorText,
                    }
                ),
            Actions = React.createElement(
                View,
                {tag = "row gap-medium size-full-0 auto-y", LayoutOrder = 6},
                {
                    Cancel = React.createElement(
                        Button,
                        {
                            text = "Cancel",
                            testId = "friends-calling-bug-bash-cancel",
                            LayoutOrder = 1,
                            variant = ButtonVariant.Standard,
                            onActivated = a1.onClose,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        }
                    ),
                    Submit = React.createElement(
                        Button,
                        {
                            text = "Submit",
                            testId = "friends-calling-bug-bash-submit",
                            LayoutOrder = 2,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onSubmit,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        }
                    ),
                }
            ),
        }
    )
end

local function renderSubmitted(a1, a2)
    -- Line: 143
    -- upvalues: React (val), Text (val), View (val), Button (val), ButtonVariant (val), Foundation (val)
    -- types: a1: table, a2: string
    return React.createElement(
        React.Fragment,
        nil,
        {
            Sent = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
                    testId = "friends-calling-bug-bash-sent",
                    LayoutOrder = 2,
                    Text = ("Sent! Report ID: %*"):format(a2),
                }
            ),
            Actions = React.createElement(
                View,
                {tag = "row size-full-0 auto-y", LayoutOrder = 3},
                {
                    Done = React.createElement(
                        Button,
                        {
                            text = "Done",
                            testId = "friends-calling-bug-bash-done",
                            variant = ButtonVariant.Emphasis,
                            onActivated = a1.onClose,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                        }
                    ),
                }
            ),
        }
    )
end

local function getIsSelectionEmpty() -- Line: 169; upvalues: GuiService (val)
    local SelectedCoreObject = GuiService.SelectedCoreObject
    local v1 = true

    if SelectedCoreObject ~= nil then
        v1 = not SelectedCoreObject:IsDescendantOf(game)
    end

    return v1
end

local function BugBashReportPanel(a1)
    -- Line: 175
    -- upvalues: React (val), FocusNavigationEventNameEnum (val), InputHandlers (val), getIsSelectionEmpty (val)
    -- upvalues: GuiService (val), FocusNavigationUtils (val), FocusNavigableSurfaceIdentifierEnum (val), u46 (val)
    -- upvalues: View (val), ScrollView (val), u45 (val), Text (val), renderSubmitted (val), renderForm (val)
    -- types: a1: table
    local onClose = a1.onClose
    local v1 = {onClose}
    local v2 = React.useMemo(
        function() -- Line: 177; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), onClose (val)
            local v1 = {}
            v1[FocusNavigationEventNameEnum.NavigateBack] = {
                handler = InputHandlers.onRelease(function(a1) -- Line: 180; upvalues: onClose (upval)
                    onClose()
                    a1:cancel()
                end),
            }

            return v1
        end,
        v1
    )
    local v3, u12 = React.useState(getIsSelectionEmpty)

    React.useEffect(
        function() -- Line: 192; upvalues: GuiService (upval), u12 (val)
            local update
            local u5 = nil

            function update() -- Line: 194; upvalues: u5 (ref), GuiService (upval), update (val), u12 (upval)
                if u5 then
                    u5:Disconnect()

                    u5 = nil
                end

                local SelectedCoreObject = GuiService.SelectedCoreObject

                if SelectedCoreObject then
                    u5 = SelectedCoreObject.AncestryChanged:Connect(update)
                end

                local v1 = u12
                local SelectedCoreObject_2 = GuiService.SelectedCoreObject
                local v2 = true

                if SelectedCoreObject_2 ~= nil then
                    v2 = not SelectedCoreObject_2:IsDescendantOf(game)
                end

                v1(v2)
            end

            if u5 then
                u5:Disconnect()

                u5 = nil
            end

            local SelectedCoreObject = GuiService.SelectedCoreObject

            if SelectedCoreObject then
                u5 = SelectedCoreObject.AncestryChanged:Connect(update)
            end

            local v1 = u12
            local SelectedCoreObject_2 = GuiService.SelectedCoreObject
            local v2 = true

            if SelectedCoreObject_2 ~= nil then
                v2 = not SelectedCoreObject_2:IsDescendantOf(game)
            end

            v1(v2)

            local u37 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(update)

            return function() -- Line: 207; upvalues: u37 (val), u5 (ref)
                u37:Disconnect()

                if u5 then
                    u5:Disconnect()
                end
            end
        end,
        {}
    )

    local v4 = FocusNavigationUtils.useFocusRoot({
        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
        isAutoFocusRoot = a1.isAutoFocusRoot and v3,
        eventMap = u46,
        eventHandlers = v2,
    })
    local createElement = React.createElement
    local v5 = {
        tag = "size-full",
        testId = "friends-calling-bug-bash-focus-root",
        ref = v4,
        selectionGroup = {
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
            SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
            SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
            SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        },
    }
    local v6 = {
        Backdrop = React.createElement(
            View,
            {
                tag = "size-full bg-over-media-300",
                testId = "friends-calling-bug-bash-backdrop",
                selection = {Selectable = false},
                onActivated = onClose,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {
        ZIndex = 2,
        tag = "position-center-center anchor-center-center padding-large radius-large bg-surface-100",
        testId = "friends-calling-bug-bash-panel",
        Size = UDim2.fromScale(0.9, 0.8),
        sizeConstraint = {MaxSize = u45},
        scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y,
        },
        layout = {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 12),
            SortOrder = Enum.SortOrder.LayoutOrder,
        },
    }
    local v8 = {
        Title = React.createElement(
            Text,
            {
                tag = "auto-xy text-title-large content-emphasis",
                Text = "Report a calling bug",
                LayoutOrder = 1,
            }
        ),
    }
    local v9 = if not a1.submittedReportId then
        renderForm(a1)
    else
        renderSubmitted(a1, a1.submittedReportId)
    v8.Body = v9
    v6.Panel = createElement_3(ScrollView, v7, v8)

    return createElement(View, v5, v6)
end

return function(a1)
    -- Line: 274
    -- upvalues: React (val), FFlagFriendsCallingBugBashReportInChat (val), Button (val), ButtonVariant (val)
    -- upvalues: InputSize (val), BugBashReportPanel (val)
    -- types: a1: table
    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = a1.displayOrder,
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            [React.Tag] = "data-testid=friends-calling-bug-bash-screen",
        },
        {
            OpenButton = if a1.isOpen then
                nil
            else
                if not FFlagFriendsCallingBugBashReportInChat then
                    React.createElement(
                        Button,
                        {
                            text = "Report bug",
                            icon = "bug",
                            testId = "friends-calling-bug-bash-open",
                            variant = ButtonVariant.Utility,
                            size = InputSize.Small,
                            onActivated = a1.onOpen,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = UDim2.new(0, 8, 0.5, 0),
                        }
                    )
                else
                    nil,
            Panel = if not a1.isOpen then nil else React.createElement(BugBashReportPanel, a1),
        }
    )
end