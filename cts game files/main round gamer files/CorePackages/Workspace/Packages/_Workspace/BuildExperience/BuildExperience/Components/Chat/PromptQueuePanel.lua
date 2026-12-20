-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.PromptQueuePanel
-- Decompile time: 64.29 ms

local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)

require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local promptQueueDrag = require(script.Parent.promptQueueDrag)
local Menu = Foundation.Menu
local useMeasurableRef = Foundation.Hooks.useMeasurableRef
local View = Foundation.View

local function noop() -- Line: 83
end

local function oneLine(a1) -- Line: 85; types: a1: string
    return (string.gsub(a1, "%s*\n%s*", " "))
end

local function rowLabel(a1) -- Line: 90
    local v1 = string.gsub(a1.text, "%s*\n%s*", " ")
    local v2 = a1.attachmentCount or 0

    if string.match(v1, "^%s*$") ~= nil and v2 > 0 then
        if v2 == 1 then
            return "1 attachment"
        end

        return (("%* attachments"):format(v2))
    end

    return v1
end

local function defaultMaxVisibleRows() -- Line: 100; upvalues: UserInputService (val)
    local MouseEnabled = UserInputService.MouseEnabled and not UserInputService.TouchEnabled

    if MouseEnabled then
        return 8
    end

    return 5
end

local function isPointerStart(a1) -- Line: 105; types: a1: userdata
    local v1 = true

    if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
        v1 = a1.UserInputType == Enum.UserInputType.Touch
    end

    return v1
end

