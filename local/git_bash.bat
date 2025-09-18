@echo off

git config --local http.sslverify "false"	
git config --local alias.co checkout
git config --local alias.br branch
git config --local alias.ci commit
git config --local alias.st status
git config --local alias.ll "log --oneline"
git config --local alias.last "log -1 HEAD --stat"
git config --local alias.cm "commit -m"
git config --local alias.rv "remote -v"
git config --local alias.d "diff"
git config --local alias.gl "config --global -l"
git config --local alias.se "!git rev-list --all | xargs git grep -F"
git config --local alias.dt "difftool -t meld -y"
git config --local alias.mt "mergetool -t meld -y"
git config --local alias.lg "log --graph --abbrev-commit --decorate --all --format=format:'%%C(bold blue)%%h%%C(reset) - %%C(bold green)(%%ar)%%C(reset) %%C(white)%%s%%C(reset) %%C(dim white)- %%an%%C(reset)%%C(auto)%%d%%C(reset)'"

pushd %_home_%
wt -w 0 -d . -p "Command Prompt" cmd /k "cd %_home_% & bash"
popd