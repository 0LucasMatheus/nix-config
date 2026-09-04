#!/bin/sh
set -eu

# ===========================================================================
#  VSCodium segue o toggle claro/escuro do Noctalia.
#
#  A COR de cada area e sempre a do tema (editor.background do .json do tema).
#  Voce so define a TRANSPARENCIA de cada parte, via alfa hex 00..ff:
#
#     00 = so o wallpaper      33 ~ 20%     80 = 50%
#     b3 ~ 70%     e6 ~ 90%     ff = opaco (sem vibrancy)
#
#  O VSCode empilha camadas (ex: terminal DENTRO do painel): as opacidades
#  se somam. Se voce NAO quer que uma parte "some" com a de tras, poe 00.
#
#  Aplicar: `noctalia msg templates-apply` (ou alternar claro/escuro).
#  Nao precisa reload do Vibrancy pra mexer nisto.
# ===========================================================================

# --- tema por modo (nome como no seletor de temas do VSCodium) ---
dark_theme="Catppuccin Mocha"
light_theme="Catppuccin Latte"

# --- transparencia por area  (2 colunas: nome  alfa) --------------------------
alphas="
  # ----- TOPO -----
  titlebar        66   # barra de titulo + menu File/Edit  (abaixo de ~b3 aparece o cinza do Electron)
  commandcenter   ff   # caixa de busca/navegacao no centro do topo

  # ----- EDITOR -----
  editor          80   # fundo da area de codigo
  gutter          00   # coluna dos numeros de linha / dobras / breakpoints
  stickyscroll    99   # cabecalho grudento (funcao/classe atual) no topo do codigo
  minimap         99   # minimapa (barra de preview a direita)
  emptygroup      80   # fundo quando um grupo de editores esta vazio

  # ----- ABAS -----
  tabsbar         80   # faixa atras das abas
  tab_active      ff   # aba do arquivo aberto
  tab_inactive    80   # abas dos outros arquivos
  breadcrumb      99   # trilha (pasta > pasta > arquivo > simbolo) abaixo das abas

  # ----- LATERAL -----
  sidebar         80   # corpo do painel lateral (arvore, busca, git...)
  sidebar_header  99   # titulo e cabecalhos de secao do painel lateral
  activitybar     b3   # coluna fina de icones (Explorer/Search/Git/Debug/Ext)

  # ----- PAINEL DE BAIXO -----
  panel           b3   # moldura do painel de baixo (Problems/Output/Debug/Ports)
  panel_header    ff   # cabecalho/abas do painel de baixo
  terminal        80   # celulas do terminal integrado (empilha sobre panel)

  # ----- RODAPE -----
  statusbar       ff   # barra de status

  # ----- FLUTUANTES / POPUPS -----
  menu            cc   # menus suspensos (menu bar, botao direito...)
  widgets         cc   # autocomplete, hover, dica de parametro, inline chat, find/replace
  quickinput      cc   # command palette e escolha rapida (Ctrl+P, Ctrl+Shift+P)
  notifications   cc   # notificacoes (canto inf. direito) e central de notificacoes
  peek            cc   # janela peek (definition / references / erro inline)
  debugtoolbar    cc   # barra flutuante de controle do debug
"
# ---------------------------------------------------------------------------

mode="${1:-dark}"
settings="${XDG_CONFIG_HOME:-$HOME/.config}/VSCodium/User/settings.json"
extdirs="$HOME/.vscode-oss/extensions $HOME/.vscode/extensions"

[ -f "$settings" ] || exit 0
command -v jq >/dev/null 2>&1 || exit 0

# le a tabela pra variaveis alpha_<nome> (default 80 se faltar / invalido)
while read -r name val _rest; do
	case "$name" in ''|'#'*) continue ;; esac
	case "$val" in [0-9a-fA-F][0-9a-fA-F]) ;; *) val=80 ;; esac
	eval "alpha_$(printf '%s' "$name" | tr -cd 'a-z_')=$(printf '%s' "$val" | tr 'A-F' 'a-f')"
done <<EOF
$alphas
EOF

# fb = cor de emergencia, so usada se nao der pra ler a cor do arquivo do tema
if [ "$mode" = "light" ]; then
	theme="$light_theme"; fb="e0e0e0"
else
	theme="$dark_theme";  fb="202020"
fi

