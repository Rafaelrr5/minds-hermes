set -e
dnf install -y -q sudo wget xz bzip2 >/dev/null
useradd -m -s /bin/bash aluno
if [ "yes" = yes ]; then echo "aluno ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/aluno; fi
cd /home/aluno && sudo -u aluno -H bash /t/limpo-posix.sh /out fedora-zerado 45f001761dc8504a1af7d08711d21ebb45a25937 gemini
