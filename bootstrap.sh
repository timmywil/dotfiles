#!/usr/bin/env bash
cd "$(dirname "${BASH_SOURCE}")";

# Only the files listed here are copied to ~
files=(
	.aliases
	.bash_profile
	.bash_prompt
	.bashrc
	.claude/settings.json
	.curlrc
	.editorconfig
	.exports
	.functions
	.gdbinit
	.gitattributes
	.gitconfig
	.gitignore-global
	.gvimrc
	.hgignore
	.hushlogin
	.inputrc
	.path
	.screenrc
	.tmux.conf
	.vim
	.vimrc
	.wgetrc
	.yarnrc.yml
);

# .extra is untracked and optional
[ -e .extra ] && files+=(.extra);

rsync --exclude ".DS_Store" -avhR --no-perms "${files[@]}" ~;

# Claude sessions edit ~/.claude/CLAUDE.md directly, so an existing home copy
# wins: pull it into the repo instead of overwriting it
if [ -f ~/.claude/CLAUDE.md ]; then
	if ! cmp -s ~/.claude/CLAUDE.md .claude/CLAUDE.md; then
		cp ~/.claude/CLAUDE.md .claude/CLAUDE.md;
		echo "Updated .claude/CLAUDE.md from ~/.claude/CLAUDE.md; review and commit it";
	fi;
else
	mkdir -p ~/.claude;
	cp .claude/CLAUDE.md ~/.claude/CLAUDE.md;
fi;

# Add gpg-agent.conf to ~/.gnupg
cp -f gpg-agent.conf ~/.gnupg/;

source ~/.bash_profile;
