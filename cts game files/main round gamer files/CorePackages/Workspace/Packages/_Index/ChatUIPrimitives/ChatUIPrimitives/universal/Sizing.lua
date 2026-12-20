-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.Sizing
-- Decompile time: 5.18 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local FFlagExpChatIdentityDisplayColor = require(ChatUIPrimitives.Flags.FFlagExpChatIdentityDisplayColor)
local FFlagExpChatMessageListScrollParity = require(ChatUIPrimitives.Flags.FFlagExpChatMessageListScrollParity)
local u24 = if not FFlagExpChatIdentityDisplayColor then " content-default" else ""
local Keys = Responsive.Keys
local getMinWidthFor = Responsive.BreakpointConfig.getMinWidthFor
local u29 = {}
local v1 = {Key = Keys.Large, minWidth = getMinWidthFor(Keys.Large)}
local v2 = {Key = Keys.Medium, minWidth = getMinWidthFor(Keys.Medium)}
u29[1] = v1
u29[2] = v2
u29[3] = {Key = "Regular", minWidth = 480}
u29[4] = {Key = "Compact", minWidth = 1}
local u42 = {[Keys.Large] = {density = "regular", widthUnits = 3}}
u42[Keys.Medium] = {density = "regular", widthUnits = 2}
u42.Regular = {density = "regular", widthUnits = 1}
u42.Compact = {density = "compact", widthUnits = 1}
local u52 = React.createContext(nil)

local function toFontStyle(a1) -- Line: 129; types: a1: table
    return {Font = a1.Font, FontSize = a1.FontSize, LineHeight = a1.LineHeight}
end

local function getLineHeight(a1) -- Line: 137; types: a1: table
    return (math.round(a1.FontSize * a1.LineHeight))
end

