FROM almalinux:10

COPY dnf.conf /etc/dnf/dnf.conf

RUN dnf install -y --nogpgcheck --repo=terra terra-gpg-keys && \
dnf install -y --repo=extras epel-release && \
dnf update -y && \
dnf install -y \
anda \
anda-srpm-macros \
bash \
bzip2 \
cargo4rpm \
cpio \
diffutils \
dnf-plugins-core \
epel-rpm-macros \
findutils \
fuse-overlayfs \
gawk \
gh \
glibc-minimal-langpack \
grep \
gzip \
info \
jq \
less \
lld \
mold \
oglyad \
patch \
podman \
redhat-rpm-config \
rpm-build \
sed \
subatomic-cli \
tar \
terra-appstream-helper \
terra-cli-tools \
terra-mock-configs \
unzip \
util-linux \
wget \
which \
xz && \
dnf clean packages dbcache
>>>>>>> fff2375 (chore(Dockerfile): One dep per line (#69))
