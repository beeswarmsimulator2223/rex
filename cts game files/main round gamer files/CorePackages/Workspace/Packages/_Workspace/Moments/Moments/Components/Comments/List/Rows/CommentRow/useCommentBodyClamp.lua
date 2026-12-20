-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentBodyClamp
-- Decompile time: 8.64 ms

local RunService = game:GetService("RunService")
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local escapeRichText = require(Moments.Utils.escapeRichText)
local truncateCommentText = require(script.Parent.truncateCommentText)
local isPointInGuiObjectBounds = Foundation.Utility.isPointInGuiObjectBounds
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local u35 = {
    showMore = "Feature.Moments.Action.CommentShowMore",
    showLess = "Feature.Moments.Action.CommentShowLess",
}

return function(a1, a2)
    -- Line: 49
    -- upvalues: useTokens (val), useLocalization (val), u35 (val), React (val), escapeRichText (val)
    -- upvalues: truncateCommentText (val), RunService (val), isPointInGuiObjectBounds (val)
    -- types: a1: string, a2: boolean
    local collapsedText
    local u3 = useTokens()
    local v1 = useLocalization(u35)
    local showMore = v1.showMore
    local showLess = v1.showLess
    local v2 = {u3, showMore, showLess}
    local v3 = React.useMemo(
        function() -- Line: 54; upvalues: u3 (val), escapeRichText (upval), showMore (val), showLess (val)
            local Muted = u3.Color.Content.Muted

            local function label(a1) -- Line: 56; upvalues: escapeRichText (upval), Muted (val); types: a1: string
                local v1 = escapeRichText(a1)
                return (("<font color=\"#%*\" transparency=\"%*\"><b>%*</b></font>"):format(Muted.Color3:ToHex(), Muted.Transparency, v1))
            end

            local v1 = {}
            local v2 = escapeRichText(showMore)
            v1.showMoreSuffix = ("… %*"):format((("<font color=\"#%*\" transparency=\"%*\"><b>%*</b></font>"):format(Muted.Color3:ToHex(), Muted.Transparency, v2)))
            local v3 = escapeRichText(showLess)
            v1.showLess = ("<font color=\"#%*\" transparency=\"%*\"><b>%*</b></font>"):format(Muted.Color3:ToHex(), Muted.Transparency, v3)

            return v1
        end,
        v2
    )
    local showMoreSuffix = v3.showMoreSuffix
    local u21 = React.useRef(nil)
    local u25 = React.useRef(nil)
    local u29 = React.useRef(nil)
    local u33 = React.useRef(nil)
    local v4, u38 = React.useState(nil)
    local v5 = (if v4 == nil then
        nil
    else
        if v4.text ~= a1 then
            nil
        else
            if v4.suffix ~= showMoreSuffix then nil else v4.collapsedText)
        ~= nil
    local v6 = if collapsedText == nil then
        escapeRichText(a1)
    else
        if not a2 then
            collapsedText
        else
            ("%* %*"):format(escapeRichText((string.gsub(a1, "%s+$", ""))), v3.showLess)
    local v7 = {text = a1, suffix = showMoreSuffix}
    v7.clampedBodyText = if not a2 then v6 else if not v5 then v6 else nil
    local u94 = React.useRef(v7)
    u94.current = v7
    local u123 = React.useCallback(
        function()
            -- Line: 96
            -- upvalues: u25 (val), u94 (val), u29 (val), u33 (val), u38 (val), truncateCommentText (upval)
            local current = u25.current

            if current ~= nil
                and current:IsDescendantOf(game)
                and not (current.AbsoluteSize.X <= 0) then
                current.Text = "M\nM\nM"
                local v1 = current.TextBounds.Y + 1
                local current_2 = u94.current
                local v2 = ("%*|%*|%*|%*"):format(current.AbsoluteSize.X, v1, current_2.suffix, current_2.text)

                if v2 ~= u29.current then
                    u29.current = v2
                    u33.current = v1

                    u38({
                        text = current_2.text,
                        suffix = current_2.suffix,
                        collapsedText = truncateCommentText(
                            current_2.text,
                            current_2.suffix,
                            v1,
                            function(a1) -- Line: 103; upvalues: current (val); types: a1: string
                                current.Text = a1
                                return current.TextBounds.Y
                            end
                        ),
                    })
                end

                current.Text = "M\nM\nM"
            end
        end,
        {}
    )
    local u127 = React.useRef(false)
    local v8 = {u123}
    local u139 = React.useCallback(
        function()
            -- Line: 128
            -- upvalues: u127 (val), RunService (upval), u21 (val), u33 (val), u94 (val), u29 (val), u123 (val)
            if u127.current then
                return
            end

            u127.current = true
            RunService.Heartbeat:Once(function()
                -- Line: 133
                -- upvalues: u127 (upval), u21 (upval), u33 (upval), u94 (upval), u29 (upval), u123 (upval)
                u127.current = false
                local current = u21.current
                local current_2 = u33.current

                if current ~= nil
                    and current_2 ~= nil
                    and current.Text == u94.current.clampedBodyText
                    and current_2 < current.TextBounds.Y then
                    u29.current = nil
                end

                u123()
            end)
        end,
        v8
    )
    local v9 = {u139}
    local v10 = React.useCallback(
        function(a1) -- Line: 151; upvalues: u139 (val); types: a1: userdata
            u139()
        end,
        v9
    )
    local v11 = {u139}

    React.useEffect(
        function() -- Line: 156; upvalues: u25 (val), u139 (val)
            local current = u25.current

            if current == nil then
                return nil
            end

            local u7 = current.AncestryChanged:Connect(function() -- Line: 161; upvalues: current (val), u139 (upval)
                if current:IsDescendantOf(game) then
                    u139()
                end
            end)

            return function() -- Line: 166; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        v11
    )

    v11 = {u123, a1, showMoreSuffix}
    React.useLayoutEffect(
        function() -- Line: 172; upvalues: u123 (val)
            u123()
        end,
        v11
    )

    return {
        bodyText = v6,
        bodyRef = u21,
        measureRef = u25,
        onBodyAbsoluteSizeChanged = v10,
        isTruncatable = v5,
        containsPoint = React.useCallback(
            function(a1) -- Line: 176; upvalues: isPointInGuiObjectBounds (upval), u21 (val); types: a1: userdata
                return isPointInGuiObjectBounds(u21.current, a1)
            end,
            {}
        ),
    }
end