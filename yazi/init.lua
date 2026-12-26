require("full-border"):setup()
require("git"):setup { order = 1500 }
require("smart-enter"):setup { open_multi = true }

-- size and date columns
function Linemode:size_mtime()
	local t = math.floor(self._file.cha.mtime or 0)
	local date = t == 0 and "" or os.date(os.date("%Y", t) == os.date("%Y") and "%b %d" or "%b %Y", t)
	local size = self._file:size()
	local text = ""
	if size then
		text = ya.readable_size(size)
	else
		local folder = cx.active:history(self._file.url)
		if folder then text = #folder.files .. " items" end
	end
	return string.format("%9s  %8s", text, date)
end

-- git branch in the header
Header:children_add(function(self)
	local dir = tostring(self._current.cwd)
	while dir ~= "" do
		local f = io.open(dir .. "/.git/HEAD", "r")
		if f then
			local head = f:read("*l") or ""
			f:close()
			local branch = head:match("^ref: refs/heads/(.+)$") or head:sub(1, 7)
			return ui.Span("  \u{e0a0} " .. branch .. " "):fg("#85858c")
		end
		dir = dir:match("^(.*)/[^/]*$") or ""
	end
	return ""
end, 500, Header.RIGHT)

-- key hint bar under the status line
local hints = {
	{ "Enter", "open" }, { "Space", "select" }, { "y", "copy" }, { "x", "cut" },
	{ "p", "paste" }, { "r", "rename" }, { "d", "trash" }, { "a", "new" },
	{ "/", "find" }, { "T", "preview" }, { "~", "keys" },
}

local Hints = { _id = "hints" }
function Hints:new(area) return setmetatable({ _area = area }, { __index = self }) end
function Hints:reflow() return { self } end
function Hints:redraw()
	local spans = {}
	for _, h in ipairs(hints) do
		spans[#spans + 1] = ui.Span(" " .. h[1] .. " "):fg("#ffffff"):bg("#2e2e33")
		spans[#spans + 1] = ui.Span(" " .. h[2] .. " "):fg("#c9c9cc")
	end
	return { ui.Line(spans):area(self._area) }
end

function Root:layout()
	self._chunks = ui.Layout()
		:direction(ui.Layout.VERTICAL)
		:constraints({
			ui.Constraint.Length(1),
			ui.Constraint.Length(Tabs.height()),
			ui.Constraint.Fill(1),
			ui.Constraint.Length(1),
			ui.Constraint.Length(1),
		})
		:split(self._area)
end

local build = Root.build
function Root:build()
	build(self)
	table.insert(self._children, #self._children, Hints:new(self._chunks[5]))
end