theme_file() {
	for d in $extdirs; do
		[ -d "$d" ] || continue
		for pkg in "$d"/*/package.json; do
			[ -f "$pkg" ] || continue
			rel="$(jq -r --arg l "$1" '.contributes.themes[]? | select((.label // .id) == $l) | .path' "$pkg" 2>/dev/null | head -1)"
			[ -n "$rel" ] || continue
			( cd "$(dirname "$pkg")/$(dirname "$rel")" && printf '%s/%s\n' "$(pwd)" "$(basename "$rel")" )
			return 0
		done
	done
}

theme_bg() {
	[ -f "$1" ] || return 1
	bg="$(jq -r '.colors["editor.background"] // empty' "$1" 2>/dev/null)"
	if [ -z "$bg" ]; then
		inc="$(jq -r '.include // empty' "$1" 2>/dev/null)"
		[ -n "$inc" ] && bg="$(jq -r '.colors["editor.background"] // empty' "$(dirname "$1")/$inc" 2>/dev/null)"
	fi
	printf '%s\n' "$bg" | sed 's/^#//' | tr 'A-F' 'a-f'
}

base="$(theme_bg "$(theme_file "$theme" || true)" || true)"
case "$base" in
[0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f]) ;;
*) base="$fb" ;;
esac

c() { printf '#%s%s' "$base" "$(eval "printf %s \"\${alpha_$1:-80}\"")"; }

cc="$(cat <<EOF
{
  "titleBar.activeBackground": "$(c titlebar)",
  "titleBar.inactiveBackground": "$(c titlebar)",

  "commandCenter.background": "$(c commandcenter)",
  "commandCenter.activeBackground": "$(c commandcenter)",
  "commandCenter.debuggingBackground": "$(c commandcenter)",

  "editor.background": "$(c editor)",
  "editorPane.background": "$(c editor)",
  "sideBySideEditor.horizontalBackground": "$(c editor)",
  "sideBySideEditor.verticalBackground": "$(c editor)",

  "editorGutter.background": "$(c gutter)",
  "editorLineNumber.background": "$(c gutter)",

  "editorStickyScroll.background": "$(c stickyscroll)",
  "editorStickyScrollGutter.background": "$(c stickyscroll)",

  "minimap.background": "$(c minimap)",

  "editorGroup.emptyBackground": "$(c emptygroup)",
  "editorGroupHeader.noTabsBackground": "$(c emptygroup)",

  "editorGroupHeader.tabsBackground": "$(c tabsbar)",
  "editorGroupHeader.border": "$(c tabsbar)",

  "tab.activeBackground": "$(c tab_active)",
  "tab.unfocusedActiveBackground": "$(c tab_active)",

  "tab.inactiveBackground": "$(c tab_inactive)",
  "tab.unfocusedInactiveBackground": "$(c tab_inactive)",

  "breadcrumb.background": "$(c breadcrumb)",

  "sideBar.background": "$(c sidebar)",
  "sideBar.dropBackground": "$(c sidebar)",
  "sideBarStickyScroll.background": "$(c sidebar)",

  "sideBarTitle.background": "$(c sidebar_header)",
  "sideBarSectionHeader.background": "$(c sidebar_header)",

  "activityBar.background": "$(c activitybar)",

  "panel.background": "$(c panel)",
  "panelSection.background": "$(c panel)",
  "panelSection.dropBackground": "$(c panel)",
  "panelStickyScroll.background": "$(c panel)",

  "panelSectionHeader.background": "$(c panel_header)",

  "terminal.background": "$(c terminal)",
  "terminalStickyScroll.background": "$(c terminal)",

  "statusBar.background": "$(c statusbar)",
  "statusBar.noFolderBackground": "$(c statusbar)",
  "statusBar.debuggingBackground": "$(c statusbar)",

  "menu.background": "$(c menu)",

  "editorWidget.background": "$(c widgets)",
  "editorHoverWidget.background": "$(c widgets)",
  "editorSuggestWidget.background": "$(c widgets)",
  "editorGhostText.background": "$(c widgets)",
  "inlineChat.background": "$(c widgets)",

  "quickInput.background": "$(c quickinput)",
  "quickInputList.focusBackground": "$(c quickinput)",

  "notifications.background": "$(c notifications)",
  "notificationCenterHeader.background": "$(c notifications)",

  "peekViewResult.background": "$(c peek)",
  "peekViewEditor.background": "$(c peek)",
  "peekViewTitle.background": "$(c peek)",

  "debugToolBar.background": "$(c debugtoolbar)"
}
EOF
)"

tmp="$(mktemp "${settings}.XXXXXX")"
jq --arg theme "$theme" --argjson cc "$cc" \
	'.["workbench.colorTheme"] = $theme | .["workbench.colorCustomizations"] = $cc' \
	"$settings" >"$tmp" && mv "$tmp" "$settings" || {
	rm -f "$tmp"
	exit 1
}
