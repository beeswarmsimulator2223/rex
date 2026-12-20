-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SelfieQr.SelfieQr.SelfieQRCode
-- Decompile time: 51.40 ms

local AvatarCreationService = game:GetService("AvatarCreationService")
local Parent = script:FindFirstAncestor("SelfieQr").Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local Http = require(Parent.Http)
local Localization = require(Parent.Localization)
local Promise = require(Parent.Promise)
local QRCodeDisplay = require(Parent.QRCodeDisplay)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Responsive = require(Parent.Responsive)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local DisplayQRCode = QRCodeDisplay.DisplayQRCode
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local Image = Foundation.Image
local Icon = Foundation.Icon
local Url = Http.Url
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local u63 = game:DefineFastFlag("AdoptStyleTokens", false)
local u69 = game:DefineFastFlag("AllowQrEnlargeUniversally", false)
local u75 = game:DefineFastFlag("ConsoleCloseAffordanceFix", false)
local u81 = game:DefineFastFlag("EnableTimeoutUI", false)
local u87 = game:DefineFastInt("SelfieQrTimeoutSeconds", 120)
local u93 = game:DefineFastString("DebugAvatarGenerationStaticApiKey", "NOT_SET")
local u94 = {}
u94[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack

local function SelfieQRCodeView(a1)
    -- Line: 60
    -- upvalues: useTokens (val), React (val), u81 (val), u63 (val), DisplayQRCode (val), QRCodeDisplay (val)
    -- upvalues: Image (val)
    -- types: a1: table
    local Color3_3, createElement_4, createElement_7, v1, v2, v3, v4, v5
    local v6 = useTokens()
    local createElement = React.createElement
    local v7 = {
        ClipsDescendants = true,
        Size = a1.outerSize,
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local Color3_2 = if not u81 then
        if not u63 then
            Color3.fromRGB(255, 255, 255)
        else
            v6.Color.Extended.White.White_0.Color3
    else
        if not a1.errorOccurred then
            if not u63 then
                Color3.fromRGB(255, 255, 255)
            else
                v6.Color.Extended.White.White_0.Color3
        else
            v6.Color.Extended.Gray.Gray_1000.Color3
    v7.BackgroundColor3 = Color3_2
    local v8 = {
        QRContainer = if not u81 then
            React.createElement(
                "Frame",
                {
                    Size = UDim2.fromOffset(a1.sideLength, a1.sideLength),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundTransparency = if not u63 then 1 else v6.Color.None.Transparency,
                },
                {
                    DisplayQRCode = React.createElement(
                        DisplayQRCode,
                        {
                            toEncode = a1.url,
                            ecLevel = QRCodeDisplay.ECLevels.EC_LEVEL_4,
                            sideLength = a1.sideLength,
                        }
                    ),
                }
            )
        else
            if a1.errorOccurred then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(a1.sideLength, a1.sideLength),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = if not u63 then 1 else v6.Color.None.Transparency,
                    },
                    {
                        DisplayQRCode = React.createElement(
                            DisplayQRCode,
                            {
                                toEncode = a1.url,
                                ecLevel = QRCodeDisplay.ECLevels.EC_LEVEL_4,
                                sideLength = a1.sideLength,
                            }
                        ),
                    }
                ),
    }

    if not u81 then
        createElement_4 = React.createElement
        v4 = {
            ZIndex = 10,
            ClipsDescendants = true,
            Size = UDim2.new(0.3, 0, 0.3, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
        Color3_3 = if not u63 then
            Color3.fromRGB(0, 0, 0)
        else
            v6.Color.Extended.Black.Black_0.Color3
        v4.BackgroundColor3 = Color3_3
        v5 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.125, 0)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = v6.Color.Extended.White.White_0.Color3,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Round,
                }
            ),
        }
        createElement_7 = React.createElement
        v1 = {ZIndex = 11}
        v2 = if not u63 then UDim2.new(0.75, 0, 0.75, 0) else UDim2.fromScale(1, 1)
        v1.Size = v2
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.Position = UDim2.fromScale(0.5, 0.5)
        v1.BackgroundTransparency = if not u63 then 1 else nil
        v1.Image = if not u63 then
            "icons/logo/block"
        else
            "rbxasset://textures/ui/LuaApp/ExternalSite/roblox@3x.png"
        v5.Icon = createElement_7(Image, v1)
        v3 = createElement_4("Frame", v4, v5)
    elseif a1.errorOccurred then
        v3 = nil
    else
        createElement_4 = React.createElement
        v4 = {
            ZIndex = 10,
            ClipsDescendants = true,
            Size = UDim2.new(0.3, 0, 0.3, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
        Color3_3 = if not u63 then
            Color3.fromRGB(0, 0, 0)
        else
            v6.Color.Extended.Black.Black_0.Color3
        v4.BackgroundColor3 = Color3_3
        v5 = {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.125, 0)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = v6.Color.Extended.White.White_0.Color3,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Round,
                }
            ),
        }
        createElement_7 = React.createElement
        v1 = {ZIndex = 11}
        v2 = if not u63 then UDim2.new(0.75, 0, 0.75, 0) else UDim2.fromScale(1, 1)
        v1.Size = v2
        v1.AnchorPoint = Vector2.new(0.5, 0.5)
        v1.Position = UDim2.fromScale(0.5, 0.5)
        v1.BackgroundTransparency = if not u63 then 1 else nil
        v1.Image = if not u63 then
            "icons/logo/block"
        else
            "rbxasset://textures/ui/LuaApp/ExternalSite/roblox@3x.png"
        v5.Icon = createElement_7(Image, v1)
        v3 = createElement_4("Frame", v4, v5)
    end

    v8.LogoContainer = v3
    v8.Corner = React.createElement(
        "UICorner",
        {CornerRadius = UDim.new(0.065, 0)}
    )
    v8.Constraint = React.createElement(
        "UIAspectRatioConstraint",
        {
            AspectRatio = 1,
            AspectType = Enum.AspectType.FitWithinMaxSize,
            DominantAxis = Enum.DominantAxis.Width,
        }
    )

    return createElement("Frame", v7, v8)