local function itemRow(a1)
    -- Line: 156
    -- upvalues: Foundation (val), React (val), View (val), Menu (val)
    -- types: a1: table
    local v1
    local Enums = Foundation.Enums
    local item = a1.item
    local v2 = ("PromptQueuePanel.Item.%*"):format(item.id)
    local v3 = item.attachmentCount or 0
    local v4 = string.match(item.text, "^%s*$") == nil
    local v5 = string.gsub(item.text, "%s*\n%s*", " ")
    local v6 = item.attachmentCount or 0
    local v7 = if string.match(v5, "^%s*$") == nil then
        v5
    else
        if not (v6 > 0) then v5 else if v6 ~= 1 then ("%* attachments"):format(v6) else "1 attachment"
    v5 = if not v4 or not (v3 > 0) then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-y-center gap-xxsmall auto-xy",
                testId = ("%*.Attachments"):format(v2),
            },
            {
                Icon = React.createElement(
                    Foundation.Icon,
                    {
                        LayoutOrder = 1,
                        name = Enums.IconName.Image,
                        size = Enums.IconSize.XSmall,
                    }
                ),
                Count = React.createElement(
                    Foundation.Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-caption-medium content-muted",
                        Text = tostring(v3),
                        testId = ("%*.AttachmentCount"):format(v2),
                    }
                ),
            }
        )
    v6 = if v4 or not (v3 > 0) then
        nil
    else
        React.createElement(
            Foundation.Icon,
            {
                LayoutOrder = 0,
                name = Enums.IconName.Image,
                size = Enums.IconSize.XSmall,
            }
        )
    local createElement_5 = React.createElement
    local v8 = {
        LayoutOrder = 1,
        tag = "row align-y-center gap-xsmall padding-x-medium",
        ref = a1.anchorRef,
        Size = UDim2.new(1, 0, 0, 32),
        testId = ("%*.Line"):format(v2),
    }
    local v9 = {}
    local createElement_6 = React.createElement
    local v10 = {
        LayoutOrder = 1,
        tag = "grow row align-y-center",
        Size = UDim2.new(0, 0, 0, 32),
        testId = ("%*.Body"):format(v2),
    }
    local v11 = {Leading = v6}
    local v12 = if not a1.isLoading then
        React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                Text = v7,
                tag = "fill auto-y text-body-small text-truncate-end text-align-x-left "
                    .. (if not a1.isBusy then "content-default" else "content-muted"),
                testId = ("%*.Text"):format(v2),
            }
        )
    else
        React.createElement(
            Foundation.Skeleton,
            {
                LayoutOrder = 1,
                Size = UDim2.new(0.6, 0, 0, 12),
                radius = Enums.Radius.Small,
                testId = ("%*.Loading"):format(v2),
            }
        )
    v11.Text = v12
    v9.Body = createElement_6(View, v10, v11)
    v9.Attachments = v5

    if not a1.isHovered or a1.isDragged or a1.isBusy then
        v1 = nil
    else
        v1 = React.createElement(
            View,
            {
                LayoutOrder = 3,
                ZIndex = 3,
                tag = "row align-y-center gap-xsmall auto-xy",
                ref = a1.actionsRef,
                testId = ("%*.Actions"):format(v2),
            },
            {
                Edit = if a1.onEdit == nil then
                    nil
                else
                    React.createElement(
                        Foundation.IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            icon = Enums.IconName.Pencil,
                            size = Enums.InputSize.XSmall,
                            variant = Enums.ButtonVariant.Utility,
                            isDisabled = a1.isEditDisabled,
                            onActivated = a1.onEdit,
                            testId = ("%*.Edit"):format(v2),
                        }
                    ),
                SendNow = if a1.onSteer == nil then
                    nil
                else
                    React.createElement(
                        Foundation.IconButton,
                        {
                            LayoutOrder = 2,
                            isCircular = true,
                            icon = Enums.IconName.CircleArrowUp,
                            size = Enums.InputSize.XSmall,
                            variant = Enums.ButtonVariant.Utility,
                            onActivated = a1.onSteer,
                            testId = ("%*.SendNow"):format(v2),
                        }
                    ),
                Remove = if a1.onRemove == nil then
                    nil
                else
                    React.createElement(
                        Foundation.IconButton,
                        {
                            LayoutOrder = 3,
                            isCircular = true,
                            icon = Enums.IconName.XSmall,
                            size = Enums.InputSize.XSmall,
                            variant = Enums.ButtonVariant.Utility,
                            onActivated = a1.onRemove,
                            testId = ("%*.Remove"):format(v2),
                        }
                    ),
            }
        )
    end

    v9.Actions = v1
    local v13 = createElement_5(View, v8, v9)
    local createElement_13 = React.createElement
    v9 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2}

    v9[React.Event.InputBegan] = function(a1_2, a2)
        -- Line: 277
        -- upvalues: a1 (val)
        -- types: a1_2: userdata, a2: userdata
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.onHoverChanged(true)
            return
        end

        local current = a1.actionsRef.current
        local v1 = false

        if current ~= nil then
            v1 = false

            if current.AbsolutePosition.X <= a2.Position.X then
                v1 = a2.Position.X
                    <= current.AbsolutePosition.X + current.AbsoluteSize.X
            end
        end

        if not v1 then
            a1.onInputBegan(a2)
        end
    end

    v9[React.Event.InputEnded] = function(a1_2, a2)
        -- Line: 290
        -- upvalues: a1 (val)
        -- types: a1_2: userdata, a2: userdata
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.onHoverChanged(false)
        end
    end

    local v14 = createElement_13("Frame", v9)
    local createElement_14 = React.createElement
    v1 = {
        LayoutOrder = 2,
        ref = a1.menuFocusRootRef,
        testId = ("--build-experience-menu-prompt-queue-item-%*"):format(a1.item.id),
        anchorRef = a1.menuAnchorRef,
    }
    local End = if not a1.isMenuAlignEnd then
        Enums.PopoverAlign.Start
    else
        Enums.PopoverAlign.End
    v1.align = End
    v1.isOpen = a1.isMenuOpen
    v1.items = a1.menuItems
    v1.onActivated = a1.onMenuActivated
    v1.onPressedOutside = a1.onMenuClosed
    v1.side = Enums.PopoverSide.Bottom
    v1.size = Enums.InputSize.Medium
    v8 = createElement_14(Menu, v1)

    if a1.dragTop ~= nil then
        return React.createElement(
            View,
            {
                Position = UDim2.fromOffset(0, a1.dragTop),
                Size = UDim2.new(1, 0, 0, 32),
                ZIndex = if not a1.isDragged then 1 else 10,
                tag = if not a1.isDragged then nil else "radius-medium bg-shift-300",
                testId = v2,
            },
            {Line = v13, Surface = v14, Menu = v8}
        )
    end

    v9 = nil

    if a1.isHeld then
        v9 = "radius-medium bg-shift-300"
    elseif a1.isPressed or a1.isMenuOpen then
        v9 = "radius-medium bg-shift-200"
    elseif a1.isHovered then
        v9 = "radius-medium bg-shift-100"
    end

    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(1, 0, 0, 32),
            tag = v9,
            testId = v2,
        },
        {Line = v13, Surface = v14, Menu = v8}
    )
end

