-- asmdev Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." }
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- sync with system clipboard
vim.opt.clipboard:append { 'unnamed', 'unnamedplus' }

-- true color support
vim.opt.termguicolors = true

-- minimal diagnostics
vim.diagnostic.config({ virtual_text = false, signs = false })

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.conceallevel = 1

smear_opts = { stiffness = 0.8, trailing_stuffness = 0.5, distance_stop_animating = 0.5 }
neoscroll_opts = { duration_multiplier = 0.1 }
lualine_opts = { options = { theme = "codedark" } }
snacks_opts = { image = {} }
cutlass_opts = { cut_key = 'm' }

local colorschemes = {
	"sainnhe/everforest", "sainnhe/sonokai", "morhetz/gruvbox", "tomasr/molokai", "flazz/vim-colorschemes",
	"mhartington/oceanic-next", { "edeneast/nightfox.nvim", name = "nightfox" },
	{ "everviolet/nvim", name = "evergarden" }, { "altercation/vim-colors-solarized", name = "solarized" },
	{ "navarasu/onedark.nvim", name = "onedark" }, { "nlknguyen/papercolor-theme", name = "papercolor" },
	{ "catppuccin/vim", name = "cappuccin" }, { "y9san9/y9nika.nvim", name = "y9nika" }
}

require("lazy").setup({
	colorschemes,
	{ "saecki/crates.nvim", tag = "stable", event = { "BufRead Cargo.toml" }, config = true },
	{ "nvim-mini/mini.files", config = true },
	{ "yorickpeterse/nvim-jump", config = true },
	{ "nvim-mini/mini.pick", dependencies = { "nvim-mini/mini.extra", "nvim-mini/mini.icons" }, config = true },
	{ "nvim-mini/mini.extra", config = true },
	{ "j-hui/fidget.nvim", config = true },
	{ "saghen/blink.cmp", version = "1.*", config = true },
	{ "nvim-treesitter/nvim-treesitter", lazy = false, build = ":TSUpdate" },
	{ "sphamba/smear-cursor.nvim", opts = smear_opts },
	{ "karb94/neoscroll.nvim", opts = neoscroll_opts },
	{ "gbprod/cutlass.nvim", opts = cutlass_opts },
	{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = lualine_opts },
	{ "akinsho/bufferline.nvim", version = "*", dependencies = "nvim-tree/nvim-web-devicons", config = true },
	{ "folke/snacks.nvim", opts = snacks_opts },
	{ "OXY2DEV/markview.nvim", depaendencies = { "saghen/blink.cmp" }, lazy = false }
})

vim.cmd("colorscheme PaperColor")

vim.keymap.set({ 'n', 'x', 'o' }, 's', require('jump').start, {})
vim.keymap.set('n', 'gb', "<Cmd>BufferLinePick<CR>", { desc = "Picker buffer from bufferline" })

local nmap_leader = function (suffix, rhs, desc)
	vim.keymap.set('n', '<Leader>' .. suffix, rhs, { desc = desc })
end

nmap_leader('f/', '<Cmd>Pick history scope="/"<CR>', '"/" history')
nmap_leader('f:', '<Cmd>Pick history scope=":"<CR>', '":" history')
nmap_leader('fa', '<Cmd>Pick git_hunks scope="staged"<CR>', 'Added hunks (all)')
nmap_leader('fA', '<Cmd>Pick git_hunks path="%" scope="staged"<CR>', 'Added hunks (buf)')
nmap_leader('fb', '<Cmd>Pick buffers<CR>', 'Buffers')
nmap_leader('fc', '<Cmd>Pick git_commits<CR>', 'Commits (all)')
nmap_leader('fC', '<Cmd>Pick git_commits path="%"<CR>', 'Commits (buf)')
nmap_leader('fd', '<Cmd>Pick diagnostic scope="all"<CR>', 'Diagnostic workspace')
nmap_leader('fD', '<Cmd>Pick diagnostic scope="current"<CR>', 'Diagnostic buffer')
nmap_leader('ff', '<Cmd>Pick files<CR>', 'Files')
nmap_leader('fg', '<Cmd>Pick grep_live<CR>', 'Grep live')
nmap_leader('fG', '<Cmd>Pick grep pattern="<cword>"<CR>', 'Grep current word')
nmap_leader('fh', '<Cmd>Pick help<CR>', 'Help tags')
nmap_leader('fH', '<Cmd>Pick hl_groups<CR>', 'Highlight groups')
nmap_leader('fk', '<Cmd>Pick keymaps<CR>', 'Pick keymaps')
nmap_leader('fl', '<Cmd>Pick buf_lines scope="all"<CR>', 'Lines (all)')
nmap_leader('fL', '<Cmd>Pick buf_lines scope="current"<CR>', 'Lines (buf)')
nmap_leader('fm', '<Cmd>Pick git_hunks<CR>', 'Modified hunks (all)')
nmap_leader('fM', '<Cmd>Pick git_hunks path="%"<CR>', 'Modified hunks (buf)')
nmap_leader('fr', '<Cmd>Pick resume<CR>', 'Resume')
nmap_leader('fR', '<Cmd>Pick lsp scope="references"<CR>', 'References (LSP)')
nmap_leader('fs', '<Cmd>Pick lsp scope="workspace_symbol_live"<CR>', 'Symbols workspace (live)')
nmap_leader('fS', '<Cmd>Pick lsp scope="document_symbol"<CR>', 'Symbols document')
nmap_leader('fv', '<Cmd>Pick visit_paths cwd=""<CR>', 'Visit paths (all)')
nmap_leader('fV', '<Cmd>Pick visit_paths<CR>', 'Visit paths (cwd)')

