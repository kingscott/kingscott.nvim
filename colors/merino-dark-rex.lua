-- Merino Dark (Rex) colorscheme for Neovim.
-- Palette and token mapping follow the VS Code theme by HUAYANGTIAN
-- (https://vscodethemes.com/e/HUAYANGTIAN.merino-dark-rex/merino-dark-rex).

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "merino-dark-rex"

local c = {
	-- Layers
	bg = "#0d1117",
	bg_side = "#131519",
	bg_chrome = "#0c0e11",
	bg_widget = "#16191e",
	bg_hover = "#1c1f24",
	bg_indent = "#21262d",
	border = "#2e3135",

	-- Text
	fg = "#e6edf3",
	fg_bright = "#ffffff",
	fg_muted = "#82878c",
	fg_subtle = "#666a6f",
	fg_line_nr = "#6e7681",
	fg_tag_delim = "#8b949e",

	-- Accents
	blue = "#2f81f7",
	blue_text = "#58a6ff",
	blue_light = "#79c0ff",
	cyan = "#39c5cf",
	red = "#ff7b72",
	red_error = "#f85149",
	green = "#3fb950",
	green_light = "#7ee787",
	yellow = "#d29922",
	yellow_light = "#e3b341",
	purple = "#bc8cff",
	purple_light = "#d2a8ff",
	orange = "#ffa657",
	string = "#a5d6ff",
	comment = "#6e7681",

	-- Derived tints for selections, search, and diffs.
	-- Opaque blends over bg, since nvim_set_hl rejects 8-digit hex.
	selection = "#1c3a5e",
	search = "#635228",
	search_inc = "#8d7230",
	match_bg = "#162d4f",
	diff_add = "#12301e",
	diff_delete = "#3d1a1d",
	diff_change = "#1b2a3d",
	diff_text = "#24497a",
}

local function hl(group, spec)
	vim.api.nvim_set_hl(0, group, spec)
end

-- Editor UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_widget })
hl("FloatBorder", { fg = c.border, bg = c.bg_widget })
hl("FloatTitle", { fg = c.blue_text, bg = c.bg_widget, bold = true })
hl("EndOfBuffer", { fg = c.bg })
hl("NonText", { fg = c.border })
hl("SpecialKey", { fg = c.border })
hl("Whitespace", { fg = c.border })
hl("Cursor", { fg = c.blue, bg = "#eff8ff" })
hl("lCursor", { fg = c.blue, bg = "#eff8ff" })
hl("TermCursor", { fg = c.blue, bg = "#eff8ff" })
hl("CursorLine", { bg = c.bg_widget })
hl("CursorColumn", { bg = c.bg_widget })
hl("ColorColumn", { bg = c.bg_widget })
hl("CursorLineNr", { fg = c.fg, bold = true })
hl("LineNr", { fg = c.fg_line_nr })
hl("LineNrAbove", { fg = c.fg_line_nr })
hl("LineNrBelow", { fg = c.fg_line_nr })
hl("SignColumn", { fg = c.fg_line_nr, bg = c.bg })
hl("FoldColumn", { fg = c.fg_line_nr, bg = c.bg })
hl("Folded", { fg = c.fg_muted, bg = c.bg_widget })
hl("VertSplit", { fg = c.border })
hl("WinSeparator", { fg = c.border })
hl("Visual", { bg = c.selection })
hl("VisualNOS", { bg = c.selection })
hl("Search", { fg = c.fg, bg = c.search })
hl("CurSearch", { fg = c.bg, bg = c.yellow_light })
hl("IncSearch", { fg = c.bg, bg = c.yellow_light })
hl("Substitute", { fg = c.bg, bg = c.red })
hl("MatchParen", { bg = c.match_bg, fg = c.fg, bold = true })
hl("Pmenu", { fg = c.fg, bg = c.bg_widget })
hl("PmenuSel", { fg = c.fg_bright, bg = c.blue })
hl("PmenuSbar", { bg = c.bg_widget })
hl("PmenuThumb", { bg = c.fg_subtle })
hl("PmenuKind", { fg = c.purple, bg = c.bg_widget })
hl("PmenuExtra", { fg = c.fg_muted, bg = c.bg_widget })
hl("WildMenu", { fg = c.fg_bright, bg = c.blue })
hl("StatusLine", { fg = c.fg, bg = c.bg_chrome })
hl("StatusLineNC", { fg = c.fg_subtle, bg = c.bg_chrome })
hl("TabLine", { fg = c.fg_muted, bg = c.bg_chrome })
hl("TabLineFill", { fg = c.fg_muted, bg = c.bg_chrome })
hl("TabLineSel", { fg = c.fg, bg = c.bg })
hl("WinBar", { fg = c.fg, bg = c.bg_chrome })
hl("WinBarNC", { fg = c.fg_muted, bg = c.bg_chrome })
hl("Title", { fg = c.blue_text, bold = true })
hl("Directory", { fg = c.blue_text })
hl("ModeMsg", { fg = c.fg, bold = true })
hl("MoreMsg", { fg = c.blue_text })
hl("Question", { fg = c.blue_text })
hl("MsgArea", { fg = c.fg, bg = c.bg })
hl("ErrorMsg", { fg = c.red_error })
hl("WarningMsg", { fg = c.yellow })
hl("QuickFixLine", { fg = c.blue_text, bold = true })
hl("Conceal", { fg = c.fg_subtle })
hl("Ignore", { fg = c.fg_subtle })
hl("Error", { fg = c.red_error })
hl("Todo", { fg = c.yellow, bg = c.bg, bold = true })
hl("Underlined", { fg = c.blue_text, underline = true })

