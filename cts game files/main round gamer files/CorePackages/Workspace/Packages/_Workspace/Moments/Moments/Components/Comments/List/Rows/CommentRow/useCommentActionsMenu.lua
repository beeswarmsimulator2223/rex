-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentActionsMenu
-- Decompile time: 8.50 ms

local Parent = script:FindFirstAncestor("Moments").Parent
require(Parent.Foundation)

local Localization = require(Parent.Localization)
local React = require(Parent.React)

require(script.Parent.CommentRowView)

local useLocalization = Localization.Hooks.useLocalization
local u22 = {
    report = "Feature.Moments.Action.Report",
    block = "Feature.Moments.Action.Block",
    delete = "Feature.Moments.Action.Delete",
}

return function(a1) -- Line: 39; upvalues: useLocalization (val), u22 (val), React (val); types: a1: table
    local v1 = useLocalization(u22)
    local report = v1.report
    local block = v1.block
    local delete = v1.delete
    local v2, u11 = React.useState(nil)
    local u15, u16 = React.useState(nil)
    local commentId = a1.commentId
    local v3 = {commentId}

    React.useLayoutEffect(
        function() -- Line: 51; upvalues: u11 (val), u16 (val)
            u11(nil)
            u16(nil)
        end,
        v3
    )

    local authorUserId = a1.authorUserId
    local onReportComment = a1.onReportComment
    local onBlockCommentAuthor = a1.onBlockCommentAuthor
    local onDeleteComment = a1.onDeleteComment
    local u32 = not a1.isAuthoredByViewer

    if u32 then
        u32 = false

        if authorUserId ~= nil then
            u32 = onReportComment ~= nil
        end
    end

    local u40 = not a1.isAuthoredByViewer

    if u40 then
        u40 = false

        if authorUserId ~= nil then
            u40 = onBlockCommentAuthor ~= nil
        end
    end

    local isAuthoredByViewer = a1.isAuthoredByViewer

    if isAuthoredByViewer then
        isAuthoredByViewer = onDeleteComment ~= nil
    end

    local v4 = {commentId}
    local v5 = React.useCallback(
        function() -- Line: 63; upvalues: u11 (val), commentId (val)
            u11(commentId)
        end,
        v4
    )
    local v6 = React.useCallback(
        function() -- Line: 66; upvalues: u11 (val)
            u11(nil)
        end,
        {}
    )
    local v7 = {commentId}
    v4 = React.useCallback(
        function() -- Line: 69; upvalues: u11 (val), commentId (val)
            u11(function(a1) -- Line: 70; upvalues: commentId (upval); types: a1: string?
                if a1 == commentId then
                    return nil
                end

                return commentId
            end)
        end,
        v7
    )
    local v8 = {onReportComment, commentId, authorUserId}
    local u82 = React.useCallback(
        function() -- Line: 74; upvalues: u11 (val), onReportComment (val), authorUserId (val), commentId (val)
            u11(nil)

            if onReportComment ~= nil and authorUserId ~= nil then
                onReportComment(commentId, authorUserId)
            end
        end,
        v8
    )
    local v9 = {onBlockCommentAuthor, commentId, authorUserId}
    local u92 = React.useCallback(
        function() -- Line: 80; upvalues: u11 (val), onBlockCommentAuthor (val), authorUserId (val), commentId (val)
            u11(nil)

            if onBlockCommentAuthor ~= nil and authorUserId ~= nil then
                onBlockCommentAuthor(commentId, authorUserId)
            end
        end,
        v9
    )
    local v10 = {commentId}
    local u101 = React.useCallback(
        function() -- Line: 86; upvalues: u11 (val), u16 (val), commentId (val)
            u11(nil)
            u16(commentId)
        end,
        v10
    )
    local v11 = {onDeleteComment, u15}
    v9 = React.useCallback(
        function() -- Line: 90; upvalues: u16 (val), onDeleteComment (val), u15 (val)
            u16(nil)

            if onDeleteComment ~= nil and u15 ~= nil then
                onDeleteComment(u15)
            end
        end,
        v11
    )
    v10 = React.useCallback(
        function() -- Line: 96; upvalues: u16 (val)
            u16(nil)
        end,
        {}
    )
    local v12 = {u32, u40, isAuthoredByViewer, u82, u92, u101, report, block, delete}
    local v13 = {
        items = React.useMemo(
            function()
                -- Line: 101
                -- upvalues: u32 (val), report (val), u82 (val), u40 (val), block (val), u92 (val)
                -- upvalues: isAuthoredByViewer (val), delete (val), u101 (val)
                local v1 = {}

                if u32 then
                    table.insert(
                        v1,
                        {id = "report", text = report, onActivated = u82}
                    )
                end

                if u40 then
                    table.insert(
                        v1,
                        {id = "block", text = block, onActivated = u92}
                    )
                end

                if isAuthoredByViewer then
                    table.insert(
                        v1,
                        {id = "delete", text = delete, onActivated = u101}
                    )
                end

                return v1
            end,
            v12
        ),
    }
    v13.isOpen = v2 == commentId
    v13.openMenu = v5
    v13.closeMenu = v6
    v13.toggleMenu = v4
    v13.deleteConfirmation = if not isAuthoredByViewer or u15 ~= commentId then
        nil
    else
        {onConfirm = v9, onCancel = v10}

    return v13
end