-- treesitter
local ts = require("nvim-treesitter")
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("EnableTreesitterHighlighting", { clear = true }),
	desc = "Try to enable tree-sitter syntax highlighting",
	pattern = "*", -- run on *all* filetypes
	callback = function ()
		pcall(function ()
			vim.treesitter.start()
		end)
	end
})

-- rust
vim.lsp.config("rust_analyzer", {
	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy"
			}
		}
	},
	cmd = { "rust-analyzer" },
	filetypes = { "rust" }
})
vim.lsp.enable("rust_analyzer")
ts.install({ "rust" })
-- python
vim.lsp.config("pyright", {
	cmd = { "pyright-langserver", "--stdio" },
	filetypes = { "python" }
})
vim.lsp.enable("pyright")
ts.install({ "python" })
-- lua
vim.lsp.config("emmylua_ls", {
	cmd = { "emmylua_ls" },
	filetypes = { "lua" }
})
vim.lsp.enable("emmylua_ls")
ts.install({ "lua" })
-- c/c++
vim.lsp.config("clangd", {
	cmd = { "clangd" },
	filetypes = { "c", "c.doxygen", "cpp", "cpp.doxygen", "objc", "objcpp", "cuda" },
	root_markers = {
		".clangd",
		".clang-tidy",
		".clang-format",
		"compile_commands.json",
		"compile_flags.txt",
		"configure.ac",
		".git"
	},
	capabilities = {
		offsetEncoding = { "utf-8", "utf-16" },
		textDocument = {
			completion = {
				editsNearCursor = true
			}
		}
	}
})
vim.lsp.enable("clangd")
ts.install({ "c", "cpp" })
-- bash
vim.lsp.config("bash-ls", {
	cmd = { "bash-language-server", "start" },
	filetypes = { "bash", "sh" }
})
vim.lsp.enable("bashls")
ts.install({ "bash" })
-- C#
vim.lsp.config("omnisharp", {
	cmd = {
		"omnisharp",
		"-z",
		"--hostPID",
		"12345",
		"DotNet:enablePackageRestore=false",
		"--encoding",
		"utf-8",
		"--languageserver"
	},
	filetypes = { "cs", "vb" }
})
-- vim.lsp.enable("omnisharp")
vim.lsp.config("roslyn_ls", {
	cmd = { "roslyn-language-server", "--stdio" },
	filetypes = { "cs", "vb" }
})
vim.lsp.enable("roslyn_ls")
ts.install({ "c_sharp" })
-- cmake
vim.lsp.config("neocmake", {
	cmd = { "neocmakelsp", "stdio" },
	filetypes = { "cmake" },
	root_markers = { ".neocmake.toml", ".git", "build", "cmake" }
})
vim.lsp.enable("neocmake")
ts.install({ "cmake" })
-- json
vim.lsp.config("jsonls", {
	cmd = function (dispatchers, config)
		local cmd = 'vscode-json-language-server'
		if (config or {}).root_dir then
			local local_cmd = vim.fs.joinpath(config.root_dir, 'node_modules/.bin', cmd)
			if vim.fn.executable(local_cmd) == 1 then
				cmd = local_cmd
			end
		end
		return vim.lsp.rpc.start({ cmd, '--stdio' }, dispatchers)
	end,
	filetypes = { 'json', 'jsonc' },
	init_options = {
		format = { neable = true }
	},
	root_markers = { ".git" }
})
vim.lsp.enable("jsonls")
ts.install({ "json" })
-- justfile
vim.lsp.config("just", {
	cmd = { "just-lsp" },
	filetypes = { "just" },
	root_markers = { ".git" }
})
vim.lsp.enable("just")
ts.install({ "just" })
-- nix
vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" }
})
vim.lsp.enable("nixd")
ts.install({ "nix" })