-- Diff
hl("DiffAdd", { bg = c.diff_add })
hl("DiffDelete", { bg = c.diff_delete })
hl("DiffChange", { bg = c.diff_change })
hl("DiffText", { fg = c.fg_bright, bg = c.diff_text })
hl("Added", { fg = c.green })
hl("Removed", { fg = c.red })
hl("Changed", { fg = c.yellow })

-- Diagnostics
hl("DiagnosticError", { fg = c.red_error })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue_text })
hl("DiagnosticHint", { fg = c.fg_tag_delim })
hl("DiagnosticOk", { fg = c.green })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red_error })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.blue_text })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.fg_tag_delim })
hl("DiagnosticVirtualTextError", { fg = c.red_error, bg = c.bg })
hl("DiagnosticVirtualTextWarn", { fg = c.yellow, bg = c.bg })
hl("DiagnosticVirtualTextInfo", { fg = c.blue_text, bg = c.bg })
hl("DiagnosticVirtualTextHint", { fg = c.fg_tag_delim, bg = c.bg })

-- Git signs
hl("GitSignsAdd", { fg = c.green })
hl("GitSignsChange", { fg = c.yellow })
hl("GitSignsDelete", { fg = c.red_error })
hl("DiffviewAdded", { fg = c.green })
hl("DiffviewChanged", { fg = c.yellow })
hl("DiffviewDeleted", { fg = c.red_error })

-- Legacy syntax groups
hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.blue_light })
hl("String", { fg = c.string })
hl("Character", { fg = c.string })
hl("Number", { fg = c.blue_light })
hl("Boolean", { fg = c.blue_light })
hl("Float", { fg = c.blue_light })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.purple_light })
hl("Statement", { fg = c.red })
hl("Conditional", { fg = c.red })
hl("Repeat", { fg = c.red })
hl("Label", { fg = c.red })
hl("Operator", { fg = c.red })
hl("Keyword", { fg = c.red })
hl("Exception", { fg = c.red })
hl("PreProc", { fg = c.red })
hl("Include", { fg = c.red })
hl("Define", { fg = c.red })
hl("Macro", { fg = c.red })
hl("PreCondit", { fg = c.red })
hl("Type", { fg = c.orange })
hl("StorageClass", { fg = c.red })
hl("Structure", { fg = c.orange })
hl("Typedef", { fg = c.orange })
hl("Special", { fg = c.green_light })
hl("SpecialChar", { fg = c.green_light })
hl("Tag", { fg = c.blue_text })
hl("Delimiter", { fg = c.fg_tag_delim })
hl("SpecialComment", { fg = c.comment, italic = true })
hl("Debug", { fg = c.red })

-- Treesitter
hl("@comment", { link = "Comment" })
hl("@string", { link = "String" })
hl("@string.escape", { fg = c.green_light })
hl("@string.regexp", { fg = c.green_light })
hl("@string.special", { fg = c.green_light })
hl("@character", { link = "Character" })
hl("@number", { link = "Number" })
hl("@number.float", { link = "Float" })
hl("@boolean", { link = "Boolean" })
hl("@constant", { fg = c.blue_light })
hl("@constant.builtin", { fg = c.blue_light })
hl("@constant.macro", { fg = c.red })
hl("@keyword", { fg = c.red })
hl("@keyword.function", { fg = c.red })
hl("@keyword.operator", { fg = c.red })
hl("@keyword.return", { fg = c.red })
hl("@keyword.import", { fg = c.red })
hl("@keyword.exception", { fg = c.red })
hl("@keyword.conditional", { fg = c.red })
hl("@keyword.repeat", { fg = c.red })
hl("@operator", { fg = c.red })
hl("@punctuation", { fg = c.fg_tag_delim })
hl("@punctuation.bracket", { fg = c.fg_tag_delim })
hl("@punctuation.delimiter", { fg = c.fg_tag_delim })
hl("@punctuation.special", { fg = c.red })
hl("@function", { fg = c.purple_light })
hl("@function.builtin", { fg = c.purple_light })
hl("@function.call", { fg = c.purple_light })
hl("@function.method", { fg = c.purple_light })
hl("@function.method.call", { fg = c.purple_light })
hl("@constructor", { fg = c.orange })
hl("@type", { fg = c.orange })
hl("@type.builtin", { fg = c.orange })
hl("@type.definition", { fg = c.orange })
hl("@module", { fg = c.orange })
hl("@namespace", { fg = c.orange })
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.fg })
hl("@variable.parameter", { fg = c.orange })
hl("@variable.member", { fg = c.fg })
hl("@property", { fg = c.fg })
hl("@field", { fg = c.fg })
hl("@attribute", { fg = c.orange })
hl("@tag", { fg = c.blue_text })
hl("@tag.attribute", { fg = c.orange })
hl("@tag.delimiter", { fg = c.fg_tag_delim })
hl("@markup.heading", { fg = c.blue_light, bold = true })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.link", { fg = c.blue_text })
hl("@markup.link.url", { fg = c.blue_text, underline = true })
hl("@markup.raw", { fg = c.string })
hl("@markup.list", { fg = c.red })
hl("@diff.plus", { fg = c.green })
hl("@diff.minus", { fg = c.red_error })
hl("@diff.delta", { fg = c.yellow })

-- Terminal palette (from terminal.ansi* in the VS Code theme)
local ansi = {
	"#484f58",
	"#ff7b72",
	"#3fb950",
	"#d29922",
	"#58a6ff",
	"#bc8cff",
	"#39c5cf",
	"#b1bac4",
	"#6e7681",
	"#ffa198",
	"#56d364",
	"#e3b341",
	"#79c0ff",
	"#d2a8ff",
	"#56d4dd",
	"#ffffff",
}
for i, color in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
