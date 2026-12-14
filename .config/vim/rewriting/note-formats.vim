" to be imported by ./config/vim/.vimrc

function! Nmaf_vimscript

let b:startline = 0
let b:endline =

endfunction
" 4. complex-change/substitute
" :h complex-change
" :h substitute
function! NewTlgMsgAutoformat()
"" =======================
"" each newline is a space btw.
"" arch: extra/telegram-desktop 7.4.0-1
" :%s/^\[\([0-9][0-9]\) \([0-9][0-9]\) \([0-9][0-9][0-9][0-9]\) \([0-9][0-9]:[0-9][0-9]\)\] ;:/\r#### ```;, [\1\/\2\/\3 \4\]```\r\r/g

    import "./rewriting/note-formats.vim"

    vim.command([[

        :%s/^\[
                \([0-9][0-9]\) [::space::] "1
                \([0-9][0-9]\) [::space::] "2
                \([0-9][0-9][0-9][0-9]\) [::space::] "3
                \([0-9][0-9]:[0-9][0-9]\) [::space:: ] "4
                \] ;:/\r#### ```\1\/\2\/\3 \4\] ;:```\r\r/g

    ]])

" latest
" :%s/^\[\([0-9][0-9]\)\/\([0-9][0-9]\)\/\([0-9][0-9][0-9][0-9]\) \([0-9][0-9]\):\([0-9][0-9]\)\] ;: /\r#### ```;: \1\/\2\/\3 \4:\5```\r/g
" :%s/^\[\([0-9][0-9]\)\/\([0-9][0-9]\)\/\([0-9][0-9][0-9][0-9]\) \([0-9][0-9]\):\([0-9][0-9]\)\] ;:/\r#### ```;: \[\1\/\2\/\3\/\4\/\5\]```\r/g

endfunction

