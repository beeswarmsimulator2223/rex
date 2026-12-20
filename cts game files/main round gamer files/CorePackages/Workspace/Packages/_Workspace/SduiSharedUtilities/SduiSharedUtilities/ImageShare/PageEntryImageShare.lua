-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ImageShare.PageEntryImageShare
-- Decompile time: 28.26 ms

local ContentProvider = game:GetService("ContentProvider")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local FFlagSduiImageShareLinkFallback = require(Parent.SharedFlags).FFlagSduiImageShareLinkFallback
local FFlagSduiImageShareFunnelTelemetry = require(Parent.SharedFlags).FFlagSduiImageShareFunnelTelemetry
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local v1 = game:DefineFastInt("SduiImageShareRenderTimeoutSeconds", 5)
local SduiFeatureEntryPoint = require(SduiSharedUtilities.SduiFeatureEntryPoint)
local captureScreenshotToShareableFileAsync = require(script.Parent.captureScreenshotToShareableFileAsync)
local ImageShareError = require(script.Parent.ImageShareError)
local registerHost = (require(script.Parent.imageShareHosts)).registerHost
local useNavigation = Navigation.useNavigation
local useNavigationFocus = Navigation.useNavigationFocus
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens
local u78 = math.max(v1, 1)

local function hasLaidOut(a1) -- Line: 71; types: a1: userdata?
    if a1 == nil then
        return false
    end

    for i, j in a1:GetChildren() do
        if j:IsA("GuiObject") and 0 < j.AbsoluteSize.Y then
            return true
        end
    end

    return false
end

local function isShown(a1, a2) -- Line: 84; types: a1: userdata, a2: userdata
    local Parent = a1

    while Parent ~= nil do
        if Parent == a2 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return true
end

local function getImages(a1) -- Line: 95; upvalues: isShown (val); types: a1: userdata
    local v1 = {}
    local v2 = a1

    for i, j in a1:GetDescendants() do
        if not j:IsA("ImageLabel") or j.Image == "" then
            if j:IsA("ImageButton") and j.Image ~= "" and isShown(j, v2) then
                table.insert(v1, j)
            end
        elseif isShown(j, v2) or j:IsA("ImageButton") and j.Image ~= "" and isShown(j, v2) then
            table.insert(v1, j)
        end
    end

    return v1
end

local function areImagesLoaded(a1) -- Line: 109; types: a1: table
    for i, j in a1 do
        if j.IsLoaded and not (j.AbsoluteSize.Y <= 0) then
            continue
        end

        return false
    end

    return true
end