local function resolve(a1, a2, a3)
    -- Line: 141
    -- upvalues: u24 (val), FFlagExpChatMessageListScrollParity (val)
    -- types: a1: string, a2: number
    local v1
    local Small = if not (a1 == "compact") then a3.Padding.Medium else a3.Padding.Small
    local v2 = a3.Size.Size_3000 * (if not v1 then a2 else 2)
    local v3 = math.max(0, v2 - Small * 2)
    local CaptionSmall = if not v1 then
        a3.Typography.BodyMedium
    else
        a3.Typography.CaptionSmall
    local v4 = {
        Font = CaptionSmall.Font,
        FontSize = CaptionSmall.FontSize,
        LineHeight = CaptionSmall.LineHeight,
    }
    local Size_100 = a3.Size.Size_100
    local v5 = {density = a1}
    local v6 = {paddingX = Small}
    local XSmall = if not v1 then a3.Padding.Small else a3.Padding.XSmall
    v6.paddingY = XSmall
    v6.minHeight = if not v1 then a3.Size.Size_1000 else 0
    local Size_350 = if not v1 then a3.Size.Size_500 else a3.Size.Size_350
    v6.cornerRadius = Size_350
    v6.maxWidth = v2
    v6.contentMaxWidth = v3
    local BodySmall = if not v1 then a3.Typography.BodyLarge else a3.Typography.BodySmall
    v6.fontStyle = {
        Font = BodySmall.Font,
        FontSize = BodySmall.FontSize,
        LineHeight = BodySmall.LineHeight,
    }
    v5.bubble = v6
    v5.avatar = {tag = {["size-500-500"] = v1, ["size-700-700"] = not v1}}
    v5.row = {tag = {["padding-x-small"] = v1, ["padding-x-medium"] = not v1}}
    v5.username = {
        tag = {
            ["padding-left-small text-caption-small"] = v1,
            ["padding-left-medium text-caption-medium"] = not v1,
        },
    }
    v5.timestamp = {tag = {["padding-top-small text-caption-small"] = v1, ["text-body-large"] = not v1}}
    v5.system = {
        tag = {
            ["padding-top-medium text-caption-small"] = v1,
            ["padding-bottom-xsmall padding-top-large text-caption-medium"] = not v1,
        },
    }
    v5.reply = {
        fontStyle = v4,
        markerWidth = Size_100,
        textMaxWidth = math.max(0, v3 - Size_100 - a3.Gap.Small),
        textMaxHeight = math.ceil(v4.FontSize * v4.LineHeight * 3),
        leftLabelTag = {
            ["padding-left-small text-align-x-left text-caption-small"] = v1,
            ["padding-left-medium text-align-x-left text-caption-medium"] = not v1,
        },
        rightLabelTag = {
            ["padding-right-small text-align-x-right text-caption-small"] = v1,
            ["padding-right-medium text-align-x-right text-caption-medium"] = not v1,
        },
    }
    v6 = {
        columnTag = "col grow size-0 auto-y gap-xsmall",
        topLineTag = "row align-y-center size-full-0 auto-y gap-xsmall",
        frameTag = if not v1 then "col size-full-0 auto-y padding-x-medium" else "col size-full-0 auto-y padding-x-small",
        headRowTag = if not v1 then
            "row align-x-left align-y-top size-full-0 auto-y gap-medium padding-top-large"
        else
            "row align-x-left align-y-top size-full-0 auto-y gap-small padding-top-medium",
        continuationRowTag = if not v1 then
            "row align-x-left align-y-top size-full-0 auto-y gap-medium padding-top-xxsmall"
        else
            "row align-x-left align-y-top size-full-0 auto-y gap-small padding-top-xxsmall",
        gutterTag = if not v1 then "size-800-0" else "size-600-0",
        avatarTag = if not v1 then "size-800-800" else "size-600-600",
    }
    local v7 = if not v1 then
        "auto-xy text-align-x-left text-caption-large" .. u24
    else
        "auto-xy text-align-x-left text-caption-small" .. u24
    v6.nameTag = v7
    v6.timestampTag = if not v1 then
        "auto-xy padding-x-xsmall text-body-small content-muted"
    else
        "auto-xy padding-x-xsmall text-caption-small content-muted"
    local Medium = if not v1 then a3.Padding.Large else a3.Padding.Medium
    local CaptionSmall_2 = if not v1 then
        a3.Typography.CaptionLarge
    else
        a3.Typography.CaptionSmall
    local v8 = {
        Font = CaptionSmall_2.Font,
        FontSize = CaptionSmall_2.FontSize,
        LineHeight = CaptionSmall_2.LineHeight,
    }
    local v9 = Medium + math.round(v8.FontSize * v8.LineHeight)
        + a3.Gap.XSmall
    local BodyLarge = a3.Typography.BodyLarge
    local v10 = {
        Font = BodyLarge.Font,
        FontSize = BodyLarge.FontSize,
        LineHeight = BodyLarge.LineHeight,
    }
    v6.estimatedRowHeight = v9 + math.round(v10.FontSize * v10.LineHeight)
    v5.discussion = v6
    v5.list = {
        scrollBarThickness = if not v1 then 12 else if not FFlagExpChatMessageListScrollParity then 4 else 8,
        scrollBarInset = if not FFlagExpChatMessageListScrollParity then
            Enum.ScrollBarInset.ScrollBar
        else
            Enum.ScrollBarInset.Always,
        scrollBarColor = if not FFlagExpChatMessageListScrollParity then
            nil
        else
            a3.Color.Shift.Shift_400.Color3,
    }

    return v5
end

local function useResolvedSizing(a1, a2)
    -- Line: 245
    -- upvalues: Foundation (val), React (val), resolve (val)
    -- types: a1: string, a2: number
    local u5 = Foundation.Hooks.useTokens()
    return React.useMemo(
        function() -- Line: 247; upvalues: resolve (upval), a1 (val), a2 (val), u5 (val)
            return (resolve(a1, a2, u5))
        end,
        {a1, a2, u5}
    )
end

return {
    COMPACT_BELOW_WIDTH = 480,
    Context = u52,
    Provider = function(a1) -- Line: 265; upvalues: useResolvedSizing (val), React (val), u52 (val); types: a1: table
        return React.createElement(
            u52.Provider,
            {value = useResolvedSizing(a1.density, a1.widthUnits or 1)},
            a1.children
        )
    end,
    resolve = resolve,
    useMeasured = function() -- Line: 119; upvalues: Responsive (val), u29 (val), React (val), u42 (val)
        local v1 = Responsive.useResponsive(u29)
        local v2 = React.useRef(nil)
        local v3 = u42[v1]

        if v3 ~= nil then
            v2.current = v3
        end

        return v2.current
    end,
    useResolvedSizing = useResolvedSizing,
    useSizing = function() -- Line: 252; upvalues: React (val), u52 (val), useResolvedSizing (val)
        local v1 = React.useContext(u52)
        local v2 = useResolvedSizing("regular", 1)

        if v1 ~= nil then
            return v1
        end

        return v2
    end,
}