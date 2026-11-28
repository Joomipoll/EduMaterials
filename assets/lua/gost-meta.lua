function Meta(meta)
	local udc = "51(075.8)"
	local bbk = "22.1я73"
	local annotation = "Открытое учебное издание."
	local title = ""

	if meta.book and meta.book.title then
		title = pandoc.utils.stringify(meta.book.title)
	elseif meta.title then
		title = pandoc.utils.stringify(meta.title)
	end

	if meta.gost then
		if meta.gost.udc then
			udc = pandoc.utils.stringify(meta.gost.udc)
		end
		if meta.gost.bbk then
			bbk = pandoc.utils.stringify(meta.gost.bbk)
		end
		if meta.gost.annotation then
			annotation = pandoc.utils.stringify(meta.gost.annotation)
		end
	end

	local latex_defs = string.format(
		"\\newcommand{\\gostudc}{%s}\n\\newcommand{\\gostbbk}{%s}\n\\newcommand{\\gostannotation}{%s}\n\\newcommand{\\gosttitle}{%s}",
		udc, bbk, annotation, title
	)

	local header_includes = meta['header-includes'] or pandoc.MetaList{}
	table.insert(header_includes, pandoc.RawBlock('latex', latex_defs))
	meta['header-includes'] = header_includes

	return meta
end