local function waitForRender(a1, a2, a3)
    -- Line: 121
    -- upvalues: FFlagSduiImageShareFunnelTelemetry (val), u78 (val), hasLaidOut (val), getImages (val)
    -- upvalues: ContentProvider (val), FFlagSduiImageShareLinkFallback (val), ImageShareError (val), RunService (val)
    -- types: a1: table, a2: table, a3: function
    local current, v1, v2, v3
    local v4 = if not FFlagSduiImageShareFunnelTelemetry then nil else false
    local v5 = os.clock() + u78
    local v6 = {}
    local v7 = -1
    local v8, v9, v10 = a3, a1, a2

    while os.clock() < v5 do
        if v8() then
            break
        end

        current = v9.current

        if current ~= nil and hasLaidOut(v10.current) then
            v3 = getImages(current)
            local u27 = {}
            v2 = nil

            for i, j in v3, v2 do
                if v6[j] ~= j.Image then
                    v6[j] = j.Image
                    table.insert(u27, j)
                end
            end

            if #u27 > 0 then
                task.spawn(function() -- Line: 142; upvalues: ContentProvider (upval), u27 (val)
                    pcall(function() -- Line: 143; upvalues: ContentProvider (upval), u27 (upval)
                        ContentProvider:PreloadAsync(u27)
                    end)
                end)
            end

            v1 = #v3 == v7
            v7 = #v3

            if v1 then
                for k, n in v3 do
                    if not n.IsLoaded then
                        v2 = false
                    elseif not (n.AbsoluteSize.Y <= 0) then
                        continue
                    else
                        v2 = false
                    end

                    if not v2 then
                        task.wait(0.1)
                        break
                    elseif FFlagSduiImageShareFunnelTelemetry then
                        v4 = true
                    end

                    if v8() then
                        return v4
                    end

                    if v9.current == nil or not hasLaidOut(v10.current) then
                        error(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.RenderTimeout, "PageEntryImageShare template did not lay out") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare template did not lay out" else ImageShareError.new(ImageShareError.Reason.RenderTimeout, "PageEntryImageShare template did not lay out"))
                    end

                    if v8() then
                        return v4
                    end

                    RunService.RenderStepped:Wait()

                    if v8() then
                        return v4
                    end

                    RunService.RenderStepped:Wait()

                    if v8() then
                        return v4
                    end

                    RunService.RenderStepped:Wait()

                    return v4
                end

                if true then
                    if not FFlagSduiImageShareFunnelTelemetry then
                        break
                    end

                    v4 = true
                    break
                end
            end
        end

        task.wait(0.1)
    end

    if v8() then
        return v4
    end

    if v9.current == nil or not hasLaidOut(v10.current) then
        error(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.RenderTimeout, "PageEntryImageShare template did not lay out") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare template did not lay out" else ImageShareError.new(ImageShareError.Reason.RenderTimeout, "PageEntryImageShare template did not lay out"))
    end

    if v8() then
        return v4
    end

    RunService.RenderStepped:Wait()

    if v8() then
        return v4
    end

    RunService.RenderStepped:Wait()

    if v8() then
        return v4
    end

    RunService.RenderStepped:Wait()

    return v4
end

local function RouteBlurWatcher(a1) -- Line: 183; upvalues: useNavigationFocus (val), React (val); types: a1: table
    local u2 = useNavigationFocus()
    local u6 = React.useRef(a1.onBlur)
    u6.current = a1.onBlur
    local v1 = {u2}

    React.useEffect(
        function() -- Line: 187; upvalues: u2 (val), u6 (val)
            if not u2 then
                u6.current()
            end
        end,
        v1
    )

    return nil
end

