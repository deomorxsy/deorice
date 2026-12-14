" ===============
" Setup-Love
"
" Setup-love: 1. Add love as a compatible filetype for syntax highlighting:
autocmd BufRead,BufNewFile *.love,*.llove set filetype=love
au BufRead,BufNewFile *.love setf love
au BufRead,BufNewFile *.llove setf llove

" Setup-love:
    " 2. Output unicode syntax fixture
    " for the love Programming Language integration

" to4 -> toa -> \to arrow -> Logical Implication
autocmd FileType love,llove inoremap <Space>to4 →

" l4m -> lam -> \lambda -> Lambda Abstraction (binder)
autocmd FileType love,llove inoremap <Space>l4m λ

" s1g -> sig -> \sigma -> Dependent Sum
autocmd FileType love,llove inoremap <Space>s1g Σ

" p1 -> pi -> \pi -> Dependent Product
autocmd FileType love,llove inoremap <Space>p1 Π

" tu4 -> tua -> \turna -> Universal Quantification
autocmd FileType love inoremap <Space>tu4 ∀

" ex1 -> exist -> Existential Quantification
autocmd FileType love,llove inoremap <Space>ex1 ∃

" equiv -> equivalence -> Bidirectional Implication
autocmd FileType love,llove inoremap <Space>equ ≡


" ===================
" markdown headers

:%s/^;, \[/#### ```;, \[/g | :g/;, \[/norm! A```/g
:g/```/```/g


