-- Deleted lines are painted in the editor, not separate CSS elements.
-- Leave their tint intact so old text can't be mistaken for current text.
local quiet = [[
.ed-body > .ed-code {
    --ed-git-add-bg: transparent;
    --ed-git-mod-bg: transparent;
    --ed-git-mod-word: transparent;
}
]]
local full = [[
.ed-body > .ed-code {
    --ed-git-add-bg: var(--ok-tint);
    --ed-git-mod-bg: var(--warn-tint);
    --ed-git-mod-word: var(--warn-tint-strong);
}
]]

local highlighted = false
tern.css("highlights", quiet)
tern.command({
	id = "toggle",
	title = "Toggle Git highlights in files",
	run = function()
		highlighted = not highlighted
		tern.css("highlights", if highlighted then full else quiet)
	end,
})