return React.memo(function(a1)
    -- Line: 195
    -- upvalues: useTokens (val), useNavigation (val), useStyleSheet (val), React (val)
    -- upvalues: FFlagSduiImageShareLinkFallback (val), FFlagSduiImageShareFunnelTelemetry (val), ImageShareError (val)
    -- upvalues: Promise (val), registerHost (val), waitForRender (val), captureScreenshotToShareableFileAsync (val)
    -- upvalues: RouteBlurWatcher (val), SduiFeatureEntryPoint (val), ReactRoblox (val), Foundation (val), CoreGui (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = useNavigation() ~= nil
    local v4 = useStyleSheet()
    local u12, u13 = React.useState(nil)
    local v5, u18 = React.useState(false)
    local u22 = React.useRef(nil)
    local u26 = React.useRef(nil)
    local u30 = React.useRef(0)
    local u34 = React.useRef(true)
    local u38 = React.useRef(nil)
    local u42 = React.useRef(nil)
    local u46 = React.useRef(nil)

    local function clearRequest() -- Line: 211; upvalues: u13 (val)
        u13(nil)
    end

    local function cancelHold()
        -- Line: 218
        -- upvalues: u26 (val), FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval)
        -- upvalues: ImageShareError (upval)
        local current = u26.current
        u26.current = nil

        if current ~= nil then
            current.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
        end
    end

    local function finishCapture(a1, a2)
        -- Line: 233
        -- upvalues: u38 (val), u13 (val), u42 (val), u26 (val), u18 (val), Promise (upval), u34 (val)
        -- types: a1: table, a2: string
        local current = u38.current

        if current ~= nil then
            current.DisplayOrder = -100
        end

        local holdSpinnerUntil = a1.holdSpinnerUntil

        if holdSpinnerUntil == nil then
            u13(nil)
            a1.resolve(a2)

            return
        end

        local current_2 = u42.current

        if current_2 ~= nil then
            current_2.Enabled = true
        end

        u26.current = a1
        u18(true)

        ;((Promise.resolve(holdSpinnerUntil)):finally(function()
            -- Line: 252
            -- upvalues: u26 (upval), a1 (val), u34 (upval), u18 (upval), u13 (upval), a2 (val)
            if u26.current ~= a1 then
                return
            end

            u26.current = nil

            if u34.current then
                u18(false)
                u13(nil)
            end

            a1.resolve(a2)
        end)):catch(function() -- Line: 264
        end)
    end

    local function holdFailedCapture(a1, a2, a3)
        -- Line: 269
        -- upvalues: u42 (val), u26 (val), u18 (val), Promise (upval), u34 (val), u13 (val)
        -- types: a1: table
        local current = u42.current

        if current ~= nil then
            current.Enabled = true
        end

        u26.current = a1
        u18(true)

        ;((Promise.resolve(a2)):finally(function()
            -- Line: 277
            -- upvalues: u26 (upval), a1 (val), u34 (upval), u18 (upval), u13 (upval), a3 (val)
            if u26.current ~= a1 then
                return
            end

            u26.current = nil

            if u34.current then
                u18(false)
                u13(nil)
            end

            a1.reject(a3)
        end)):catch(function() -- Line: 288
        end)
    end

    React.useEffect(
        function()
            -- Line: 291
            -- upvalues: u34 (val), u26 (val), FFlagSduiImageShareLinkFallback (upval)
            -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval), u22 (val)
            u34.current = true
            return function()
                -- Line: 293
                -- upvalues: u34 (upval), u26 (upval), FFlagSduiImageShareLinkFallback (upval)
                -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval), u22 (upval)
                u34.current = false
                local current = u26.current
                u26.current = nil

                if current ~= nil then
                    current.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
                end

                local current_2 = u22.current

                if current_2 ~= nil and not current_2.started then
                    u22.current = nil
                    current_2.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was unmounted") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was unmounted" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was unmounted"))
                end
            end
        end,
        {}
    )

    local useEffect_2 = React.useEffect
    local v6 = {a1.configKey}

    useEffect_2(
        function()
            -- Line: 311
            -- upvalues: registerHost (upval), a1 (val), Promise (upval), u34 (val)
            -- upvalues: FFlagSduiImageShareLinkFallback (upval), FFlagSduiImageShareFunnelTelemetry (upval)
            -- upvalues: ImageShareError (upval), u22 (val), u30 (val), u26 (val), u18 (val), u13 (val)
            return registerHost(
                a1.configKey,
                function(a1, a2)
                    -- Line: 312
                    -- upvalues: Promise (upval), u34 (upval), FFlagSduiImageShareLinkFallback (upval)
                    -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval), u22 (upval)
                    -- upvalues: u30 (upval), u26 (upval), u18 (upval), u13 (upval)
                    -- types: a1: string
                    return Promise.new(function(a1_2, a2_2)
                        -- Line: 313
                        -- upvalues: u34 (upval), FFlagSduiImageShareLinkFallback (upval)
                        -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval), u22 (upval)
                        -- upvalues: u30 (upval), a1 (val), a2 (val), u26 (upval), u18 (upval), u13 (upval)
                        -- types: a1_2: function, a2_2: function
                        if not u34.current then
                            a2_2(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was unmounted") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was unmounted" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was unmounted"))
                            return
                        end

                        if u22.current ~= nil then
                            a2_2(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.AlreadyInProgress, "An image share is already in progress") else if not FFlagSduiImageShareFunnelTelemetry then "An image share is already in progress" else ImageShareError.new(ImageShareError.Reason.AlreadyInProgress, "An image share is already in progress"))
                            return
                        end

                        local v1 = u30
                        v1.current = v1.current + 1
                        v1 = {
                            started = false,
                            id = u30.current,
                            identifier = a1,
                            resolve = a1_2,
                            reject = a2_2,
                        }
                        v1.captureBackgroundColor = if a2 == nil then nil else a2.captureBackgroundColor
                        v1.captureBackgroundImage = if a2 == nil then nil else a2.captureBackgroundImage
                        v1.holdSpinnerUntil = if a2 == nil then nil else a2.holdSpinnerUntil
                        v1.holdSpinnerOnFailure = if not FFlagSduiImageShareLinkFallback then
                            nil
                        else
                            if a2 == nil then nil else a2.holdSpinnerOnFailure
                        v1.onRendered = if not FFlagSduiImageShareFunnelTelemetry then
                            nil
                        else
                            if a2 == nil then nil else a2.onRendered
                        v1.onCaptured = if not FFlagSduiImageShareFunnelTelemetry then
                            nil
                        else
                            if a2 == nil then nil else a2.onCaptured
                        u22.current = v1
                        local current = u26.current
                        u26.current = nil

                        if current ~= nil then
                            current.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
                        end

                        u18(false)
                        u13(v1)
                    end)
                end
            )
        end,
        v6
    )

    v6 = {u12}
    React.useEffect(
        function()
            -- Line: 360
            -- upvalues: u12 (val), u42 (val), u38 (val), waitForRender (upval), u46 (val)
            -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), captureScreenshotToShareableFileAsync (upval)
            -- upvalues: u22 (val), u34 (val), finishCapture (val), FFlagSduiImageShareLinkFallback (upval)
            -- upvalues: holdFailedCapture (val), u13 (val), ImageShareError (upval)
            if u12 == nil then
                return nil
            end

            local u2 = u12
            u2.started = true
            local current = u42.current

            if current ~= nil then
                current.Enabled = true
            end

            local current_2 = u38.current

            if current_2 ~= nil then
                current_2.DisplayOrder = -100
            end

            local u10 = false
            task.spawn(function()
                -- Line: 379
                -- upvalues: waitForRender (upval), u38 (upval), u46 (upval), u10 (ref)
                -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u2 (val), u42 (upval)
                -- upvalues: captureScreenshotToShareableFileAsync (upval), u22 (upval), u34 (upval)
                -- upvalues: finishCapture (upval), FFlagSduiImageShareLinkFallback (upval), holdFailedCapture (upval)
                -- upvalues: u13 (upval), ImageShareError (upval)
                local success, err = pcall(function()
                    -- Line: 380
                    -- upvalues: waitForRender (upval), u38 (upval), u46 (upval), u10 (upval)
                    -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), u2 (upval), u42 (upval)
                    -- upvalues: captureScreenshotToShareableFileAsync (upval)
                    local v1 = waitForRender(
                        u38,
                        u46,
                        function() -- Line: 381; upvalues: u10 (upval)
                            return u10
                        end
                    )

                    if u10 then
                        error("PageEntryImageShare was cancelled")
                    end

                    local onRendered = if not FFlagSduiImageShareFunnelTelemetry then nil else u2.onRendered

                    if onRendered ~= nil and v1 ~= nil then
                        pcall(onRendered, v1)
                    end

                    local current = u42.current

                    if current ~= nil then
                        current.Enabled = false
                    end

                    local current_2 = u38.current

                    if current_2 ~= nil then
                        current_2.DisplayOrder = 100
                    end

                    return captureScreenshotToShareableFileAsync({
                        keepVisible = current_2,
                        isCancelled = function() -- Line: 404; upvalues: u10 (upval)
                            return u10
                        end,
                    })
                end)
                local onCaptured = if not FFlagSduiImageShareFunnelTelemetry then nil else u2.onCaptured

                if success and not u10 and onCaptured ~= nil then
                    pcall(onCaptured)
                end

                if u22.current == u2 then
                    u22.current = nil
                end

                if not success or u10 then
                    local current = u38.current

                    if current ~= nil then
                        current.DisplayOrder = -100
                    end

                    local current_2 = u42.current

                    if current_2 ~= nil then
                        current_2.Enabled = false
                    end
                end

                if success and not u10 and u34.current then
                    finishCapture(u2, err)
                    return
                end

                if success and not u10 then
                    u2.resolve(err)
                    return
                end

                if FFlagSduiImageShareLinkFallback
                    and not u10
                    and u34.current
                    and u2.holdSpinnerOnFailure == true
                    and u2.holdSpinnerUntil ~= nil then
                    holdFailedCapture(u2, u2.holdSpinnerUntil, err)
                    return
                end

                if u34.current then
                    u13(nil)
                end

                u2.reject(if not u10 then if not u10 then err else "PageEntryImageShare was cancelled" else if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then if not u10 then err else "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
            end)

            return function() -- Line: 456; upvalues: u10 (ref)
                u10 = true
            end
        end,
        v6
    )

    local v7 = if not v3 then
        nil
    else
        React.createElement(
            RouteBlurWatcher,
            {
                onBlur = function()
                    -- Line: 463
                    -- upvalues: u13 (val), u26 (val), FFlagSduiImageShareLinkFallback (upval)
                    -- upvalues: FFlagSduiImageShareFunnelTelemetry (upval), ImageShareError (upval), u18 (val)
                    u13(nil)

                    local current = u26.current
                    u26.current = nil

                    if current ~= nil then
                        current.reject(if FFlagSduiImageShareLinkFallback then ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled") else if not FFlagSduiImageShareFunnelTelemetry then "PageEntryImageShare was cancelled" else ImageShareError.new(ImageShareError.Reason.Cancelled, "PageEntryImageShare was cancelled"))
                    end

                    u18(false)
                end,
            }
        )

    if u12 == nil then
        return React.createElement(
            React.Fragment,
            nil,
            {RouteBlurWatcher = v7}
        )
    end

    v6 = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
        {
            Content = React.createElement(
                SduiFeatureEntryPoint,
                {
                    shouldDisplayLoading = false,
                    shouldDisplayError = false,
                    ref = u46,
                    configKey = a1.configKey,
                    identifier = u12.identifier,
                    appPage = a1.appPage,
                    Size = UDim2.fromScale(1, 1),
                    AutomaticSize = Enum.AutomaticSize.None,
                }
            ),
            InputSink = React.createElement(
                "TextButton",
                {
                    BackgroundTransparency = 1,
                    AutoButtonColor = false,
                    Text = "",
                    ZIndex = 2,
                    Active = true,
                    Size = UDim2.fromScale(1, 1),
                }
            ),
        }
    )
    local v8 = {}
    local id = u12.id
    v8[("Entry%*"):format(id)] = v6
    local createPortal = ReactRoblox.createPortal
    local createElement_6 = React.createElement
    local Fragment_2 = React.Fragment
    local v9 = {}
    local createElement_7 = React.createElement
    local v10 = {
        Enabled = true,
        DisplayOrder = 100,
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        ref = u42,
    }
    local v11 = {
        FoundationStyleLink = React.createElement(
            "StyleLink",
            {StyleSheet = v4}
        ),
    }
    local createElement_9 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        Size = UDim2.fromScale(1, 1),
    }
    v11.Scrim = createElement_9(
        "TextButton",
        v12,
        {
            Spinner = React.createElement(
                Foundation.Loading,
                {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                }
            ),
        }
    )
    v9.SduiImageShareSpinner = createElement_7("ScreenGui", v10, v11)

    if not v5 then
        local createElement_11 = React.createElement
        v10 = {
            DisplayOrder = -100,
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            ref = u38,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        }
        v11 = {
            FoundationStyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = v4}
            ),
        }
        local createElement_13 = React.createElement
        v12 = {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
        }
        local captureBackgroundColor = u12.captureBackgroundColor
            or v2.Color.Surface.Surface_0.Color3
        v12.BackgroundColor3 = captureBackgroundColor
        v12.Image = u12.captureBackgroundImage or ""
        v12.ScaleType = Enum.ScaleType.Crop
        v11.Background = createElement_13("ImageLabel", v12, v8)
        v1 = createElement_11("ScreenGui", v10, v11)
    else
        v1 = nil
    end

    v9.SduiImageShareSurface = v1

    return React.createElement(
        React.Fragment,
        nil,
        {
            RouteBlurWatcher = v7,
            Portal = createPortal(createElement_6(Fragment_2, nil, v9), CoreGui),
        }
    )
end)