local function menuItemsOf(a1, a2, a3, a4)
    -- Line: 342
    -- upvalues: Foundation (val)
    -- types: a1: boolean, a2: boolean, a3: boolean, a4: boolean
    local v1 = {}

    if a1 then
        table.insert(
            v1,
            {
                id = "send-now",
                text = "Send now",
                icon = Foundation.Enums.IconName.CircleArrowUp,
            }
        )
    end

    if a2 then
        table.insert(
            v1,
            {
                id = "edit",
                text = "Edit",
                icon = Foundation.Enums.IconName.Pencil,
                isDisabled = a3,
            }
        )
    end

    if a4 then
        table.insert(
            v1,
            {id = "remove", text = "Remove", icon = Foundation.Enums.IconName.XSmall}
        )
    end

    return v1
end

local function isHeaderLoadingOf(a1, a2, a3) -- Line: 370; types: a2: boolean
    local v1 = false

    if a1 ~= nil then
        v1 = not a2

        if v1 then
            v1 = false

            if a3 ~= nil then
                v1 = a1.itemId == a3.id
            end
        end
    end

    return v1
end

local function headerTextOf(a1, a2, a3) -- Line: 375; types: a1: boolean, a2: boolean
    if a1 then
        if a2 then
            return "Tasks (Paused)"
        end

        return "Tasks"
    end

    if a3 == nil then
        return ""
    end

    local v1 = string.gsub(a3.text, "%s*\n%s*", " ")
    local v2 = a3.attachmentCount or 0

    if string.match(v1, "^%s*$") ~= nil and v2 > 0 then
        if v2 == 1 then
            return "1 attachment"
        end

        return (("%* attachments"):format(v2))
    end

    return v1
end

local function headerLabelNode(a1) -- Line: 385; upvalues: React (val), Foundation (val); types: a1: table
    if a1.notice ~= nil then
        return React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 1,
                tag = "fill auto-y text-truncate-end text-align-x-left text-body-small content-muted",
                testId = "PromptQueuePanel.Notice",
                Text = a1.notice,
            }
        )
    end

    if a1.isLoading then
        return React.createElement(
            Foundation.Skeleton,
            {
                LayoutOrder = 1,
                testId = "PromptQueuePanel.Header.Loading",
                Size = UDim2.new(0.6, 0, 0, 12),
                radius = Foundation.Enums.Radius.Small,
            }
        )
    end

    return React.createElement(
        Foundation.Text,
        {
            LayoutOrder = 1,
            testId = "PromptQueuePanel.Header",
            Text = a1.text,
            tag = "fill auto-y text-truncate-end text-align-x-left "
                .. (if not a1.isOpen then
                    "text-body-small content-default"
                else
                    "text-title-small content-emphasis"),
        }
    )
end

local function trailingNode(a1) -- Line: 423; upvalues: Foundation (val), React (val), View (val); types: a1: table
    local Enums = Foundation.Enums

    if not a1.isPaused then
        if a1.isDispatching then
            return React.createElement(
                Foundation.Skeleton,
                {
                    LayoutOrder = 2,
                    testId = "PromptQueuePanel.Count.Loading",
                    Size = UDim2.fromOffset(40, 12),
                    radius = Enums.Radius.Small,
                }
            )
        end

        return React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 2,
                tag = "auto-xy text-caption-medium content-muted",
                testId = "PromptQueuePanel.Count",
                Text = a1.countLabel,
            }
        )
    end

    if a1.onResume == nil then
        return React.createElement(
            Foundation.Text,
            {
                LayoutOrder = 2,
                Text = "Paused",
                tag = "auto-xy text-caption-medium content-muted",
                testId = "PromptQueuePanel.PausedLabel",
            }
        )
    end

    local createElement_3 = React.createElement
    local v1 = {
        LayoutOrder = 2,
        tag = "auto-xy row align-y-center",
        testId = "PromptQueuePanel.Resume",
        onActivated = if not a1.isBusy then a1.onResume else nil,
    }
    local v2 = {}
    local v3 = if a1.busy == nil or a1.busy.kind ~= "resume" then
        React.createElement(
            Foundation.Text,
            {
                Text = "Resume",
                testId = "PromptQueuePanel.Resume.Label",
                tag = "auto-xy text-title-small " .. (if not a1.isBusy then "content-emphasis" else "content-muted"),
            }
        )
    else
        React.createElement(
            Foundation.Skeleton,
            {
                testId = "PromptQueuePanel.Resume.Loading",
                Size = UDim2.fromOffset(48, 12),
                radius = Enums.Radius.Small,
            }
        )
    v2.Label = v3

    return createElement_3(View, v1, v2)
end

