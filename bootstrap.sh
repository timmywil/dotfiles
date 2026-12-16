#!/usr/bin/env bash
cd "$(dirname "${BASH_SOURCE}")";

# Only the files listed here are copied to ~
files=(
	.aliases
	.bash_profile
	.bash_prompt
	.bashrc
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

# cp, not rsync: Git Bash on Windows has no rsync
cp -R "${files[@]}" ~/;

# Claude writes these in ~ directly, so an existing home copy wins: pull it
# into the repo instead of overwriting it
for f in .claude/CLAUDE.md .claude/settings.json; do
	if [ -f ~/"$f" ]; then
		if ! cmp -s ~/"$f" "$f"; then
			cp ~/"$f" "$f";
			echo "Updated $f from ~/$f; review and commit it";
		fi;
	else
		mkdir -p ~/.claude;
		cp "$f" ~/"$f";
	fi;
done;

# Add gpg-agent.conf to ~/.gnupg (macOS only; absent on the windows branch)
[ -f gpg-agent.conf ] && cp -f gpg-agent.conf ~/.gnupg/;

source ~/.bash_profile;
