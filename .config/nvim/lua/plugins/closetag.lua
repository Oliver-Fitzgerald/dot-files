return {
	"alvan/vim-closetag",
	build = ":TSUpdate",
	init = function()
	vim.g.closetag_filenames = '*.html,*.xhtml,*.phtml,*.xml'
	vim.g.closetag_xhtml_filenames = '*.xhtml,*.jsx'
	vim.g.closetag_filetypes = 'html,xhtml,phtml,xml'
	vim.g.closetag_html_filetypes = 'xhtml,jsx,xml'
	vim.g.closetag_emptyTags_caseSensitive = 1
	vim.g.closetag_regions = {
	    ['typescript.tsx'] = 'jsxRegion,tsxRegion',
	    ['javascript.jsx'] = 'jsxRegion',
	    ['typescriptreact'] = 'jsxRegion,tsxRegion',
	    ['javascriptreact'] = 'jsxRegion',
	}
	vim.g.closetag_shortcut = '>'
	vim.g.closetag_close_shortcut = '<leader>>'
	end,
}