return function(a1)
    -- Line: 470
    -- upvalues: Foundation (val), UserInputService (val), React (val), useMeasurableRef (val)
    -- upvalues: useClosableFocusRoot (val), FocusNavigationUtils (val), promptQueueDrag (val), menuItemsOf (val)
    -- upvalues: itemRow (val), trailingNode (val), View (val), headerLabelNode (val), noop (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local promptQueue = a1.promptQueue
    local v10 = Foundation.Hooks.useTokens()
    local maxVisibleRows = a1.maxVisibleRows

    if not maxVisibleRows then
        local MouseEnabled = UserInputService.MouseEnabled and not UserInputService.TouchEnabled
        maxVisibleRows = if not MouseEnabled then 5 else 8
    end

    local XXSmall = v10.Gap.XXSmall
    local v11 = 32 * maxVisibleRows + XXSmall * (maxVisibleRows - 1)
    local onMove = promptQueue.onMove
    local v12, u1497 = React.useState(false)
    local v13, u37 = React.useState(nil)
    local v14, u42 = React.useState(false)
    local v15, u47 = React.useState(nil)
    local u1552, u1563 = React.useState(nil)
    local u1574 = React.useRef(false)
    local u1585 = React.useRef(0)

    local function setMenuItemId(a1)
        -- Line: 489
        -- upvalues: u1574 (val), u1585 (val), u1563 (val)
        -- types: a1: string?
        if a1 == nil and u1574.current then
            u1585.current = os.clock()
        end

        u1574.current = a1 ~= nil
        u1563(a1)
    end

    local v16, u66 = React.useState(nil)
    local u1615 = useMeasurableRef(Vector2.zero, Vector2.zero)
    local v17, u75 = React.useState(false)
    local v18 = React.useCallback(
        function() -- Line: 500; upvalues: u1574 (val), u1585 (val), u1563 (val)
            if u1574.current then
                u1585.current = os.clock()
            end

            u1574.current = false
            u1563(nil)
        end,
        {}
    )
    local v19 = useClosableFocusRoot({
        surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
        isOpen = u1552 ~= nil,
        onClose = v18,
    })
    local u96 = React.useRef(nil)
    local u100 = React.useRef(nil)
    local u104 = React.useRef(false)
    local u108 = React.useRef(nil)
    local u112 = React.useRef(0)
    local u1672 = React.useRef(nil)
    local u1694 = React.useRef({})
    local v20 = React.useRef({})
    local v21 = {}
    local v22 = {}
    local u1948 = 0

    for i, j in promptQueue.items do
        table.insert(v21, j)
        table.insert(v22, j.id)

        if j.isPinned == true then
            u1948 = i
        end
    end

    local v23 = table.concat(v22, ",")
    local u147 = React.useRef(v22)
    u147.current = v22
    local u152 = React.useRef(onMove)
    u152.current = onMove
    local u156 = React.useRef(false)
    local u160 = React.useRef(false)
    u160.current = promptQueue.busy ~= nil
    local v24 = true

    if promptQueue.onSteer == nil then
        v24 = true

        if promptQueue.onEdit == nil then
            v24 = promptQueue.onRemove ~= nil
        end
    end

    u156.current = v24

    local function endPress()
        -- Line: 541
        -- upvalues: u112 (val), u108 (val), u96 (val), u100 (val), u104 (val), u37 (val), u42 (val), u66 (val)
        -- upvalues: u47 (val)
        u112.current = u112.current + 1
        u108.current = nil
        u96.current = nil
        u100.current = nil
        u104.current = false

        u37(nil)
        u42(false)
        u66(nil)
        u47(nil)
    end

    local v25 = {v23, u1552}

    React.useEffect(
        function()
            -- Line: 555
            -- upvalues: u96 (val), promptQueueDrag (upval), u147 (val), u112 (val), u108 (val), u100 (val), u104 (val)
            -- upvalues: u37 (val), u42 (val), u66 (val), u47 (val), u1552 (val), u1574 (val), u1585 (val), u1563 (val)
            local current = u96.current

            if current ~= nil and not promptQueueDrag.matchesList(current, u147.current) then
                u112.current = u112.current + 1
                u108.current = nil
                u96.current = nil
                u100.current = nil
                u104.current = false

                u37(nil)
                u42(false)
                u66(nil)
                u47(nil)
            end

            local current_2 = u108.current

            if current_2 ~= nil and not table.find(u147.current, current_2.itemId) then
                u112.current = u112.current + 1
                u108.current = nil
                u96.current = nil
                u100.current = nil
                u104.current = false

                u37(nil)
                u42(false)
                u66(nil)
                u47(nil)
            end

            if u1552 ~= nil and not table.find(u147.current, u1552) then
                if u1574.current then
                    u1585.current = os.clock()
                end

                u1574.current = false
                u1563(nil)
            end
        end,
        v25
    )

    local function beginDrag(a1, a2)
        -- Line: 570
        -- upvalues: u152 (val), u96 (val), u147 (val), promptQueueDrag (upval), XXSmall (val), u1948 (ref), u100 (val)
        -- upvalues: u104 (val)
        -- types: a1: string, a2: userdata
        if u152.current ~= nil and u96.current == nil then
            local v1 = {}
            local v2 = #u147.current

            for i = 1, v2 do
                v1[i] = 32
            end

            v2 = promptQueueDrag.startDrag(u147.current, v1, XXSmall, a1, a2.Position.Y, u1948 + 1)

            if v2 == nil then
                return
            end

            u96.current = v2
            u100.current = a2
            u104.current = false
        end
    end

    local function onRowInputBegan(a1, a2)
        -- Line: 590
        -- upvalues: u108 (val), u96 (val), u160 (val), u1574 (val), u1585 (val), u112 (val), u66 (val), beginDrag (val)
        -- upvalues: u42 (val)
        -- types: a1: string, a2: userdata
        local v1 = true

        if a2.UserInputType ~= Enum.UserInputType.MouseButton1 then
            v1 = a2.UserInputType == Enum.UserInputType.Touch
        end

        if v1 and u108.current == nil and u96.current == nil and not u160.current then
            if not u1574.current then
                v1 = os.clock() - u1585.current

                if not (v1 < 0.15) then
                    v1 = u112
                    v1.current = v1.current + 1
                    local current = u112.current
                    local u29 = {isArmed = false, itemId = a1, input = a2, startY = a2.Position.Y}
                    u108.current = u29

                    u66(a1)

                    if a2.UserInputType == Enum.UserInputType.Touch then
                        task.delay(
                            0.4,
                            function()
                                -- Line: 604
                                -- upvalues: current (val), u112 (upval), u108 (upval), u29 (val), beginDrag (upval)
                                -- upvalues: a1 (val), u96 (upval), a2 (val), u42 (upval)
                                if current == u112.current
                                    and u108.current == u29
                                    and not u29.isArmed then
                                    beginDrag(a1, u29.input)

                                    if u96.current == nil then
                                        return
                                    end

                                    u29.isArmed = true

                                    if a2.UserInputType == Enum.UserInputType.Touch then
                                        u42(true)
                                    end
                                end
                            end
                        )
                        return
                    end

                    if current == u112.current and u108.current == u29 then
                        if u29.isArmed then
                            return
                        end

                        beginDrag(a1, u29.input)

                        if u96.current == nil then
                            return
                        end

                        u29.isArmed = true

                        if a2.UserInputType == Enum.UserInputType.Touch then
                            u42(true)
                        end
                    end
                end
            end
        end
    end

    React.useEffect(
        function()
            -- Line: 629
            -- upvalues: UserInputService (upval), u108 (val), u112 (val), u96 (val), u100 (val), u104 (val), u37 (val)
            -- upvalues: u42 (val), u66 (val), u47 (val), promptQueueDrag (upval), u1672 (val), u152 (val), u147 (val)
            -- upvalues: u156 (val), u1694 (val), u1615 (val), u75 (val), u1574 (val), u1585 (val), u1563 (val)
            -- upvalues: endPress (val)
            local u0 = {}
            table.insert(
                u0,
                (UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 633
                    -- upvalues: u108 (upval), u112 (upval), u96 (upval), u100 (upval), u104 (upval), u37 (upval)
                    -- upvalues: u42 (upval), u66 (upval), u47 (upval), promptQueueDrag (upval)
                    -- types: a1: userdata
                    local current = u108.current

                    if current == nil then
                        return
                    end

                    local v1 = false

                    if current.input.UserInputType == Enum.UserInputType.MouseButton1 then
                        v1 = a1.UserInputType == Enum.UserInputType.MouseMovement
                    end

                    if a1 ~= current.input and not v1 then
                        return
                    end

                    local Y = a1.Position.Y

                    if current.isArmed then
                        local current_2 = u96.current

                        if current_2 == nil then
                            return
                        end

                        if not u104.current then
                            if (math.abs(Y - current_2.startPointerY)) < 6 then
                                return
                            end

                            u104.current = true
                        end

                        local v2 = promptQueueDrag.moveDrag(current_2, Y)
                        u96.current = v2

                        u37(v2)

                        return
                    end

                    local v3 = math.abs(Y - current.startY)

                    if v3 >= 6 then
                        v3 = u112
                        v3.current = v3.current + 1
                        u108.current = nil
                        u96.current = nil
                        u100.current = nil
                        u104.current = false

                        u37(nil)
                        u42(false)
                        u66(nil)
                        u47(nil)
                    end
                end))
            )

            table.insert(
                u0,
                (UserInputService.InputEnded:Connect(function(a1)
                    -- Line: 669
                    -- upvalues: u108 (upval), u104 (upval), u1672 (upval), promptQueueDrag (upval), u96 (upval)
                    -- upvalues: u152 (upval), u147 (upval), u112 (upval), u100 (upval), u37 (upval), u42 (upval)
                    -- upvalues: u66 (upval), u47 (upval), u156 (upval), u1694 (upval), u1615 (upval), u75 (upval)
                    -- upvalues: u1574 (upval), u1585 (upval), u1563 (upval)
                    -- types: a1: userdata
                    local v1
                    local current = u108.current

                    if current == nil then
                        return
                    end

                    local v2 = false

                    if current.input.UserInputType == Enum.UserInputType.MouseButton1 then
                        v2 = a1.UserInputType == Enum.UserInputType.MouseButton1
                    end

                    if a1 ~= current.input and not v2 then
                        return
                    end

                    local current_2 = u104.current
                    local current_3 = u1672.current
                    local v3 = true

                    if a1.UserInputState ~= Enum.UserInputState.Cancel then
                        v3 = false

                        if current_3 ~= nil then
                            v3 = promptQueueDrag.isOutsideList(a1.Position.X, current_3.AbsolutePosition.X, current_3.AbsoluteSize.X, 96)
                        end
                    end

                    local current_4 = u96.current
                    local current_5 = u152.current

                    if current_2 and not v3 and current_5 ~= nil and current_4 ~= nil then
                        local v4
                        v1, v4 = promptQueueDrag.finishDrag(current_4, u147.current)

                        if v1 ~= nil and v4 ~= nil then
                            current_5(v1, v4)
                        end
                    end

                    v1 = current.input.UserInputType == Enum.UserInputType.Touch
                    local itemId = if current_2 then nil else if v3 then nil else current.itemId
                    local v5 = u112
                    v5.current = v5.current + 1
                    u108.current = nil
                    u96.current = nil
                    u100.current = nil
                    u104.current = false

                    u37(nil)
                    u42(false)
                    u66(nil)
                    u47(nil)

                    if itemId ~= nil and v1 and u156.current then
                        v5 = u1694.current[itemId]
                        local current_6 = if v5 == nil then nil else v5.current

                        if current_6 ~= nil then
                            local X = current_6.AbsolutePosition.X
                            local X_2 = current_6.AbsoluteSize.X
                            local v6 = math.clamp(a1.Position.X, X, X + X_2)

                            u1615.current:SetPosition((Vector2.new(v6, current_6.AbsolutePosition.Y + current_6.AbsoluteSize.Y)))
                            u75(X + X_2 / 2 < v6)
                        end

                        if itemId == nil and u1574.current then
                            u1585.current = os.clock()
                        end

                        u1574.current = itemId ~= nil
                        u1563(itemId)
                    end
                end))
            )

            table.insert(u0, (UserInputService.WindowFocusReleased:Connect(endPress)))

            return function() -- Line: 723; upvalues: u0 (val), u112 (upval), u108 (upval), u96 (upval), u100 (upval)
                for i, j in u0 do
                    j:Disconnect()
                end

                local v1 = u112
                v1.current = v1.current + 1
                u108.current = nil
                u96.current = nil
                u100.current = nil
            end
        end,
        {}
    )

    v25 = #promptQueue.items
    local v26 = promptQueue.isDispatching == true

    if v25 == 0 and not v26 then
        return nil
    end

    local busy = promptQueue.busy
    local v27 = busy ~= nil
    local v28 = if v13 == nil then
        nil
    else
        if not promptQueueDrag.matchesList(v13, v22) then nil else v13
    local v29 = nil

    if v28 ~= nil then
        v29 = promptQueueDrag.computeDragLayout(v28.heights, v28.gap, v28.draggedIndex, v28.targetIndex, v28.draggedTop)
    end

    local onEdit = promptQueue.onEdit
    local onSteer = promptQueue.onSteer
    local v30 = promptQueue.paused ~= nil
    local v31 = {}
    local v32 = nil
    local v33 = nil

    for k, n in v21, v32, v33 do
        local id = n.id
        v1 = false

        if onSteer ~= nil then
            v1 = false

            if n.isPinned ~= true then
                v1 = n.isPending ~= true
            end
        end

        local onRemove = promptQueue.onRemove
        v5 = promptQueue.isEditDisabled == true
        v6 = onRemove ~= nil
        v2 = menuItemsOf(v1, onEdit ~= nil, v5, v6)
        v4 = u1694.current[id]

        if v4 == nil then
            u1694.current[id] = {}
        end

        v5 = v20.current[id]

        if v5 == nil then
            v20.current[id] = {}
        end

        v6 = ("Item-%*"):format(id)
        v8 = {anchorRef = v4, actionsRef = v5, layoutOrder = k, item = n}
        v8.isEditDisabled = promptQueue.isEditDisabled == true
        v8.isBusy = v27
        v9 = false

        if busy ~= nil then
            v9 = busy.itemId == id
        end

        v8.isLoading = v9
        v8.dragTop = if v29 == nil then nil else v29[k]
        v9 = false

        if v28 ~= nil then
            v9 = v28.draggedIndex == k
        end

        v8.isDragged = v9
        v9 = false

        if v15 == id then
            v9 = not v14

            if v9 then
                v9 = false

                if v28 == nil then
                    v9 = not v27
                end
            end
        end

        v8.isHovered = v9
        v8.isPressed = v16 == id
        v8.isHeld = v14 and v16 == id
        v8.menuAnchorRef = u1615
        v8.isMenuAlignEnd = v17
        v8.isMenuOpen = u1552 == id
        v8.menuFocusRootRef = if u1552 ~= id then nil else v19
        v8.menuItems = v2

        function v8.onMenuActivated(a1)
            -- Line: 798
            -- upvalues: u1574 (val), u1585 (val), u1563 (val), onSteer (val), id (val), onEdit (val), onRemove (val)
            if u1574.current then
                u1585.current = os.clock()
            end

            u1574.current = false
            u1563(nil)

            if a1 == "send-now" and onSteer ~= nil then
                onSteer(id)
                return
            end

            if a1 == "edit" and onEdit ~= nil then
                onEdit(id)
                return
            end

            if a1 == "remove" and onRemove ~= nil then
                onRemove(id)
            end
        end

        function v8.onMenuClosed() -- Line: 808; upvalues: u1574 (val), u1585 (val), u1563 (val)
            if u1574.current then
                u1585.current = os.clock()
            end

            u1574.current = false
            u1563(nil)
        end

        v8.onRemove = if onRemove == nil then
            nil
        else
            function() -- Line: 765; upvalues: onRemove (val), id (val)
                if onRemove ~= nil then
                    onRemove(id)
                end
            end
        v8.onEdit = if onEdit == nil then
            nil
        else
            function() -- Line: 813; upvalues: onEdit (val), id (val)
                onEdit(id)
            end
        v8.onSteer = if onSteer == nil then
            nil
        else
            if not v1 then
                nil
            else
                function() -- Line: 819; upvalues: onSteer (val), id (val)
                    onSteer(id)
                end

        function v8.onInputBegan(a1) -- Line: 823; upvalues: onRowInputBegan (val), id (val); types: a1: userdata
            onRowInputBegan(id, a1)
        end

        function v8.onHoverChanged(a1) -- Line: 826; upvalues: u47 (val), id (val); types: a1: boolean
            u47(function(a1_2) -- Line: 827; upvalues: a1 (val), id (upval); types: a1_2: string?
                if a1 then
                    return id
                end

                if a1_2 == id then
                    return nil
                end

                return a1_2
            end)
        end

        v31[v6] = (itemRow(v8))
    end

    local Enums = Foundation.Enums
    v32 = ("%* queued"):format(v25)
    local notice = promptQueue.notice
    local v34 = false

    if v25 == 1 then
        v34 = not v30 and not v26 and notice == nil
    end

    local function v35() -- Line: 843; upvalues: u1497 (val)
        u1497(function(a1) -- Line: 844; types: a1: boolean
            return not a1
        end)
    end

    local createElement = React.createElement
    local Icon = Foundation.Icon
    local v36 = {LayoutOrder = 3}
    local ChevronSmallDown = if not v12 then
        Enums.IconName.ChevronSmallUp
    else
        Enums.IconName.ChevronSmallDown
    v36.name = ChevronSmallDown
    v36.size = Enums.IconSize.XSmall
    local v37 = createElement(Icon, v36)
    v1 = promptQueue.items[1]
    v36 = false

    if busy ~= nil then
        v36 = not v12

        if v36 then
            v36 = false

            if v1 ~= nil then
                v36 = busy.itemId == v1.id
            end
        end
    end

    if v12 then
        v2 = if not v30 then "Tasks" else "Tasks (Paused)"
    elseif v1 == nil then
        v2 = ""
    else
        v3 = string.gsub(v1.text, "%s*\n%s*", " ")
        v4 = v1.attachmentCount or 0
        v2 = if string.match(v3, "^%s*$") == nil then
            v3
        else
            if not (v4 > 0) then v3 else if v4 ~= 1 then ("%* attachments"):format(v4) else "1 attachment"
    end

    v3 = trailingNode({
        isPaused = v30,
        isDispatching = v26,
        isBusy = v27,
        busy = busy,
        onResume = promptQueue.onResume,
        countLabel = v32,
    })
    v4 = if v25 ~= 0 then
        React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "row align-y-center gap-small padding-x-medium radius-medium",
                testId = "PromptQueuePanel.Toggle",
                Size = UDim2.new(1, 0, 0, 32),
                onActivated = v35,
            },
            {
                Label = headerLabelNode({notice = notice, isLoading = v36, text = v2, isOpen = v12}),
                Count = v3,
                Chevron = v37,
            }
        )
    else
        nil
    v5 = {}
    v5.Header = if not v34 then v4 else nil

    if v25 == 0 then
        v5.Dispatching = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "row align-y-center padding-x-medium",
                testId = "PromptQueuePanel.Dispatching",
                Size = UDim2.new(1, 0, 0, 32),
            },
            {
                Bar = React.createElement(
                    Foundation.Skeleton,
                    {
                        testId = "PromptQueuePanel.Dispatching.Loading",
                        Size = UDim2.new(0.5, 0, 0, 12),
                        radius = Enums.Radius.Small,
                    }
                ),
            }
        )
    end

    if v12 then
        if v25 > 0 then
            v6 = promptQueueDrag.computeTotalHeight(table.create(#v22, 32), XXSmall)
            v7 = v11 < v6
            v5.Scroller = React.createElement(
                "ScrollingFrame",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, (math.min(v6, v11))),
                    CanvasSize = UDim2.new(0, 0, 0, v6),
                    ScrollBarThickness = if not v7 then 0 else 3,
                    ScrollBarImageColor3 = v10.Color.Content.Muted.Color3,
                    ScrollBarImageTransparency = v10.Color.Content.Muted.Transparency,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ScrollingEnabled = not v14 and v28 == nil,
                },
                {
                    Rows = React.createElement(
                        View,
                        {
                            testId = "PromptQueuePanel.Rows",
                            ref = u1672,
                            Size = UDim2.new(1, 0, 0, v6),
                            tag = if v28 == nil then "col gap-xxsmall" else nil,
                        },
                        v31
                    ),
                }
            )
        end
    elseif v34 and v25 > 0 then
        v6 = promptQueueDrag.computeTotalHeight(table.create(#v22, 32), XXSmall)
        v7 = v11 < v6
        v5.Scroller = React.createElement(
            "ScrollingFrame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, (math.min(v6, v11))),
                CanvasSize = UDim2.new(0, 0, 0, v6),
                ScrollBarThickness = if not v7 then 0 else 3,
                ScrollBarImageColor3 = v10.Color.Content.Muted.Color3,
                ScrollBarImageTransparency = v10.Color.Content.Muted.Transparency,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ScrollingEnabled = not v14 and v28 == nil,
            },
            {
                Rows = React.createElement(
                    View,
                    {
                        testId = "PromptQueuePanel.Rows",
                        ref = u1672,
                        Size = UDim2.new(1, 0, 0, v6),
                        tag = if v28 == nil then "col gap-xxsmall" else nil,
                    },
                    v31
                ),
            }
        )
    end

    if a1.opensUpward == true then
        return (React.createElement(
            View,
            {
                testId = "PromptQueuePanel",
                LayoutOrder = a1.LayoutOrder,
                Size = UDim2.new(1, 0, 0, 32 + v10.Padding.XXSmall * 2),
                ZIndex = if not v12 then 1 else 2,
            },
            {
                List = React.createElement(
                    View,
                    {
                        tag = "col size-full-0 auto-y padding-y-xxsmall radius-large stroke-standard stroke-default bg-surface-100",
                        testId = "PromptQueuePanel.List",
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.fromScale(0, 1),
                        onActivated = noop,
                        stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                    },
                    v5
                ),
            }
        ))
    end

    return (React.createElement(
        View,
        {
            tag = "col gap-xsmall size-full-0 auto-y",
            testId = "PromptQueuePanel",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            List = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "col size-full-0 auto-y padding-y-xxsmall radius-large stroke-standard stroke-default",
                    testId = "PromptQueuePanel.List",
                },
                v5
            ),
        }
    ))
end