end

local function getJobStatus(a1, a2) -- Line: 133; upvalues: u93 (val), Promise (val)
    return (a1(
        a2,
        "GET",
        {headers = {["X-Static-Api-Key"] = u93}}
    )):andThen(function(a1) -- Line: 135; upvalues: Promise (upval)
        local responseBody = a1.responseBody

        if not responseBody then
            return Promise.reject("Invalid response from getJobStatus")
        end

        return responseBody
    end)
end

return function(a1)
    -- Line: 146
    -- upvalues: React (val), Responsive (val), useRoactService (val), RoactNetworking (val), useTokens (val)
    -- upvalues: useLocalization (val), u87 (val), u81 (val), AvatarCreationService (val), getJobStatus (val), Url (val)
    -- upvalues: DialogSize (val), u75 (val), ReactFocusNavigation (val), u94 (val), FocusNavigationEventNameEnum (val)
    -- upvalues: u63 (val), u69 (val), SelfieQRCodeView (val), Dialog (val), Icon (val), Foundation (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local u4, u5 = React.useState(false)
    local u13 = Responsive.usePreferredInput() == Responsive.Input.Directional
    local v6, u18 = React.useState(false)
    local u22, u23 = React.useState(false)
    local u26 = useRoactService(RoactNetworking)
    local v7 = useTokens()
    local v8 = useLocalization({
        title = {
            "AvatarGeneration.SelfieConsent.QRTitle",
            fontStart = "<font weight=\"heavy\" size=\"24\">",
            fontEnd = "</font>",
        },
        body = {"AvatarGeneration.SelfieConsent.QRBody", fontStart = "<font size=\"18\">", fontEnd = "</font>"},
        errorTitle = {
            "AvatarGeneration.SelfieConsent.QRErrorTitle",
            fontStart = "<font weight=\"heavy\" size=\"24\">",
            fontEnd = "</font>",
        },
        errorBody = {
            "AvatarGeneration.SelfieConsent.QRErrorBody",
            fontStart = "<font size=\"18\">",
            fontEnd = "</font>",
        },
    })

    local function handleError() -- Line: 178; upvalues: u23 (val), u5 (val), u18 (val)
        u23(true)
        u5(false)
        u18(false)
    end

    React.useEffect(
        function()
            -- Line: 185
            -- upvalues: u87 (upval), u81 (upval), u23 (val), u5 (val), u18 (val), a1 (val)
            -- upvalues: AvatarCreationService (upval), getJobStatus (upval), u26 (val), Url (upval)
            local poll
            local u0 = nil
            local u4 = task.delay(
                u87,
                function()
                    -- Line: 187
                    -- upvalues: u81 (upval), u23 (upval), u5 (upval), u18 (upval), a1 (upval)
                    -- upvalues: AvatarCreationService (upval)
                    if not u81 then
                        a1.displaySelfieQRCode(false)
                        AvatarCreationService:HandleSelfieQRResult(false, "job not completed within time limit")

                        return
                    end

                    u23(true)
                    u5(false)
                    u18(false)
                end
            )

            function poll(a1_2)
                -- Line: 196
                -- upvalues: getJobStatus (upval), u26 (upval), a1 (upval), AvatarCreationService (upval), u81 (upval)
                -- upvalues: u23 (upval), u5 (upval), u18 (upval), u0 (ref), poll (val)
                ((getJobStatus(u26, a1_2)):andThen(function(a1_3)
                    -- Line: 198
                    -- upvalues: a1 (upval), AvatarCreationService (upval), u81 (upval), u23 (upval), u5 (upval)
                    -- upvalues: u18 (upval), u0 (upval), poll (upval), a1_2 (val)
                    if a1_3.status == "done" then
                        local fileIds = a1_3.fileIds and a1_3.fileIds[1]
                        a1.displaySelfieQRCode(false)
                        AvatarCreationService:HandleSelfieQRResult(true, fileIds)

                        return
                    end

                    if a1_3.status ~= "cancelled" and a1_3.status ~= "error" then
                        u0 = task.delay(
                            1,
                            function() -- Line: 211; upvalues: poll (upval), a1_2 (upval)
                                poll(a1_2)
                            end
                        )
                        return
                    end

                    if not u81 then
                        a1.displaySelfieQRCode(false)
                        AvatarCreationService:HandleSelfieQRResult(false, "job polling failed")

                        return
                    end

                    u23(true)
                    u5(false)
                    u18(false)
                end)):catch(function(a1_2)
                    -- Line: 216
                    -- upvalues: u81 (upval), u23 (upval), u5 (upval), u18 (upval), a1 (upval)
                    -- upvalues: AvatarCreationService (upval)
                    if not u81 then
                        a1.displaySelfieQRCode(false)
                        AvatarCreationService:HandleSelfieQRResult(false, "job polling failed")

                        return
                    end

                    u23(true)
                    u5(false)
                    u18(false)
                end)
            end

            poll((string.format("%sml-runtime-gateway/v0.2/jobs/%s", Url.APIS_URL, a1.jobId)))

            return function() -- Line: 229; upvalues: u0 (ref), u4 (val)
                if u0 then
                    task.cancel(u0)
                end

                if u4 then
                    task.cancel(u4)
                end
            end
        end,
        {}
    )

    local v9 = {ZIndex = 2, size = DialogSize.Medium}

    if not u13 then
        function v9.onClose(a1_2) -- Line: 245; upvalues: a1 (val), u81 (upval), AvatarCreationService (upval)
            a1.displaySelfieQRCode(false)

            if u81 then
                AvatarCreationService:HandleSelfieQRResult(false, "QR code closed before job completed or session expired")
                return
            end

            AvatarCreationService:HandleSelfieQRResult(false, "QR code closed before job completed")
        end
    end

    local v10 = if not u75 then nil else ReactFocusNavigation.useEventMap(u94)
    local useCallback = React.useCallback
    local v11 = {u4, a1.displaySelfieQRCode}
    local v12 = useCallback(
        function(a1_2)
            -- Line: 259
            -- upvalues: u4 (val), u5 (val), a1 (val), u81 (upval), AvatarCreationService (upval)
            local eventData = a1_2.eventData

            if eventData and eventData.UserInputState == Enum.UserInputState.End then
                a1_2:cancel()

                if u4 then
                    u5(false)
                    return
                end

                a1.displaySelfieQRCode(false)

                if u81 then
                    AvatarCreationService:HandleSelfieQRResult(false, "QR code closed before job completed or session expired")
                    return
                end

                AvatarCreationService:HandleSelfieQRResult(false, "QR code closed before job completed")
            end
        end,
        v11
    )
    local v13 = if not u75 then
        nil
    else
        ReactFocusNavigation.useEventHandler(FocusNavigationEventNameEnum.NavigateBack, v12, nil, v10)

    if u4 then
        local createElement = React.createElement
        v1 = {ZIndex = 7, ref = if not u75 then nil else v13, Size = UDim2.new(1, 0, 1, 0)}
        local Color3_2 = if not u63 then
            Color3.fromRGB(0, 0, 0)
        else
            v7.Color.Extended.Black.Black_60.Color3
        v1.BackgroundColor3 = Color3_2
        v1.BackgroundTransparency = if not u63 then
            0.4
        else
            v7.Color.Extended.Black.Black_60.Transparency
        v2 = {}
        local createElement_2 = React.createElement
        v4 = {Size = UDim2.new(1, 0, 1, 0)}
        v4.BackgroundTransparency = if not u63 then
            1
        else
            v7.Color.ActionUtility.Background.Transparency
        v4.Text = ""
        v4.ZIndex = if u75 then nil else 5
        local Activated = React.Event.Activated
        v4[Activated] = if not u69 then
            if u75 then
                nil
            else
                function() -- Line: 311; upvalues: u5 (val)
                    u5(false)
                end
        else
            if not u13 then
                function() -- Line: 311; upvalues: u5 (val)
                    u5(false)
                end
            else
                if u75 then
                    nil
                else
                    function() -- Line: 311; upvalues: u5 (val)
                        u5(false)
                    end
        v2.InvisibleCloseButton = createElement_2("TextButton", v4)
        v2.QRCodeArea = React.createElement(
            SelfieQRCodeView,
            {
                sideLength = 500,
                url = a1.url,
                outerSize = UDim2.fromOffset(600, 600),
                errorOccurred = if not u81 then nil else u22,
            }
        )

        return createElement("Frame", v1, v2)
    end

    local createElement_4 = React.createElement
    v1 = {ZIndex = 0, ref = if not u75 then nil else v13, Size = UDim2.new(1, 0, 1, 0)}
    local Color3_3 = if not u63 then
        Color3.fromRGB(0, 0, 0)
    else
        v7.Color.Extended.Black.Black_0.Color3
    v1.BackgroundColor3 = Color3_3
    v1.BackgroundTransparency = if not u63 then 1 else v7.Color.None.Transparency
    v2 = {}

    if u75 then
        v3 = nil
    else
        local createElement_5 = React.createElement
        v4 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = if not u63 then 1 else v7.Color.ActionUtility.Background.Transparency,
            Text = "",
            ZIndex = 1,
        }

        v4[React.Event.Activated] = function() -- Line: 344; upvalues: a1 (val), AvatarCreationService (upval)
            a1.displaySelfieQRCode(false)
            AvatarCreationService:HandleSelfieQRResult(false, "QR code closed before job completed")
        end

        v3 = createElement_5("TextButton", v4)
    end

    v2.InvisibleCloseButton = v3
    local createElement_6 = React.createElement
    local Root = Dialog.Root
    local v14 = {}
    local createElement_7 = React.createElement
    local Content = Dialog.Content
    local v15 = {}
    local createElement_8 = React.createElement
    local v16 = {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local v17 = if not u63 then UDim.new(0, 10) else UDim.new(0, v7.Padding.Small)
    v16.Padding = v17
    v15.Layout = createElement_8("UIListLayout", v16)
    local createElement_9 = React.createElement
    v16 = {LayoutOrder = 0}
    v17 = if not u63 then UDim2.new(0, 0, 0, 50) else UDim2.fromOffset(0, 56)
    v16.Size = v17
    v16.BackgroundTransparency = if not u63 then 1 else v7.Color.None.Transparency
    v15.TopSpacer = createElement_9("Frame", v16)
    local createElement_10 = React.createElement
    v16 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v17 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        ),
    }
    local createElement_12 = React.createElement
    local v18 = {Text = "", Size = UDim2.new(0.65, 0, 0, 0)}
    v18.BackgroundTransparency = if not u63 then
        1
    else
        v7.Color.ActionUtility.Background.Transparency
    v18.AutoButtonColor = false

    v18[React.Event.MouseEnter] = function()
        -- Line: 386
        -- upvalues: u81 (upval), u22 (val), u69 (upval), u13 (val), u18 (val)
        if u81 and u22 then
            return
        end

        if u69 or u13 then
            u18(true)
        end
    end

    v18[React.Event.MouseLeave] = function() -- Line: 394; upvalues: u18 (val)
        u18(false)
    end

    v18[React.Event.Activated] = function()
        -- Line: 397
        -- upvalues: u81 (upval), u22 (val), u69 (upval), u13 (val), u5 (val), u18 (val)
        if u81 and u22 then
            return
        end

        if u69 or u13 then
            u5(true)

            if u81 then
                u18(false)
            end
        end
    end

    local v19 = {
        Constraint = React.createElement(
            "UIAspectRatioConstraint",
            {
                AspectRatio = 1,
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            }
        ),
    }
    local createElement_14 = React.createElement
    local v20 = {
        Size = UDim2.new(0.98, 0, 0.98, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = v7.Color.ActionEmphasis.Border.Transparency,
    }
    local v21 = {}
    local createElement_15 = React.createElement
    local v22 = {Thickness = 3}
    local Color3_4 = if not u63 then
        Color3.fromRGB(255, 255, 255)
    else
        v7.Color.Extended.White.White_0.Color3
    v22.Color = Color3_4
    v22.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v22.LineJoinMode = Enum.LineJoinMode.Round
    v22.Transparency = if not u63 then
        if not v6 then 1 else 0
    else
        v6 and v7.Color.ActionEmphasis.Foreground.Transparency
            or v7.Color.ActionEmphasis.Border.Transparency
    v21.Stroke = createElement_15("UIStroke", v22)
    local createElement_16 = React.createElement
    v22 = {CornerRadius = UDim.new(0.075, 0)}
    v21.Corner = createElement_16("UICorner", v22)
    v19.BorderFrame = createElement_14("Frame", v20, v21)
    local createElement_17 = React.createElement
    v20 = {
        sideLength = 225,
        url = a1.url,
        outerSize = UDim2.new(0.95, 0, 0.95, 0),
        errorOccurred = if not u81 then nil else u22,
    }
    v19.QRCodeArea = createElement_17(SelfieQRCodeView, v20)
    v17.InteractiveArea = createElement_12("TextButton", v18, v19)
    v15.HoverFrame = createElement_10("Frame", v16, v17)
    local createElement_18 = React.createElement
    v16 = {LayoutOrder = 2}
    v17 = if not u63 then
        UDim2.new(0, 0, 0, 30)
    else
        UDim2.fromOffset(0, v7.Gap.XXLarge)
    v16.Size = v17
    v16.BackgroundTransparency = if not u63 then 1 else v7.Color.None.Transparency
    v15.BottomSpacer = createElement_18("Frame", v16)
    local createElement_19 = React.createElement
    v16 = {
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, v7.Size.Size_2000),
        BackgroundTransparency = v7.Color.None.Transparency,
    }
    v17 = {
        Layout = if u81 then
            nil
        else
            React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
    }

    if not u81 then
        v5 = nil
    else
        local createElement_21 = React.createElement
        v18 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = v7.Color.None.Transparency,
        }
        v19 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = if not u22 then
                        Enum.FillDirection.Vertical
                    else
                        Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, v7.Gap.Medium),
                }
            ),
            WarningIcon = if not u22 then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        LayoutOrder = 1,
                        name = Foundation.Enums.IconName.TriangleExclamation,
                        size = v7.Size.Size_700,
                        BackgroundTransparency = v7.Color.None.Transparency,
                    }
                ),
        }
        local createElement_24 = React.createElement
        v20 = {LayoutOrder = 2}
        v21 = if not u22 then UDim2.fromScale(1, 0) else UDim2.new(1, -48, 0, 0)
        v20.Size = v21
        v20.AutomaticSize = Enum.AutomaticSize.Y
        v20.BackgroundTransparency = v7.Color.None.Transparency
        v21 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v7.Gap.Small),
                }
            ),
        }
        local createElement_26 = React.createElement
        local Text = Dialog.Text
        v22 = {LayoutOrder = 3}
        local errorTitle = if not u22 then v8.title else v8.errorTitle
        v22.Text = errorTitle
        v22.TextXAlignment = if not u22 then
            Enum.TextXAlignment.Center
        else
            Enum.TextXAlignment.Left
        v22.Font = Enum.Font.SourceSansBold
        v21.TitleText = createElement_26(Text, v22)
        v21.DialogText = React.createElement(
            Dialog.Text,
            {
                LayoutOrder = 4,
                Text = if not u22 then "" else v8.errorBody,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
        v19.TextContent = createElement_24("Frame", v20, v21)
        v5 = createElement_21("Frame", v18, v19)
    end

    v17.TextAndIconContainer = v5
    v17.TitleText = if u81 then
        nil
    else
        React.createElement(
            Dialog.Text,
            {LayoutOrder = 3, Text = v8.title, Font = Enum.Font.SourceSansBold}
        )
    v17.DialogText = if u81 then
        nil
    else
        React.createElement(
            Dialog.Text,
            {LayoutOrder = 4, Text = v8.body}
        )
    v15.TextContainerWrapper = createElement_19("Frame", v16, v17)
    v14.DialogContent = createElement_7(Content, nil, v15)
    v2.Dialog = createElement_6(Root, v9, v14)

    return createElement_4("Frame", v1, v2)
end