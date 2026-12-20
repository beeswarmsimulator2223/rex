-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.RatingDisplay.RatingBadgeView
-- Decompile time: 22.39 ms

local Parent = script:FindFirstAncestor("ProgressLoading").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

local function toPresentedOutcome(a1) -- Line: 43
    if a1 == Enum.AssetFetchStatus.Success then
        return "Success"
    end

    if a1 == Enum.AssetFetchStatus.TimedOut then
        return "TimedOut"
    end

    return "Failure"
end

return React.memo(function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), React (val), View (val), Image (val), Text (val)
    -- types: a1: table
    local None, v1
    local u2 = useTokens()
    local content = a1.content
    local icon = content.icon
    local onPresented = a1.onPresented
    local v2 = {onPresented}
    local v3 = React.useCallback(
        function(a1) -- Line: 56; upvalues: onPresented (val)
            if onPresented then
                onPresented(if a1 ~= Enum.AssetFetchStatus.Success then if a1 ~= Enum.AssetFetchStatus.TimedOut then "Failure" else "TimedOut" else "Success")
            end
        end,
        v2
    )
    local u13 = icon ~= nil
    local v4 = {u13, onPresented}

    React.useEffect(
        function() -- Line: 63; upvalues: u13 (val), onPresented (val)
            if not u13 and onPresented then
                onPresented("NoIcon")
            end
        end,
        v4
    )

    v2 = a1.variant == "Card"
    local u30 = a1.hidden == true
    local fade = a1.fade

    local function styleFor(a1) -- Line: 73; upvalues: u30 (val), u2 (val), fade (val)
        if u30 then
            return u2.Color.None
        end

        if not fade then
            return nil
        end

        return fade:map(function(a1_2) -- Line: 79; upvalues: a1 (val); types: a1_2: number
            local Transparency = if not a1 then
                0
            else
                if not a1.Transparency then 0 else a1.Transparency
            return {
                Color3 = if not a1 then nil else a1.Color3,
                Transparency = Transparency + (1 - Transparency) * a1_2,
            }
        end)
    end

    local Size_850 = if not a1.compact then u2.Size.Size_1600 else u2.Size.Size_850
    local v5 = Vector2.new(u2.Size.Size_1000 * 7, (1 / 0))
    local createElement = React.createElement
    local v6 = {testId = "rating-badge"}
    local v7 = {["row align-y-center gap-medium auto-xy"] = true, ["padding-large"] = v2}
    local v8 = v2 and not u30
    v7["radius-large bg-surface-0"] = v8
    v6.tag = v7
    v6.LayoutOrder = a1.LayoutOrder
    v6.AnchorPoint = a1.AnchorPoint
    v6.Position = a1.Position

    if not v2 or u30 then
        None = nil
    else
        local Surface_0 = u2.Color.Surface.Surface_0
        None = if not u30 then
            if fade then
                fade:map(function(a1) -- Line: 79; upvalues: Surface_0 (val); types: a1: number
                    local Transparency = if not Surface_0 then
                        0
                    else
                        if not Surface_0.Transparency then 0 else Surface_0.Transparency
                    return {
                        Color3 = if not Surface_0 then nil else Surface_0.Color3,
                        Transparency = Transparency + (1 - Transparency) * a1,
                    }
                end)
            else
                nil
        else
            u2.Color.None
    end

    v6.backgroundStyle = None
    v6.ref = a1.rootRef
    v7 = {}

    if not icon then
        v8 = nil
    else
        local None_2
        local createElement_2 = React.createElement
        local v9 = {
            LayoutOrder = 1,
            testId = "rating-badge-icon",
            Image = icon.image,
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromOffset(Size_850 * icon.aspectRatio, Size_850),
        }

        if u30 then
            None_2 = u2.Color.None
        elseif fade then
            local u125 = nil
            None_2 = fade:map(function(a1) -- Line: 79; upvalues: u125 (val); types: a1: number
                local Transparency = if not u125 then
                    0
                else
                    if not u125.Transparency then 0 else u125.Transparency
                return {
                    Color3 = if not u125 then nil else u125.Color3,
                    Transparency = Transparency + (1 - Transparency) * a1,
                }
            end)
        else
            None_2 = nil
        end

        v9.imageStyle = None_2
        v9.onLoaded = v3
        v8 = createElement_2(Image, v9)
    end

    v7.Icon = v8
    local createElement_3 = React.createElement
    local v10 = {}
    local createElement_4 = React.createElement
    local v11 = {
        LayoutOrder = 1,
        tag = {
            ["auto-xy text-title-small text-wrap text-align-x-left"] = true,
            ["content-emphasis"] = not u30,
        },
        Text = content.title,
    }
    local Emphasis = u2.Color.Content.Emphasis
    v11.textStyle = if not u30 then
        if fade then
            fade:map(function(a1) -- Line: 79; upvalues: Emphasis (val); types: a1: number
                local Transparency = if not Emphasis then
                    0
                else
                    if not Emphasis.Transparency then 0 else Emphasis.Transparency
                return {
                    Color3 = if not Emphasis then nil else Emphasis.Color3,
                    Transparency = Transparency + (1 - Transparency) * a1,
                }
            end)
        else
            nil
    else
        u2.Color.None
    v11.sizeConstraint = {MaxSize = v5}
    v10.Title = createElement_4(Text, v11)

    if not content.description then
        v1 = nil
    else
        local createElement_5 = React.createElement
        v11 = {
            LayoutOrder = 2,
            tag = {
                ["auto-xy text-body-small text-wrap text-align-x-left"] = true,
                ["content-muted"] = not u30,
            },
            Text = content.description,
        }
        local Muted = u2.Color.Content.Muted
        v11.textStyle = if not u30 then
            if fade then
                fade:map(function(a1) -- Line: 79; upvalues: Muted (val); types: a1: number
                    local Transparency = if not Muted then
                        0
                    else
                        if not Muted.Transparency then 0 else Muted.Transparency
                    return {
                        Color3 = if not Muted then nil else Muted.Color3,
                        Transparency = Transparency + (1 - Transparency) * a1,
                    }
                end)
            else
                nil
        else
            u2.Color.None
        v11.sizeConstraint = {MaxSize = v5}
        v1 = createElement_5(Text, v11)
    end

    v10.Description = v1
    v7.TextColumn = createElement_3(
        View,
        {tag = "col auto-xy", LayoutOrder = 2},
        v10
    )

    return createElement(View, v6, v7)
end)